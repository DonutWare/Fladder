import 'package:material_ui/material_ui.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:iconsax_plus/iconsax_plus.dart';

import 'package:fladder/models/items/images_models.dart';
import 'package:fladder/models/items/xray_model.dart';
import 'package:fladder/providers/image_provider.dart';
import 'package:fladder/providers/video_player_provider.dart';
import 'package:fladder/providers/xray_provider.dart';
import 'package:fladder/util/fladder_image.dart';
import 'package:fladder/util/localization_helper.dart';

/// Lists who is in the current scene, while the controls are visible or the video is paused.
class VideoPlayerXRay extends ConsumerWidget {
  final bool controlsVisible;

  const VideoPlayerXRay({required this.controlsVisible, super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final xray = ref.watch(xrayProvider).asData?.value;
    if (xray == null) return const SizedBox.shrink();
    final scene = ref.watch(mediaPlaybackProvider.select((value) => xray.sceneAt(value.position)));
    final playing = ref.watch(mediaPlaybackProvider.select((value) => value.playing));
    final people = scene == null ? const <XRayPerson>[] : xray.peopleIn(scene);
    final visible = people.isNotEmpty && (controlsVisible || !playing);

    return IgnorePointer(
      ignoring: !visible,
      child: AnimatedOpacity(
        duration: const Duration(milliseconds: 250),
        opacity: visible ? 1 : 0,
        child: SafeArea(
          child: Align(
            alignment: Alignment.centerLeft,
            // Leaves room for the buttons above and below
            child: FractionallySizedBox(
              heightFactor: 0.5,
              child: Container(
                width: 260,
                padding: const EdgeInsets.only(left: 16),
                alignment: Alignment.centerLeft,
                child: ListView.separated(
                  shrinkWrap: true,
                  padding: EdgeInsets.zero,
                  itemCount: people.length + 1,
                  separatorBuilder: (context, index) => const SizedBox(height: 6),
                  itemBuilder: (context, index) => index == 0
                      ? Text(
                          context.localized.xrayInThisScene,
                          style: Theme.of(
                            context,
                          ).textTheme.titleSmall?.copyWith(color: Colors.white, shadows: const [Shadow(blurRadius: 4)]),
                        )
                      : _PersonRow(person: people[index - 1]),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _PersonRow extends ConsumerWidget {
  final XRayPerson person;

  const _PersonRow({required this.person});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final id = person.id;
    final role = person.role ?? '';
    const placeHolder = Icon(IconsaxPlusLinear.user, color: Colors.white);
    return Container(
      padding: const EdgeInsets.all(6),
      decoration: BoxDecoration(color: Colors.black.withValues(alpha: 0.6), borderRadius: BorderRadius.circular(8)),
      child: Row(
        spacing: 10,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(6),
            child: SizedBox(
              width: 40,
              height: 50,
              child: id == null
                  ? placeHolder
                  : FladderImage(
                      image: ImageData(
                        path: ref.read(imageUtilityProvider).getItemsImageUrl(id, maxWidth: 120, maxHeight: 150),
                        key: 'xray_$id',
                      ),
                      imageErrorBuilder: (context, error, stack) => placeHolder,
                    ),
            ),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  person.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Colors.white),
                ),
                if (role.isNotEmpty)
                  Text(
                    role,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(color: Colors.white70),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
