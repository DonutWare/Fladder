import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:fladder/l10n/generated/app_localizations.dart';
import 'package:fladder/models/item_base_model.dart';
import 'package:fladder/models/items/item_shared_models.dart';
import 'package:fladder/models/items/overview_model.dart';
import 'package:fladder/models/settings/home_settings_model.dart';
import 'package:fladder/providers/settings/home_settings_provider.dart';
import 'package:fladder/providers/shared_provider.dart';
import 'package:fladder/screens/shared/media/detailed_banner.dart';
import 'package:fladder/screens/shared/media/poster_row.dart';
import 'package:fladder/util/adaptive_layout/adaptive_layout.dart';
import 'package:fladder/util/adaptive_layout/adaptive_layout_model.dart';
import 'package:fladder/util/poster_defaults.dart';

const _poster = ItemBaseModel(
  name: 'Item',
  id: 'item',
  overview: OverviewModel(),
  parentId: null,
  playlistId: null,
  images: null,
  childCount: null,
  primaryRatio: null,
  userData: UserData(),
  canDownload: null,
  canDelete: null,
  jellyType: null,
);

void main() {
  late ProviderContainer container;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    final preferences = await SharedPreferences.getInstance();
    container = ProviderContainer(overrides: [sharedPreferencesProvider.overrideWithValue(preferences)]);
  });

  tearDown(() => container.dispose());

  void setContent(HomeCarouselSettings content) =>
      container.read(homeSettingsProvider.notifier).update((state) => state.copyWith(carouselSettings: content));

  Future<void> pumpBanner(WidgetTester tester) => tester.pumpWidget(
        UncontrolledProviderScope(
          container: container,
          child: MaterialApp(
            locale: const Locale('en'),
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: AdaptiveLayout(
              data: const AdaptiveLayoutModel(
                viewSize: ViewSize.tablet,
                layoutMode: LayoutMode.single,
                inputDevice: InputDevice.pointer,
                platform: TargetPlatform.linux,
                isDesktop: true,
                posterDefaults: PosterDefaults(size: 350, ratio: 0.55),
                controller: {},
                sideBarWidth: 0,
                topBarHeight: 0,
                statusBarHeight: 0,
              ),
              child: Scaffold(
                body: DetailedBanner(posters: const [_poster], onSelect: (_) {}),
              ),
            ),
          ),
        ),
      );

  String rowTitle(WidgetTester tester) => tester.widget<PosterRow>(find.byType(PosterRow)).label;

  for (final (content, title) in [
    (HomeCarouselSettings.nextUp, 'Next-up'),
    (HomeCarouselSettings.cont, 'Continue'),
    (HomeCarouselSettings.combined, 'Continue'),
  ]) {
    testWidgets('row is titled "$title" when the banner content is ${content.name}', (tester) async {
      setContent(content);
      await pumpBanner(tester);

      expect(rowTitle(tester), title);
      expect(find.text(title), findsOneWidget);
    });
  }

  testWidgets('row title follows a change of the banner content', (tester) async {
    setContent(HomeCarouselSettings.nextUp);
    await pumpBanner(tester);
    expect(rowTitle(tester), 'Next-up');

    setContent(HomeCarouselSettings.cont);
    await tester.pump();
    expect(rowTitle(tester), 'Continue');
  });
}
