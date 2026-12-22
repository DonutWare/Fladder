import 'dart:async';
import 'dart:developer';

import 'package:flutter/foundation.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:macos_window_utils/window_manipulator.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:smtc_windows/smtc_windows.dart' if (dart.library.js_interop) 'package:fladder/stubs/web/smtc_web.dart';
import 'package:window_manager/window_manager.dart';

import 'package:fladder/bootstrap/platform/base_app_wrapper.dart';
import 'package:fladder/logic/application_menu.dart';
import 'package:fladder/providers/arguments_provider.dart';
import 'package:fladder/providers/settings/client_settings_provider.dart';
import 'package:fladder/providers/video_player_provider.dart';
import 'package:fladder/src/application_menu.g.dart';
import 'package:fladder/util/macos_window_helpers.dart';
import 'package:fladder/util/protocol_registration.dart';
import 'package:fladder/util/window_helper.dart';
import 'package:fladder/wrappers/multi_window_media_session.dart';

class DesktopAppWrapper extends BaseAppWrapper {
  const DesktopAppWrapper({super.key, required super.builder});

  @override
  ConsumerState<DesktopAppWrapper> createState() => _DesktopAppWrapperState();
}

class _DesktopAppWrapperState extends BaseAppWrapperState<DesktopAppWrapper> with WindowListener {
  @override
  bool get enableAppLinks => !ref.read(argumentsStateProvider).newWindow;

  @override
  Future<void> onAppLinkReceived() async {
    if (await windowManager.isMinimized()) await windowManager.restore();
    await windowManager.show();
    await windowManager.focus();
  }

  @override
  Future<void> platformInit() async {
    if (defaultTargetPlatform == TargetPlatform.windows) {
      try {
        await SMTCWindows.initialize();
      } catch (e, stackTrace) {
        log('Failed to initialize SMTC, media controls disabled: $e\n$stackTrace');
      }
      if (enableAppLinks) unawaited(ensureWindowsProtocolRegistered());
    }
    if (defaultTargetPlatform == TargetPlatform.macOS) {
      await WindowManipulator.initialize(enableWindowDelegate: true);
    }

    ApplicationMenu.setUp(ApplicationMenuImp());

    await MultiWindowMediaSession.instance.init(isHub: !ref.read(argumentsStateProvider).newWindow);

    await WindowManager.instance.ensureInitialized();
    windowManager.addListener(this);

    final packageInfo = await PackageInfo.fromPlatform();
    final clientSettings = ref.read(clientSettingsProvider);
    final startupArguments = ref.read(argumentsStateProvider);
    await windowManager.setupFladderWindowChrome(startupArguments, clientSettings, packageInfo);
    await toggleMacTrafficLights(await windowManager.isFullScreen());
  }

  @override
  void dispose() {
    _saveSizeTimer?.cancel();
    windowManager.removeListener(this);
    super.dispose();
  }

  @override
  void onWindowClose() {
    ref.read(videoPlayerProvider).stop();
    ref.read(clientSettingsProvider.notifier).closeDirectory();
    super.onWindowClose();
  }

  @override
  void onWindowResize() async {
    await _saveWindowSize();
    super.onWindowResize();
  }

  @override
  void onWindowResized() async {
    await _saveWindowSize();
    super.onWindowResized();
  }

  Timer? _saveSizeTimer;

  // Keep the normal window size while maximized, so un-maximizing after a restart restores it. Resize events
  // also fire while a window maximizes (before it reports as maximized), so only save a size once it has
  // been stable for a moment, and drop it if the window gets maximized meanwhile.
  Future<void> _saveWindowSize() async {
    if (await windowManager.isMaximized()) return;
    final size = await windowManager.getSize();
    _saveSizeTimer?.cancel();
    _saveSizeTimer = Timer(const Duration(milliseconds: 500), () {
      if (mounted) ref.read(clientSettingsProvider.notifier).setWindowSize(size);
    });
  }

  @override
  void onWindowMaximize() {
    _saveSizeTimer?.cancel();
    ref.read(clientSettingsProvider.notifier).setWindowMaximized(true);
    super.onWindowMaximize();
  }

  @override
  void onWindowUnmaximize() {
    ref.read(clientSettingsProvider.notifier).setWindowMaximized(false);
    super.onWindowUnmaximize();
  }

  @override
  void onWindowMove() async {
    final position = await windowManager.getPosition();
    ref.read(clientSettingsProvider.notifier).setWindowPosition(position);
    super.onWindowMove();
  }

  @override
  void onWindowMoved() async {
    final position = await windowManager.getPosition();
    ref.read(clientSettingsProvider.notifier).setWindowPosition(position);
    super.onWindowMoved();
  }

  @override
  void onWindowEnterFullScreen() {
    ref.read(mediaPlaybackProvider.notifier).update((state) => state.copyWith(fullScreen: true));
    unawaited(toggleMacTrafficLights(true));
    super.onWindowEnterFullScreen();
  }

  @override
  void onWindowLeaveFullScreen() {
    unawaited(toggleMacTrafficLights(false));
    ref.read(mediaPlaybackProvider.notifier).update((state) => state.copyWith(fullScreen: false));
    super.onWindowLeaveFullScreen();
  }
}
