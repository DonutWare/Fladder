import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:iconsax_plus/iconsax_plus.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:fladder/l10n/generated/app_localizations.dart';
import 'package:fladder/models/item_base_model.dart';
import 'package:fladder/models/items/item_shared_models.dart';
import 'package:fladder/models/items/overview_model.dart';
import 'package:fladder/models/items/xray_model.dart';
import 'package:fladder/models/media_playback_model.dart';
import 'package:fladder/models/playback/direct_playback_model.dart';
import 'package:fladder/providers/pip_provider.dart';
import 'package:fladder/providers/shared_provider.dart';
import 'package:fladder/providers/video_player_provider.dart';
import 'package:fladder/providers/xray_provider.dart';
import 'package:fladder/screens/shared/media/components/item_logo.dart';
import 'package:fladder/screens/video_player/components/video_player_xray.dart';
import 'package:fladder/screens/video_player/video_player_controls.dart';
import 'package:fladder/theme.dart';
import 'package:fladder/util/adaptive_layout/adaptive_layout.dart';
import 'package:fladder/util/adaptive_layout/adaptive_layout_model.dart';
import 'package:fladder/util/poster_defaults.dart';

void main() {
  final xray = XRayModel(
    people: [for (var i = 1; i <= 12; i++) XRayPerson(name: 'Person Number $i', role: 'Role of number $i')],
    scenes: [
      const XRayScene(start: Duration.zero, end: Duration(seconds: 10), people: [0, 1]),
      XRayScene(
        start: const Duration(seconds: 10),
        end: const Duration(seconds: 20),
        people: [for (var i = 0; i < 12; i++) i],
      ),
    ],
  );

  final shot = GlobalKey();
  final top = GlobalKey();

  const film = ItemBaseModel(
    name: 'Some Film',
    id: 'film',
    overview: OverviewModel(),
    parentId: null,
    playlistId: null,
    images: null,
    childCount: null,
    primaryRatio: null,
    userData: UserData(),
    canDownload: false,
    canDelete: false,
    jellyType: null,
  );

  AdaptiveLayoutModel layout(Size size) => AdaptiveLayoutModel(
    viewSize: size.width < 600 ? ViewSize.phone : ViewSize.tablet,
    layoutMode: LayoutMode.single,
    inputDevice: InputDevice.touch,
    platform: TargetPlatform.android,
    isDesktop: false,
    posterDefaults: const PosterDefaults(size: 350, ratio: 0.55),
    controller: const {},
    sideBarWidth: 0,
    topBarHeight: 0,
    statusBarHeight: 28,
  );

  Future<ProviderContainer> show(
    WidgetTester tester, {
    Size size = const Size(1180, 820),
    bool controls = true,
    XRayModel? data,
    Map<String, Object> stored = const {},
    bool player = false,
  }) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    SharedPreferences.setMockInitialValues(stored);
    final preferences = await SharedPreferences.getInstance();
    final container = ProviderContainer(
      overrides: [
        sharedPreferencesProvider.overrideWithValue(preferences),
        xrayProvider.overrideWith((ref) async => data),
        // Without a video
        videoPlayerProvider.overrideWith(VideoPlayerNotifier.new),
        pipStateProvider.overrideWith((ref) => Stream.value(false)),
        if (player) playBackModel.overrideWith((ref) => DirectPlaybackModel(item: film, media: null)),
      ],
    );
    addTearDown(container.dispose);
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: MaterialApp(
          debugShowCheckedModeBanner: false,
          // The player is always dark
          theme: FladderTheme.theme(FladderTheme.defaultScheme(Brightness.dark), DynamicSchemeVariant.tonalSpot),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          // Around the side sheet too, as in the app
          builder: (context, child) => RepaintBoundary(
            key: shot,
            child: AdaptiveLayout(data: layout(size), child: child!),
          ),
          home: Scaffold(
            backgroundColor: Colors.blueGrey,
            body: player
                ? const DesktopControls()
                : Column(
                    children: [
                      Container(
                        key: top,
                        height: size.shortestSide >= 600 ? 180 : 90,
                        color: Colors.black54,
                        alignment: Alignment.topRight,
                        child: const XRayToggleButton(),
                      ),
                      Expanded(child: VideoPlayerXRay(controlsVisible: controls)),
                      Container(height: size.shortestSide >= 600 ? 190 : 142, color: Colors.black54),
                    ],
                  ),
          ),
        ),
      ),
    );
    // The player hides its controls after a while
    await tester.pump(const Duration(seconds: 1));
    return container;
  }

  void play(ProviderContainer container, {required bool playing, required int seconds}) =>
      container.read(mediaPlaybackProvider.notifier).state = MediaPlaybackModel(
        playing: playing,
        position: Duration(seconds: seconds),
        duration: const Duration(minutes: 1),
      );

  double opacity(WidgetTester tester) => tester.widget<AnimatedOpacity>(find.byType(AnimatedOpacity)).opacity;

  /// Set XRAY_SHOTS to a folder to look at the result.
  Future<void> save(WidgetTester tester, String name) async {
    final folder = Platform.environment['XRAY_SHOTS'];
    if (folder == null) return;
    await tester.runAsync(() async {
      final image = await (shot.currentContext!.findRenderObject()! as RenderRepaintBoundary).toImage();
      final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
      File('$folder/$name.png').writeAsBytesSync(bytes!.buffer.asUint8List());
    });
  }

  setUpAll(() async {
    final font = FontLoader('Rubik')..addFont(rootBundle.load('assets/fonts/rubik/Rubik-VariableFont_wght.ttf'));
    await font.load();
  });

  testWidgets('shows the scene with the controls or while paused', (tester) async {
    final container = await show(tester, controls: false, data: xray);
    play(container, playing: true, seconds: 1);
    await tester.pumpAndSettle();
    expect(opacity(tester), 0);

    play(container, playing: false, seconds: 1);
    await tester.pumpAndSettle();
    expect(opacity(tester), 1);
    expect(find.text('Person Number 2'), findsOneWidget);
    expect(find.text('Person Number 3'), findsNothing);
    expect(tester.getTopRight(find.byType(ListView)).dx, 1180 - 28);
    expect(tester.getTopLeft(find.text('In this scene')).dy - tester.getBottomLeft(find.byKey(top)).dy, 16);
    await save(tester, 'tablet');

    play(container, playing: false, seconds: 30);
    await tester.pumpAndSettle();
    expect(opacity(tester), 0);
  });

  testWidgets('a long list scrolls', (tester) async {
    final container = await show(tester, data: xray);
    play(container, playing: true, seconds: 11);
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    await save(tester, 'tablet-long');
    await tester.scrollUntilVisible(find.text('Person Number 12'), 100);
    expect(find.text('Person Number 12'), findsOneWidget);
  });

  testWidgets('fits in the player on every screen', (tester) async {
    tester.binding.defaultBinaryMessenger
      ..setMockMethodCallHandler(
        const MethodChannel('dev.fluttercommunity.plus/connectivity'),
        (call) async => ['wifi'],
      )
      ..setMockStreamHandler(
        const EventChannel('dev.fluttercommunity.plus/connectivity_status'),
        MockStreamHandler.inline(onListen: (arguments, events) {}),
      );
    for (final (name, size, insets) in [
      ('player-phone-sideways', const Size(918, 413), const FakeViewPadding(left: 52, top: 28, bottom: 24)),
      ('player-phone', const Size(413, 918), const FakeViewPadding(top: 28, bottom: 24)),
      ('player-tablet-upright', const Size(820, 1180), const FakeViewPadding(top: 24, bottom: 20)),
      ('player-tablet', const Size(1180, 820), const FakeViewPadding(top: 24, bottom: 20)),
    ]) {
      tester.view.padding = insets;
      tester.view.viewPadding = insets;
      final container = await show(tester, size: size, data: xray, player: true);
      play(container, playing: false, seconds: 11);
      await tester.pump(const Duration(seconds: 1));
      expect(tester.takeException(), isNull, reason: name);
      expect(find.byType(XRayToggleButton), findsOneWidget, reason: name);
      if (size.shortestSide < 600) {
        // Nothing over the video on a phone, until the button opens the side sheet
        expect(find.byType(ListView), findsNothing, reason: name);
        await tester.tap(find.byType(XRayToggleButton));
        // The sheet slides in and out
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 300));
        expect(tester.takeException(), isNull, reason: name);
        expect(find.text('In this scene'), findsOneWidget, reason: name);
        expect(find.text('Person Number 2'), findsOneWidget, reason: name);
        await save(tester, '$name-sheet');
        await tester.scrollUntilVisible(find.text('Person Number 12'), 100);
        // Follows the video
        play(container, playing: true, seconds: 30);
        await tester.pump();
        expect(find.text('No one is recognised in this scene'), findsOneWidget, reason: name);
        await tester.tap(find.byType(CloseButton));
        // The sheet slides in and out
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 300));
        expect(find.text('In this scene'), findsNothing, reason: name);
      } else {
        await save(tester, name);
        final list = tester.getRect(find.byType(ListView));
        expect(list.overlaps(tester.getRect(find.byType(XRayToggleButton))), isFalse, reason: name);
        expect(list.overlaps(tester.getRect(find.byIcon(IconsaxPlusLinear.close_square))), isFalse, reason: name);
        expect(list.overlaps(tester.getRect(find.byType(ItemLogo))), isFalse, reason: name);
        // Two people at least
        expect(tester.getRect(find.text('Role of number 2')).bottom, lessThan(list.bottom), reason: name);
      }
      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pump(const Duration(seconds: 6));
    }
  });

  testWidgets('the button turns the list off and that is remembered', (tester) async {
    final container = await show(tester, data: xray);
    expect(opacity(tester), 1);
    await tester.tap(find.byType(XRayToggleButton));
    await tester.pumpAndSettle();
    expect(opacity(tester), 0);
    expect(container.read(sharedPreferencesProvider).getBool('xrayEnabled'), false);
    await save(tester, 'off');
  });

  testWidgets('stays off after a restart', (tester) async {
    await show(tester, data: xray, stored: {'xrayEnabled': false});
    expect(opacity(tester), 0);
  });

  testWidgets('nothing is shown without X-Ray data', (tester) async {
    await show(tester);
    expect(find.byType(IconButton), findsNothing);
    expect(find.byType(AnimatedOpacity), findsNothing);
  });
}
