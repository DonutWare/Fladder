import 'package:flutter_test/flutter_test.dart';

import 'package:fladder/models/items/xray_model.dart';

void main() {
  final xray = XRayModel.fromJson({
    'Preview': false,
    'People': [
      {'Id': 'a', 'Name': 'Ann', 'Role': 'Spy'},
      {'Name': 'Bob'},
    ],
    'Scenes': [
      {
        'Start': 0,
        'End': 10.5,
        'People': [0],
      },
      {
        'Start': 20,
        'End': 30,
        'People': [1, 0, 7],
      },
    ],
  });

  List<String>? namesAt(Duration position) {
    final scene = xray.sceneAt(position);
    return scene == null ? null : xray.peopleIn(scene).map((person) => person.name).toList();
  }

  test('lists the people of the current scene in order', () {
    expect(namesAt(Duration.zero), ['Ann']);
    expect(namesAt(const Duration(milliseconds: 10499)), ['Ann']);
    // Unknown people are left out.
    expect(namesAt(const Duration(seconds: 20)), ['Bob', 'Ann']);
  });

  test('lists nobody between and after scenes', () {
    expect(namesAt(const Duration(milliseconds: 10500)), null);
    expect(namesAt(const Duration(seconds: 30)), null);
  });

  test('reads missing details', () {
    expect(xray.people.first.role, 'Spy');
    expect(xray.people.last.id, null);
    expect(XRayModel.fromJson({}).scenes, isEmpty);
  });
}
