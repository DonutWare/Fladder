import 'package:flutter_test/flutter_test.dart';

import 'package:fladder/jellyfin/jellyfin_open_api.swagger.dart' as dto;
import 'package:fladder/models/items/season_model.dart';

void main() {
  test('season parent uses SeriesId when Jellyfin omits ParentId', () {
    // Jellyfin 12 /Shows/{id}/Seasons response without fields=ParentId.
    const item = dto.BaseItemDto(
      id: 'season-1',
      name: 'Season 1',
      type: dto.BaseItemKind.season,
      seriesId: 'series-1',
      seriesName: 'Our Girl',
    );

    final season = SeasonModel.fromBaseDto(item, null);

    expect(season.parentBaseModel.id, 'series-1');
  });
}
