import 'package:material_ui/material_ui.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:iconsax_plus/iconsax_plus.dart';

import 'package:fladder/models/items/images_models.dart';
import 'package:fladder/models/items/xray_model.dart';
import 'package:fladder/providers/image_provider.dart';
import 'package:fladder/providers/video_player_provider.dart';
import 'package:fladder/providers/xray_provider.dart';
import 'package:fladder/util/fladder_image.dart';
import 'package:fladder/util/localization_helper.dart';

/// Lists who is in the current scene, while the controls are visible or the video is paused.
/// Goes between the controls at the top and at the bottom, starting right under the title.
class VideoPlayerXRay extends ConsumerWidget {
  final bool controlsVisible;

  const VideoPlayerXRay({required this.controlsVisible, super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final xray = ref.watch(xrayProvider).asData?.value;
    if (xray == null) return const SizedBox.shrink();
    final enabled = ref.watch(xrayEnabledProvider);
    final scene = ref.watch(mediaPlaybackProvider.select((value) => xray.sceneAt(value.position)));
    final playing = ref.watch(mediaPlaybackProvider.select((value) => value.playing));
    final people = scene == null ? const <XRayPerson>[] : xray.peopleIn(scene);
    final visible = enabled && people.isNotEmpty && (controlsVisible || !playing);
    final large = MediaQuery.sizeOf(context).shortestSide >= 600;

    return IgnorePointer(
      ignoring: !visible,
      child: AnimatedOpacity(
        duration: const Duration(milliseconds: 250),
        opacity: visible ? 1 : 0,
        child: SafeArea(
          top: false,
          bottom: false,
          child: Align(
            alignment: Alignment.topLeft,
            child: Padding(
              // In line with the progress bar, and clear of the subtitles where there is room
              padding: large ? const EdgeInsets.fromLTRB(28, 16, 0, 80) : const EdgeInsets.fromLTRB(16, 4, 0, 4),
              child: SizedBox(
                width: large ? 340 : 260,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: EdgeInsets.only(bottom: large ? 12 : 6),
                      child: Text(
                        context.localized.xrayInThisScene,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: large ? 18 : 15,
                          fontWeight: FontWeight.w600,
                          shadows: const [Shadow(blurRadius: 4)],
                        ),
                      ),
                    ),
                    Flexible(
                      child: ListView.separated(
                        // Back to the top for another scene
                        key: ObjectKey(scene),
                        shrinkWrap: true,
                        padding: EdgeInsets.zero,
                        itemCount: people.length,
                        separatorBuilder: (context, index) => SizedBox(height: large ? 10 : 6),
                        itemBuilder: (context, index) => _PersonRow(person: people[index], large: large),
                      ),
                    ),
                  ],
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
  final bool large;

  const _PersonRow({required this.person, required this.large});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final id = person.id;
    final role = person.role ?? '';
    const placeHolder = Icon(IconsaxPlusLinear.user, color: Colors.white);
    return Container(
      padding: EdgeInsets.all(large ? 10 : 6),
      decoration: BoxDecoration(color: Colors.black.withValues(alpha: 0.6), borderRadius: BorderRadius.circular(12)),
      child: Row(
        spacing: large ? 16 : 10,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: SizedBox(
              width: large ? 64 : 44,
              height: large ? 80 : 55,
              child: id == null
                  ? placeHolder
                  : FladderImage(
                      image: ImageData(
                        path: ref.read(imageUtilityProvider).getItemsImageUrl(id, maxWidth: 200, maxHeight: 250),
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
                  style: TextStyle(color: Colors.white, fontSize: large ? 20 : 16, fontWeight: FontWeight.w600),
                ),
                if (role.isNotEmpty)
                  Text(
                    role,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(color: Colors.white70, fontSize: large ? 16 : 13),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Turns the list on and off. Not there when the server has no X-Ray data for the video.
class XRayToggleButton extends ConsumerWidget {
  const XRayToggleButton({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (ref.watch(xrayProvider).asData?.value == null) return const SizedBox.shrink();
    final enabled = ref.watch(xrayEnabledProvider);
    return IconButton(
      tooltip: 'X-Ray',
      isSelected: enabled,
      onPressed: () => ref.read(xrayEnabledProvider.notifier).toggle(),
      icon: Opacity(
        opacity: enabled ? 1 : 0.6,
        child: SvgPicture.string(
          enabled ? _logo : _logoOff,
          width: 24,
          height: 24,
          colorFilter: const ColorFilter.mode(Colors.white, BlendMode.srcIn),
        ),
      ),
    );
  }
}

const _frame =
    '<path d="M56 152V116a60 60 0 0 1 60-60h36M360 56h36a60 60 0 0 1 60 60v36'
    'M456 360v36a60 60 0 0 1-60 60h-36M152 456h-36a60 60 0 0 1-60-60v-36" '
    'fill="none" stroke="#fff" stroke-width="26" stroke-linecap="round"/>'
    '<circle cx="256" cy="256" r="62" fill="#fff"/>';

const _logo =
    '<svg xmlns="http://www.w3.org/2000/svg" viewBox="36 36 440 440">$_frame'
    '<path d="M164 256H88A168 168 0 0 1 172 110.5L210 176.3A92 92 0 0 0 164 256Z'
    'M302 176.3L340 110.5A168 168 0 0 1 424 256H348A92 92 0 0 0 302 176.3Z'
    'M302 335.7L340 401.5A168 168 0 0 1 172 401.5L210 335.7A92 92 0 0 0 302 335.7Z" fill="#fff"/></svg>';

const _logoOff =
    '<svg xmlns="http://www.w3.org/2000/svg" viewBox="36 36 440 440">$_frame'
    '<path d="M84 428L428 84" stroke="#fff" stroke-width="34" stroke-linecap="round"/></svg>';
