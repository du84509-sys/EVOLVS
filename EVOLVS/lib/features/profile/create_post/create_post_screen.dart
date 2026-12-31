import 'dart:io';
import 'dart:typed_data';

import 'package:crop_your_image/crop_your_image.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:video_player/video_player.dart';

import '../../../core/theme/app_colors.dart';
import '../widgets/profile_dialog.dart';
import 'create_post_binding.dart';
import 'create_post_controller.dart';
import 'post_skill_picker.dart';

class CreatePostScreen extends GetView<CreatePostController> {
  const CreatePostScreen({super.key});

  static Future<void> open(BuildContext context) async {
    if (Get.isRegistered<CreatePostController>()) return;
    CreatePostBinding().dependencies();
    try {
      await showProfileDialog(context, const CreatePostScreen());
    } finally {
      Get.delete<CreatePostController>();
    }
  }

  Future<Uint8List?> _crop(BuildContext context, Uint8List bytes) {
    if (!context.mounted) return Future.value(null);
    return showDialog<Uint8List>(
      context: context,
      barrierDismissible: false,
      builder: (_) => _CropDialog(bytes: bytes),
    );
  }

  @override
  Widget build(BuildContext context) {
    // Capture the route's controller once for callbacks that finish asynchronously.
    final draft = controller;
    return Dialog(
      insetPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 760),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(18),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  const CircleAvatar(
                    backgroundColor: AppColors.purpleChipBg,
                    foregroundColor: AppColors.accentPurple,
                    child: Icon(Icons.person_outline),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: TextField(
                      controller: draft.captionController,
                      maxLength: 2200,
                      minLines: 1,
                      maxLines: 5,
                      textCapitalization: TextCapitalization.sentences,
                      decoration: InputDecoration(
                        hintText: 'What did you learn today?',
                        counterText: '',
                        filled: true,
                        fillColor: AppColors.appBackground,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                  ),
                  IconButton(
                    tooltip: 'Close',
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.close, size: 18),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Align(
                alignment: Alignment.centerLeft,
                child: Obx(
                  () => Wrap(
                    spacing: 6,
                    children: [
                      ActionChip(
                        onPressed: () async {
                          FocusScope.of(context).unfocus();
                          final result = await showDialog<Set<String>>(
                            context: context,
                            builder: (_) => PostSkillPicker(
                              initial: draft.selectedSkills.toSet(),
                            ),
                          );
                          if (result != null && !draft.isClosed) {
                            draft.selectedSkills.assignAll(result);
                          }
                        },
                        avatar: const Icon(
                          Icons.sell_outlined,
                          size: 16,
                          color: AppColors.accentPurple,
                        ),
                        label: const Text('Choose Skills'),
                        backgroundColor: Colors.white,
                        side: const BorderSide(
                          color: AppColors.purpleChipBorder,
                        ),
                      ),
                      for (final skill in draft.selectedSkills)
                        InputChip(
                          label: Text(skill),
                          backgroundColor: AppColors.purpleChipBg,
                          onDeleted: () => draft.selectedSkills.remove(skill),
                        ),
                    ],
                  ),
                ),
              ),
              Obx(() {
                final item = draft.attachment.value;
                if (item == null) return const SizedBox.shrink();
                return Card(
                  clipBehavior: Clip.antiAlias,
                  child: Column(
                    children: [
                      if (item.type == PostMediaType.photo)
                        SizedBox(
                          height: 200,
                          width: double.infinity,
                          child: Image.memory(
                            item.preview!,
                            fit: BoxFit.contain,
                          ),
                        ),
                      if (item.type == PostMediaType.video)
                        SizedBox(
                          height: 220,
                          child: _VideoPreview(
                            key: ObjectKey(item),
                            file: item.file,
                          ),
                        ),
                      ListTile(
                        leading: Icon(
                          item.type == PostMediaType.document
                              ? Icons.description_outlined
                              : Icons.attachment,
                        ),
                        title: Text(
                          item.file.name,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            if (item.type == PostMediaType.photo)
                              IconButton(
                                tooltip: 'Edit crop',
                                icon: const Icon(Icons.crop),
                                onPressed: () async {
                                  final result = await _crop(
                                    context,
                                    item.original!,
                                  );
                                  if (result != null && context.mounted) {
                                    draft.attachment.value = PostAttachment(
                                      item.type,
                                      item.file,
                                      original: item.original,
                                      preview: result,
                                    );
                                  }
                                },
                              ),
                            IconButton(
                              tooltip: 'Remove attachment',
                              icon: const Icon(Icons.close),
                              onPressed: () => draft.attachment.value = null,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              }),
              const Divider(height: 24),
              Obx(() {
                final disabled = draft.busy.value;
                final mediaButtons = Wrap(
                  spacing: 6,
                  runSpacing: 4,
                  children: [
                    for (final (type, label, icon) in const [
                      (
                        PostMediaType.video,
                        'Short Video',
                        Icons.videocam_outlined,
                      ),
                      (PostMediaType.photo, 'Photos', Icons.image_outlined),
                      (
                        PostMediaType.document,
                        'Document',
                        Icons.description_outlined,
                      ),
                    ])
                      OutlinedButton.icon(
                        onPressed: disabled
                            ? null
                            : () => draft.pick(
                                type,
                                (bytes) => _crop(context, bytes),
                              ),
                        label: Text(label),
                        icon: Icon(icon, size: 17),
                      ),
                  ],
                );
                final post = FilledButton(
                  style: FilledButton.styleFrom(
                    backgroundColor: AppColors.postButtonLilac,
                  ),
                  onPressed: disabled
                      ? null
                      : () => draft.message.value = 'API is not connected yet.',
                  child: const Text('Post'),
                );
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    LayoutBuilder(
                      builder: (context, size) => size.maxWidth >= 540
                          ? Row(
                              children: [
                                Expanded(child: mediaButtons),
                                post,
                              ],
                            )
                          : Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                mediaButtons,
                                Align(
                                  alignment: Alignment.centerRight,
                                  child: post,
                                ),
                              ],
                            ),
                    ),
                    if (disabled) const LinearProgressIndicator(),
                    if (draft.message.value.isNotEmpty)
                      Semantics(
                        liveRegion: true,
                        child: Text(draft.message.value),
                      ),
                  ],
                );
              }),
            ],
          ),
        ),
      ),
    );
  }
}

