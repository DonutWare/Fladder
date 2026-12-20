import 'dart:convert';
import 'dart:developer';

import 'package:chopper/chopper.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:fladder/models/items/xray_model.dart';
import 'package:fladder/providers/api_provider.dart';
import 'package:fladder/providers/shared_provider.dart';
import 'package:fladder/providers/video_player_provider.dart';

/// X-Ray data of the video being played, or null if the server has none for it.
final xrayProvider = FutureProvider.autoDispose<XRayModel?>((ref) async {
  // Each version of a title has its own data, and its media source has the id of that version.
  final id = ref.watch(
    playBackModel.select((value) => value?.mediaStreams?.currentVersionStream?.id ?? value?.item.id),
  );
  if (id == null) return null;
  try {
    final client = ref.read(jellyApiProvider).api.client;
    final response = await client.send<dynamic, dynamic>(Request('GET', Uri.parse('/XRay/Items/$id'), client.baseUrl));
    // Not found when the plugin is missing or the title has not been analysed yet.
    if (!response.isSuccessful) return null;
    return XRayModel.fromJson(jsonDecode(response.bodyString) as Map<String, dynamic>);
  } catch (e) {
    log('Could not load X-Ray data: $e');
    return null;
  }
});

/// Whether to list who is in the scene. Kept on this device.
final xrayEnabledProvider = NotifierProvider<XRayEnabledNotifier, bool>(XRayEnabledNotifier.new);

class XRayEnabledNotifier extends Notifier<bool> {
  static const _key = 'xrayEnabled';

  @override
  bool build() => ref.watch(sharedPreferencesProvider).getBool(_key) ?? true;

  void toggle() {
    state = !state;
    ref.read(sharedPreferencesProvider).setBool(_key, state);
  }
}
