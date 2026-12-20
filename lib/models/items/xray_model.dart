import 'package:collection/collection.dart';

/// Who is on screen and when, as given by the X-Ray server plugin.
/// https://github.com/jobinlawrance/jellyfin-xray
class XRayModel {
  final List<XRayPerson> people;
  final List<XRayScene> scenes;

  const XRayModel({this.people = const [], this.scenes = const []});

  factory XRayModel.fromJson(Map<String, dynamic> json) => XRayModel(
    people: (json['People'] as List? ?? []).map((e) => XRayPerson.fromJson(e as Map<String, dynamic>)).toList(),
    scenes: (json['Scenes'] as List? ?? []).map((e) => XRayScene.fromJson(e as Map<String, dynamic>)).toList(),
  );

  /// Null between scenes. Returns the same instance for the whole scene.
  XRayScene? sceneAt(Duration position) => scenes.firstWhereOrNull((scene) => scene.contains(position));

  List<XRayPerson> peopleIn(XRayScene scene) => scene.people.map(people.elementAtOrNull).nonNulls.toList();
}

class XRayPerson {
  /// The id of the person in Jellyfin, if it has one.
  final String? id;
  final String name;
  final String? role;

  const XRayPerson({this.id, required this.name, this.role});

  factory XRayPerson.fromJson(Map<String, dynamic> json) =>
      XRayPerson(id: json['Id'] as String?, name: json['Name'] as String? ?? '', role: json['Role'] as String?);
}

class XRayScene {
  final Duration start;
  final Duration end;

  /// Indexes into [XRayModel.people], in the order to show them.
  final List<int> people;

  const XRayScene({required this.start, required this.end, this.people = const []});

  factory XRayScene.fromJson(Map<String, dynamic> json) => XRayScene(
    start: _seconds(json['Start']),
    end: _seconds(json['End']),
    people: (json['People'] as List? ?? []).cast<int>(),
  );

  bool contains(Duration position) => position >= start && position < end;

  static Duration _seconds(dynamic value) => Duration(milliseconds: ((value as num) * 1000).round());
}
