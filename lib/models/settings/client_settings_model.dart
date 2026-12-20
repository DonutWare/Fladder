import 'dart:convert';
import 'dart:developer';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:iconsax_plus/iconsax_plus.dart';

import 'package:fladder/models/settings/arguments_model.dart';
import 'package:fladder/models/settings/key_combinations.dart';
import 'package:fladder/models/syncing/transcode_download_model.dart';
import 'package:fladder/models/syncing/transcode_music_download_model.dart';
import 'package:fladder/providers/sync_provider.dart';
import 'package:fladder/src/directory_bookmark.g.dart';
import 'package:fladder/util/custom_color_themes.dart';
import 'package:fladder/util/localization_helper.dart';

part 'client_settings_model.freezed.dart';
part 'client_settings_model.g.dart';

enum GlobalHotKeys {
  search,
  closeWindow,
  exit,
  toggleSideBar;

  const GlobalHotKeys();

  String label(BuildContext context) {
    return switch (this) {
      GlobalHotKeys.search => context.localized.search,
      GlobalHotKeys.closeWindow => context.localized.closeWindow,
      GlobalHotKeys.exit => context.localized.exitFladderTitle,
      GlobalHotKeys.toggleSideBar => context.localized.toggleSidebar,
    };
  }
}

enum LowResourceMode {
  auto,
  on,
  off;

  bool isActive(bool lowResourceDevice) => switch (this) {
        LowResourceMode.auto => lowResourceDevice,
        LowResourceMode.on => true,
        LowResourceMode.off => false,
      };

  String label(BuildContext context) => switch (this) {
        LowResourceMode.auto => context.localized.lowResourceModeAuto,
        LowResourceMode.on => context.localized.enabled,
        LowResourceMode.off => context.localized.disabled,
      };
}

enum BackgroundType {
  disabled,
  enabled,
  blurred;

  const BackgroundType();

  double get opacityValues => switch (this) {
        BackgroundType.disabled => 1.0,
        BackgroundType.enabled => 0.75,
        BackgroundType.blurred => 0.75,
      };

  String label(BuildContext context) {
    return switch (this) {
      BackgroundType.disabled => context.localized.off,
      BackgroundType.enabled => context.localized.enabled,
      BackgroundType.blurred => context.localized.blurred,
    };
  }
}

enum EpisodeDetailsViewType {
  list(icon: IconsaxPlusBold.grid_6),
  grid(icon: IconsaxPlusBold.grid_2);

  const EpisodeDetailsViewType({required this.icon});

  String label(BuildContext context) => switch (this) {
        EpisodeDetailsViewType.list => context.localized.list,
        EpisodeDetailsViewType.grid => context.localized.grid,
      };

  final IconData icon;
}

@Freezed(copyWith: true)
abstract class ClientSettingsModel with _$ClientSettingsModel {
  const ClientSettingsModel._();

  factory ClientSettingsModel({
    String? syncPath,
    required TranscodeDownloadModel transcodeDownloadModel,
    @Default(TranscodeMusicDownloadModel()) TranscodeMusicDownloadModel transcodeMusicDownloadModel,
    @Default(Vector2(x: 0, y: 0)) Vector2 position,
    @Default(Vector2(x: 1280, y: 720)) Vector2 size,
    @Default(Duration(seconds: 30)) Duration? timeOut,
    Duration? nextUpDateCutoff,
    @Default(Duration(hours: 1)) Duration updateNotificationsInterval,
    @Default(ThemeMode.system) ThemeMode themeMode,
    ColorThemes? themeColor,
    @Default(true) bool deriveColorsFromItem,
    @Default(true) bool dynamicPosterColors,
    @Default(false) bool amoledBlack,
    @Default(true) bool blurPlaceHolders,
    @Default(false) bool blurUpcomingEpisodes,
    @LocaleConvert() Locale? selectedLocale,
    @Default(true) bool enableMediaKeys,
    @Default(1.0) double posterSize,
    @Default(false) bool pinchPosterZoom,
    @Default(false) bool mouseDragSupport,
    @Default(true) bool requireWifi,
    @Default(false) bool expandSideBar,
    @Default(false) bool showAllCollectionTypes,
    @Default(2) int maxConcurrentDownloads,
    @Default(DynamicSchemeVariant.rainbow) DynamicSchemeVariant schemeVariant,
    @Default(BackgroundType.blurred) BackgroundType backgroundImage,
    @Default(false) bool enableBlurEffects,
    @Default(true) bool checkForUpdates,
    @Default(false) bool usePosterForLibrary,
    @Default(false) bool useSystemIME,
    @Default(false) bool useTVExpandedLayout,
    @Default(false) bool forceLeanBackMode,
    @Default(LowResourceMode.auto) LowResourceMode lowResourceMode,
    String? lastViewedUpdate,
    int? libraryPageSize,
    EpisodeDetailsViewType? episodeViewType,
    EpisodeDetailsViewType? seriesEpisodeViewType,
    @Default({}) Map<GlobalHotKeys, KeyCombination> shortcuts,
  }) = _ClientSettingsModel;

