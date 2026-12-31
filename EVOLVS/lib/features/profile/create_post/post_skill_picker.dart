import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import 'post_skill_categories.dart';

class PostSkillPicker extends StatefulWidget {
  const PostSkillPicker({
    super.key,
    required this.initial,
    this.categories = postSkillCategories,
  });

  final Set<String> initial;
  final Map<String, List<String>> categories;

  @override
  State<PostSkillPicker> createState() => _PostSkillPickerState();
}

class _PostSkillPickerState extends State<PostSkillPicker> {
  late final selected = {...widget.initial};
  final scroll = ScrollController();

  @override
  void dispose() {
    scroll.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final content = Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 16, 12, 14),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Choose Skills',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFF301D56),
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      '${selected.length} ${selected.length == 1 ? "skill" : "skills"} selected',
                      style: const TextStyle(color: Color(0xFF80689F)),
                    ),
                  ],
                ),
              ),
              IconButton.outlined(
                tooltip: 'Close',
                style: IconButton.styleFrom(
                  side: const BorderSide(color: AppColors.cardBorder),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: () => Navigator.pop(context),
                icon: const Icon(Icons.close, size: 20),
              ),
            ],
          ),
        ),
        Expanded(
          child: Scrollbar(
            controller: scroll,
            thumbVisibility: true,
            child: SingleChildScrollView(
              controller: scroll,
              padding: const EdgeInsets.symmetric(horizontal: 18),
              child: Column(
                children: [
                  for (final entry in widget.categories.entries)
                    _category(entry.key, entry.value),
                ],
              ),
            ),
          ),
        ),
        const Divider(height: 1, color: AppColors.cardBorder),
        Padding(
          padding: const EdgeInsets.all(16),
          child: OverflowBar(
            alignment: MainAxisAlignment.end,
            spacing: 10,
            children: [
              OutlinedButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Cancel'),
              ),
              FilledButton(
                style: FilledButton.styleFrom(
                  backgroundColor: AppColors.accentPurple,
                ),
                onPressed: () => Navigator.pop(context, selected),
                child: const Text('Done'),
              ),
            ],
          ),
        ),
      ],
    );
    if (size.shortestSide < 600) {
      return Dialog.fullscreen(backgroundColor: Colors.white, child: content);
    }
    return Dialog(
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: SizedBox(width: 710, height: 760, child: content),
    );
  }

  Widget _category(String title, List<String> skills) {
    final border = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(14),
      side: const BorderSide(color: AppColors.cardBorder),
    );
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: ExpansionTile(
        shape: border,
        collapsedShape: border,
        initiallyExpanded:
            widget.categories.keys.take(2).contains(title) ||
            skills.any(widget.initial.contains),
        title: Text(
          title,
          style: const TextStyle(
            fontSize: 13,
            letterSpacing: 0.5,
            fontWeight: FontWeight.w800,
            color: Color(0xFF301D56),
          ),
        ),
        childrenPadding: const EdgeInsets.fromLTRB(14, 0, 14, 14),
        children: [
          Align(
            alignment: Alignment.centerLeft,
            child: Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final skill in skills)
                  FilterChip(
                    label: Text(skill),
                    selected: selected.contains(skill),
                    backgroundColor: Colors.white,
                    selectedColor: AppColors.purpleChipBg,
                    checkmarkColor: AppColors.accentPurple,
                    shape: const StadiumBorder(),
                    side: BorderSide(
                      color: selected.contains(skill)
                          ? AppColors.accentPurple
                          : AppColors.cardBorder,
                    ),
                    onSelected: (value) => setState(() {
                      if (value) {
                        selected.add(skill);
                      } else {
                        selected.remove(skill);
                      }
                    }),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
