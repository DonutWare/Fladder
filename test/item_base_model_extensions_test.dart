import 'package:flutter_test/flutter_test.dart';

import 'package:fladder/models/item_base_model.dart';
import 'package:fladder/models/items/item_shared_models.dart';
import 'package:fladder/models/items/overview_model.dart';
import 'package:fladder/util/item_base_model/item_base_model_extensions.dart';

ItemBaseModel _item(double? primaryRatio) => ItemBaseModel(
      name: 'item',
      id: '$primaryRatio',
      overview: const OverviewModel(),
      parentId: null,
      playlistId: null,
      images: null,
      childCount: null,
      primaryRatio: primaryRatio,
      userData: const UserData(),
      canDownload: false,
      canDelete: false,
      jellyType: null,
    );

void main() {
  group('getMostCommonAspectRatio', () {
    test('returns null for an empty list', () {
      expect(<ItemBaseModel>[].getMostCommonAspectRatio(), isNull);
    });

    test('returns null when no item has a primary image ratio', () {
      expect([_item(null), _item(null)].getMostCommonAspectRatio(), isNull);
    });

    test('ignores items without a primary image ratio', () {
      expect([_item(null), _item(null), _item(1.0)].getMostCommonAspectRatio(), 1.0);
    });

    test('returns the majority ratio, a single square poster does not change it', () {
      final ratio = [_item(2 / 3), _item(2 / 3), _item(2 / 3), _item(1.0)].getMostCommonAspectRatio();
      expect(ratio, closeTo(2 / 3, 0.0001));
    });

    test('groups close ratios and returns their average', () {
      final ratio = [_item(0.6667), _item(0.6666), _item(16 / 9)].getMostCommonAspectRatio();
      expect(ratio, closeTo(0.66665, 0.0001));
    });

    test('keeps the first ratio met on a tie', () {
      expect([_item(16 / 9), _item(2 / 3)].getMostCommonAspectRatio(), closeTo(16 / 9, 0.0001));
    });
  });
}