  static ClientSettingsModel defaultModel() {
    final lightweightDefaults = leanBackMode || lowResourceDevice;
    return ClientSettingsModel(
      transcodeDownloadModel: TranscodeDownloadModel.fromDefaults(),
      blurPlaceHolders: !lightweightDefaults,
      backgroundImage: lightweightDefaults ? BackgroundType.disabled : BackgroundType.blurred,
      themeMode: leanBackMode ? ThemeMode.dark : ThemeMode.system,
      enableBlurEffects: !lightweightDefaults,
      useTVExpandedLayout: false,
      dynamicPosterColors: !lightweightDefaults,
    );
  }

  Future<String?> getSavePath() async {
    if (kIsWeb && syncPath == null) return null;
    if (Platform.isMacOS) {
      return await DirectoryBookmark().resolveDirectory(syncPathKey);
    }
    return syncPath;
  }

  factory ClientSettingsModel.fromJson(Map<String, dynamic> json) => _$ClientSettingsModelFromJson(json);

  Map<GlobalHotKeys, KeyCombination> get currentShortcuts =>
      _defaultGlobalHotKeys.map((key, value) => MapEntry(key, shortcuts[key] ?? value));

  Map<GlobalHotKeys, KeyCombination> get defaultShortCuts => _defaultGlobalHotKeys;

  Brightness statusBarBrightness(BuildContext context) {
    return switch (themeMode) {
      ThemeMode.dark => Brightness.light,
      ThemeMode.light => Brightness.dark,
      _ => MediaQuery.of(context).platformBrightness == Brightness.dark ? Brightness.light : Brightness.dark,
    };
  }
}

class LocaleConvert implements JsonConverter<Locale?, String?> {
  const LocaleConvert();

  @override
  Locale? fromJson(String? json) {
    if (json == null || json.isEmpty) return null;

    final parts = json.split('_');

    if (parts.isEmpty) return null;

    final languageCode = parts[0].toLowerCase();
    String? scriptCode;
    String? countryCode;

    if (parts.length >= 2) {
      final second = parts[1];

      if (second.length == 4) {
        scriptCode = second[0].toUpperCase() + second.substring(1).toLowerCase();
      } else {
        countryCode = second.toUpperCase();
      }
    }

    if (parts.length >= 3) {
      countryCode = parts[2].toUpperCase();
    }

    if (parts.length > 3) {
      log('Invalid Locale format: $json');
      return null;
    }

    return Locale.fromSubtags(
      languageCode: languageCode,
      scriptCode: scriptCode,
      countryCode: countryCode,
    );
  }

  @override
  String? toJson(Locale? object) {
    return object?.toDisplayCode();
  }
}

class Vector2 {
  final double x;
  final double y;
  const Vector2({
    required this.x,
    required this.y,
  });

  Vector2 copyWith({
    double? x,
    double? y,
  }) {
    return Vector2(
      x: x ?? this.x,
      y: y ?? this.y,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'x': x,
      'y': y,
    };
  }

  factory Vector2.fromMap(Map<String, dynamic> map) {
    return Vector2(
      x: map['x'] as double,
      y: map['y'] as double,
    );
  }

  String toJson() => json.encode(toMap());

  factory Vector2.fromJson(String source) => Vector2.fromMap(json.decode(source) as Map<String, dynamic>);

  factory Vector2.fromSize(Size size) => Vector2(x: size.width, y: size.height);

  @override
  String toString() => 'Vector2(x: $x, y: $y)';

  @override
  bool operator ==(covariant Vector2 other) {
    if (identical(this, other)) return true;

    return other.x == x && other.y == y;
  }

  @override
  int get hashCode => x.hashCode ^ y.hashCode;

  static Vector2 fromPosition(Offset windowPosition) => Vector2(x: windowPosition.dx, y: windowPosition.dy);
}

Map<GlobalHotKeys, KeyCombination> get _defaultGlobalHotKeys => switch (defaultTargetPlatform) {
      TargetPlatform.macOS => {
          for (var hotKey in GlobalHotKeys.values)
            hotKey: switch (hotKey) {
              GlobalHotKeys.toggleSideBar => KeyCombination(key: LogicalKeyboardKey.keyQ),
              GlobalHotKeys.search =>
                KeyCombination(key: LogicalKeyboardKey.keyK, modifier: LogicalKeyboardKey.superKey),
              GlobalHotKeys.closeWindow =>
                KeyCombination(key: LogicalKeyboardKey.keyW, modifier: LogicalKeyboardKey.superKey),
              GlobalHotKeys.exit => KeyCombination(key: LogicalKeyboardKey.keyQ, modifier: LogicalKeyboardKey.superKey),
            },
        },
      _ => {
          for (var hotKey in GlobalHotKeys.values)
            hotKey: switch (hotKey) {
              GlobalHotKeys.toggleSideBar => KeyCombination(key: LogicalKeyboardKey.keyQ),
              GlobalHotKeys.search =>
                KeyCombination(key: LogicalKeyboardKey.keyK, modifier: LogicalKeyboardKey.controlLeft),
              GlobalHotKeys.closeWindow =>
                KeyCombination(key: LogicalKeyboardKey.keyW, modifier: LogicalKeyboardKey.controlLeft),
              GlobalHotKeys.exit =>
                KeyCombination(key: LogicalKeyboardKey.keyQ, modifier: LogicalKeyboardKey.controlLeft),
            },
        }
    };
