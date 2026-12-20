import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:fladder/l10n/generated/app_localizations.dart';
import 'package:fladder/models/items/xray_model.dart';
import 'package:fladder/models/media_playback_model.dart';
import 'package:fladder/providers/shared_provider.dart';
import 'package:fladder/providers/video_player_provider.dart';
import 'package:fladder/providers/xray_provider.dart';
import 'package:fladder/screens/video_player/components/video_player_xray.dart';
import 'package:fladder/theme.dart';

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

  Future<ProviderContainer> show(
    WidgetTester tester, {
    Size size = const Size(1180, 820),
    bool controls = true,
    XRayModel? data,
    Map<String, Object> stored = const {},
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
          home: RepaintBoundary(
            key: shot,
            child: Scaffold(
              backgroundColor: Colors.blueGrey,
              // As high as the controls of the player
              body: Column(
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
      ),
    );
    await tester.pumpAndSettle();
    return container;
  }

  void play(ProviderContainer container, {required bool playing, required int seconds}) =>
      container.read(mediaPlaybackProvider.notifier).state = MediaPlaybackModel(
        playing: playing,
        position: Duration(seconds: seconds),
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
    for (final (name, size) in [('tablet-long', const Size(1180, 820)), ('phone', const Size(800, 360))]) {
      final container = await show(tester, size: size, data: xray);
      play(container, playing: true, seconds: 11);
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      await save(tester, name);
      await tester.scrollUntilVisible(find.text('Person Number 12'), 100);
      expect(find.text('Person Number 12'), findsOneWidget);
    }
  });

  testWidgets('two people fit on a phone on its side', (tester) async {
    final container = await show(tester, size: const Size(800, 360), data: xray);
    play(container, playing: true, seconds: 1);
    await tester.pumpAndSettle();
    expect(find.text('In this scene'), findsNothing);
    expect(tester.state<ScrollableState>(find.byType(Scrollable)).position.maxScrollExtent, 0);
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
