import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/constants/current_user.dart';
import '../../../core/widgets/safe_avatar.dart';
import 'media_pill.dart';

class CreatePostCard extends StatelessWidget {
  const CreatePostCard({
    super.key,
    required this.captionController,
    required this.charCount,
    required this.selectedMediaType,
    required this.onCaptionChanged,
    required this.onMediaSelected,
    required this.onPost,
  });

  final TextEditingController captionController;
  final int charCount;
  final String selectedMediaType;
  final ValueChanged<String> onCaptionChanged;
  final ValueChanged<String> onMediaSelected;
  final VoidCallback onPost;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.pureWhite,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.cardBorder),
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              buildSafeAvatar(CurrentUser.avatarUrl, radius: 18),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Upload photos',
                    style: TextStyle(
                      fontSize: 14,
                      color: AppColors.textMuted,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 4),
                  OutlinedButton(
                    onPressed: () {},
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 0),
                      side: const BorderSide(color: AppColors.inputBorder),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                      minimumSize: const Size(60, 32),
                    ),
                    child: const Text(
                      'Choose Photos',
                      style: TextStyle(fontSize: 12, color: AppColors.textBlack, fontWeight: FontWeight.w600),
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 14),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              color: AppColors.pureWhite,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppColors.inputBorder),
            ),
            child: Column(
              children: [
                TextField(
                  controller: captionController,
                  maxLines: 3,
                  maxLength: 2200,
                  buildCounter: (context, {required currentLength, required isFocused, maxLength}) => null,
                  onChanged: onCaptionChanged,
                  decoration: InputDecoration(
                    hintText: 'Write a caption for your post...',
                    hintStyle: TextStyle(color: Colors.grey.shade400, fontSize: 13),
                    border: InputBorder.none,
                    isDense: true,
                    contentPadding: EdgeInsets.zero,
                  ),
                ),
                Align(
                  alignment: Alignment.bottomRight,
                  child: Text(
                    '$charCount/2200',
                    style: const TextStyle(fontSize: 11, color: AppColors.textMuted),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              border: Border.all(color: AppColors.accentPurple, width: 1.2),
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.bookmark_outline_rounded, size: 14, color: AppColors.accentPurple),
                SizedBox(width: 4),
                Text(
                  'Choose Skill',
                  style: TextStyle(fontSize: 12, color: AppColors.accentPurple, fontWeight: FontWeight.w600),
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              MediaPill(
                icon: Icons.movie_outlined,
                label: 'Short Video',
                isSelected: selectedMediaType == 'video',
                onTap: () => onMediaSelected('video'),
              ),
              MediaPill(
                icon: Icons.photo_library_outlined,
                label: 'Photos',
                isSelected: selectedMediaType == 'photo',
                onTap: () => onMediaSelected('photo'),
              ),
              MediaPill(
                icon: Icons.insert_drive_file_outlined,
                label: 'Document',
                isSelected: selectedMediaType == 'document',
                onTap: () => onMediaSelected('document'),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Align(
            alignment: Alignment.centerRight,
            child: ElevatedButton(
              onPressed: onPost,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.postButtonLilac,
                foregroundColor: AppColors.pureWhite,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                elevation: 0,
                padding: const EdgeInsets.symmetric(horizontal: 26, vertical: 10),
              ),
              child: const Text(
                'Post',
                style: TextStyle(fontWeight: FontWeight.w700, fontSize: 13),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
