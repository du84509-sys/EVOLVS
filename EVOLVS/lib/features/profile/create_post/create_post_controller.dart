import 'dart:typed_data';

import 'package:file_selector/file_selector.dart' as files;
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

enum PostMediaType { photo, video, document }

class PostAttachment {
  const PostAttachment(this.type, this.file, {this.original, this.preview});

  final PostMediaType type;
  final XFile file;
  final Uint8List? original;
  final Uint8List? preview;
}

class CreatePostController extends GetxController {
  CreatePostController(this.skills);

  final List<String> skills;
  final captionController = TextEditingController();
  final selectedSkill = RxnString();
  final attachment = Rxn<PostAttachment>();
  final busy = false.obs;
  final message = ''.obs;

  Future<void> pick(
    PostMediaType type,
    Future<Uint8List?> Function(Uint8List bytes) crop,
  ) async {
    if (busy.value) return;
    busy.value = true;
    message.value = '';
    try {
      final file = switch (type) {
        PostMediaType.photo => await ImagePicker().pickImage(
          source: ImageSource.gallery,
          maxWidth: 4096,
          maxHeight: 4096,
        ),
        PostMediaType.video => await ImagePicker().pickVideo(
          source: ImageSource.gallery,
        ),
        PostMediaType.document => await files.openFile(
          acceptedTypeGroups: const [
            files.XTypeGroup(
              label: 'Documents',
              extensions: ['pdf', 'txt', 'doc', 'docx'],
              mimeTypes: [
                'application/pdf',
                'text/plain',
                'application/msword',
                'application/vnd.openxmlformats-officedocument.wordprocessingml.document',
              ],
              uniformTypeIdentifiers: [
                'com.adobe.pdf',
                'public.plain-text',
                'com.microsoft.word.doc',
                'org.openxmlformats.wordprocessingml.document',
              ],
            ),
          ],
        ),
      };
      if (file == null || isClosed) return;
      if (type == PostMediaType.photo) {
        final bytes = await file.readAsBytes();
        if (isClosed) return;
        final result = await crop(bytes);
        if (result == null || isClosed) return;
        attachment.value = PostAttachment(
          type,
          file,
          original: bytes,
          preview: result,
        );
      } else {
        attachment.value = PostAttachment(type, file);
      }
    } catch (_) {
      if (!isClosed) {
        message.value = 'Could not open this attachment. Please try again.';
      }
    } finally {
      if (!isClosed) busy.value = false;
    }
  }

  @override
  void onClose() {
    captionController.dispose();
    super.onClose();
  }
}
