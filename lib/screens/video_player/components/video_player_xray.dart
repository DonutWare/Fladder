import 'package:material_ui/material_ui.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'package:fladder/models/items/images_models.dart';
import 'package:fladder/models/items/xray_model.dart';
import 'package:fladder/providers/image_provider.dart';
import 'package:fladder/providers/video_player_provider.dart';
import 'package:fladder/providers/xray_provider.dart';
import 'package:fladder/theme.dart';
import 'package:fladder/util/fladder_image.dart';
import 'package:fladder/util/localization_helper.dart';
import 'package:fladder/util/string_extensions.dart';
import 'package:fladder/widgets/shared/modal_side_sheet.dart';

/// Phones have no room for the list over the video: there it is in a side sheet instead.
bool xrayInSheet(BuildContext context) => MediaQuery.sizeOf(context).shortestSide < 600;

/// Lists who is in the current scene, while the controls are visible or the video is paused.
/// Goes between the controls at the top and at the bottom, starting at the top right.
class VideoPlayerXRay extends ConsumerWidget {
  final bool controlsVisible;

  const VideoPlayerXRay({required this.controlsVisible, super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final xray = ref.watch(xrayProvider).asData?.value;
    if (xray == null || xrayInSheet(context)) return const SizedBox.shrink();
    final enabled = ref.watch(xrayEnabledProvider);
    final scene = ref.watch(mediaPlaybackProvider.select((value) => xray.sceneAt(value.position)));
    final playing = ref.watch(mediaPlaybackProvider.select((value) => value.playing));
    final people = scene == null ? const <XRayPerson>[] : xray.peopleIn(scene);
    final visible = enabled && people.isNotEmpty && (controlsVisible || !playing);
    final theme = Theme.of(context);

    return IgnorePointer(
      ignoring: !visible,
      child: AnimatedOpacity(
        duration: const Duration(milliseconds: 250),
        opacity: visible ? 1 : 0,
        child: SafeArea(
          top: false,
          bottom: false,
          child: Align(
            alignment: Alignment.topRight,
            child: Padding(
              // In line with the progress bar, and clear of the subtitles where there is room
              padding: const EdgeInsets.fromLTRB(0, 16, 28, 80),
              child: SizedBox(
                width: 360,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: Text(
                        context.localized.xrayInThisScene,
                        style: theme.textTheme.titleLarge?.copyWith(
                          color: theme.colorScheme.onSurface,
                          fontWeight: FontWeight.bold,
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
                        separatorBuilder: (context, index) => const SizedBox(height: 10),
                        itemBuilder: (context, index) => _PersonRow(person: people[index], large: true),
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

/// The people of the current scene in a side sheet, kept up to date while the video plays.
class _XRaySheetContent extends ConsumerWidget {
  const _XRaySheetContent();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final xray = ref.watch(xrayProvider).asData?.value;
    final scene = ref.watch(mediaPlaybackProvider.select((value) => xray?.sceneAt(value.position)));
    final people = scene == null ? const <XRayPerson>[] : xray!.peopleIn(scene);
    if (people.isEmpty) {
      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Text(context.localized.xrayNobody, style: Theme.of(context).textTheme.bodyLarge),
      );
    }
    return ListView.separated(
      key: ObjectKey(scene),
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
      itemCount: people.length,
      separatorBuilder: (context, index) => const SizedBox(height: 8),
      itemBuilder: (context, index) => _PersonRow(person: people[index], large: false),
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
    final theme = Theme.of(context);
    final placeHolder = Container(
      color: theme.colorScheme.primaryContainer.withValues(alpha: 0.5),
      alignment: Alignment.center,
      child: Text(person.name.getInitials(), style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
    );
    return Card(
      elevation: 0,
      // Over the video, or on the side sheet
      color: large ? theme.colorScheme.surface.withValues(alpha: 0.75) : theme.colorScheme.surfaceContainerHigh,
      child: Padding(
        padding: EdgeInsets.all(large ? 10 : 8),
        child: Row(
          spacing: large ? 16 : 12,
          children: [
            Container(
              width: large ? 64 : 48,
              height: large ? 80 : 60,
              clipBehavior: Clip.antiAlias,
              decoration: BoxDecoration(borderRadius: FladderTheme.smallShape.borderRadius),
              foregroundDecoration: FladderTheme.defaultPosterDecoration,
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
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    person.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: (large ? theme.textTheme.titleLarge : theme.textTheme.titleMedium)?.copyWith(
                      color: theme.colorScheme.onSurface,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  if (role.isNotEmpty)
                    Text(
                      role,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: (large ? theme.textTheme.titleMedium : theme.textTheme.titleSmall)?.copyWith(
                        color: theme.colorScheme.onSurface.withValues(alpha: 0.65),
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Turns the list on and off, or on phones opens it in a side sheet.
/// Not there when the server has no X-Ray data for the video.
class XRayToggleButton extends ConsumerWidget {
  const XRayToggleButton({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (ref.watch(xrayProvider).asData?.value == null) return const SizedBox.shrink();
    final inSheet = xrayInSheet(context);
    final enabled = inSheet || ref.watch(xrayEnabledProvider);
    // The same as the buttons next to it, on or off
    final color = Theme.of(context).colorScheme.onSurfaceVariant;
    return IconButton(
      tooltip: 'X-Ray',
      isSelected: enabled,
      onPressed: inSheet
          ? () => showModalSideSheet(
              context,
              header: Text(context.localized.xrayInThisScene),
              closeButton: true,
              content: const _XRaySheetContent(),
            )
          : () => ref.read(xrayEnabledProvider.notifier).toggle(),
      icon: Opacity(
        opacity: enabled ? 1 : 0.6,
        child: SvgPicture.string(
          enabled ? _logo : _logoOff,
          width: 24,
          height: 24,
          colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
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