class _CropDialog extends StatefulWidget {
  const _CropDialog({required this.bytes});
  final Uint8List bytes;

  @override
  State<_CropDialog> createState() => _CropDialogState();
}

class _CropDialogState extends State<_CropDialog> {
  final crop = CropController();
  bool ready = false;
  bool saving = false;
  bool failed = false;

  @override
  Widget build(BuildContext context) {
    return Dialog(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 560, maxHeight: 560),
        child: Column(
          children: [
            ListTile(
              title: const Text('Crop photo'),
              trailing: IconButton(
                tooltip: 'Cancel',
                icon: const Icon(Icons.close),
                onPressed: () => Navigator.pop(context),
              ),
            ),
            Expanded(
              child: Crop(
                controller: crop,
                image: widget.bytes,
                onStatusChanged: (status) {
                  if (mounted && ready != (status == CropStatus.ready)) {
                    setState(() => ready = status == CropStatus.ready);
                  }
                },
                onCropped: (result) {
                  if (!mounted) return;
                  switch (result) {
                    case CropSuccess(:final croppedImage):
                      Navigator.pop(context, croppedImage);
                    case CropFailure():
                      setState(() {
                        saving = false;
                        failed = true;
                      });
                  }
                },
              ),
            ),
            if (failed)
              const Text('Crop failed. Try again or use the original.'),
            Padding(
              padding: const EdgeInsets.all(8),
              child: Wrap(
                spacing: 8,
                children: [
                  TextButton(
                    onPressed: saving
                        ? null
                        : () => Navigator.pop(context, widget.bytes),
                    child: const Text('Use original'),
                  ),
                  FilledButton(
                    onPressed: !ready || saving
                        ? null
                        : () {
                            setState(() {
                              saving = true;
                              failed = false;
                            });
                            crop.crop();
                          },
                    child: const Text('Apply crop'),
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

class _VideoPreview extends StatefulWidget {
  const _VideoPreview({super.key, required this.file});

  final XFile file;

  @override
  State<_VideoPreview> createState() => _VideoPreviewState();
}

class _VideoPreviewState extends State<_VideoPreview> {
  late final VideoPlayerController _player;
  late final Future<void> _ready;

  @override
  void initState() {
    super.initState();

    _player = kIsWeb
        ? VideoPlayerController.networkUrl(Uri.parse(widget.file.path))
        : VideoPlayerController.file(File(widget.file.path));

    _ready = _player.initialize();
  }

  @override
  void dispose() {
    _player.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<void>(
      future: _ready,
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return const Center(child: Text('Could not play this video.'));
        }

        if (snapshot.connectionState != ConnectionState.done) {
          return const Center(child: CircularProgressIndicator());
        }

        return Column(
          children: [
            Expanded(
              child: Center(
                child: AspectRatio(
                  aspectRatio: _player.value.aspectRatio,
                  child: VideoPlayer(_player),
                ),
              ),
            ),
            ValueListenableBuilder<VideoPlayerValue>(
              valueListenable: _player,
              builder: (context, value, _) {
                return IconButton(
                  tooltip: value.isPlaying ? 'Pause video' : 'Play video',
                  icon: Icon(
                    value.isPlaying
                        ? Icons.pause_circle_filled
                        : Icons.play_circle_fill,
                  ),
                  iconSize: 40,
                  onPressed: value.isPlaying ? _player.pause : _player.play,
                );
              },
            ),
          ],
        );
      },
    );
  }
}
