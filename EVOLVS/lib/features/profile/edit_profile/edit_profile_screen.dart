import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/profile_options.dart';
import '../../../core/widgets/country_field.dart';
import '../../../core/theme/app_colors.dart';
import '../create_post/post_skill_picker.dart';
import 'edit_profile_controller.dart';

class EditProfileScreen extends GetView<EditProfileController> {
  const EditProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<EditProfileController>(
      initState: (_) {
        if (Get.arguments == 'skills') {
          final draft = controller;
          WidgetsBinding.instance.addPostFrameCallback((_) {
            final target = draft.skillsKey.currentContext;
            if (target != null) Scrollable.ensureVisible(target);
          });
        }
      },
      builder: (draft) => Scaffold(
        backgroundColor: AppColors.appBackground,
        appBar: AppBar(
          backgroundColor: Colors.white,
          title: const Text(
            'Edit Profile',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800),
          ),
          actions: [
            Padding(
              padding: const EdgeInsets.only(right: 14),
              child: FilledButton(
                style: FilledButton.styleFrom(
                  backgroundColor: AppColors.accentPurple,
                ),
                onPressed: draft.picking ? null : draft.save,
                child: const Text('Save'),
              ),
            ),
          ],
        ),
        body: SafeArea(
          child: SingleChildScrollView(
            keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
            padding: const EdgeInsets.all(16),
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 620),
                child: Form(
                  key: draft.form,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const Text(
                        'The profile API is not connected yet. Changes last only for this session.',
                        style: TextStyle(
                          color: AppColors.textMuted,
                          fontSize: 13,
                        ),
                      ),
                      const SizedBox(height: 16),
                      _card([
                        Center(
                          child: CircleAvatar(
                            radius: 46,
                            backgroundColor: AppColors.purpleChipBg,
                            foregroundImage: draft.photo,
                            child: const Icon(
                              Icons.person_outline,
                              size: 44,
                              color: AppColors.accentPurple,
                            ),
                          ),
                        ),
                        Wrap(
                          alignment: WrapAlignment.center,
                          children: [
                            TextButton.icon(
                              onPressed: draft.picking ? null : draft.pickPhoto,
                              icon: const Icon(
                                Icons.photo_camera_outlined,
                                size: 18,
                              ),
                              label: Text(
                                draft.photo == null
                                    ? 'Add photo'
                                    : 'Change photo',
                              ),
                            ),
                            if (draft.photo != null)
                              TextButton(
                                onPressed: draft.picking
                                    ? null
                                    : draft.removePhoto,
                                child: const Text('Remove'),
                              ),
                          ],
                        ),
                        if (draft.photoError != null)
                          Text(
                            draft.photoError!,
                            style: const TextStyle(color: Colors.red),
                          ),
                        _title('Personal details'),
                        TextFormField(
                          controller: draft.name,
                          textCapitalization: TextCapitalization.words,
                          decoration: _input('Full name'),
                          validator: (value) => value!.trim().isEmpty
                              ? 'Enter your full name.'
                              : null,
                        ),
                        const SizedBox(height: 16),
                        TextFormField(
                          controller: draft.username,
                          autocorrect: false,
                          decoration: _input('Username')
                              .copyWith(prefixText: '@'),
                          validator: (value) =>
                              value!.trim().isEmpty ||
                                  RegExp(r'[@\s]').hasMatch(value.trim())
                              ? 'Enter a username without spaces or @.'
                              : null,
                        ),
                        const SizedBox(height: 16),
                        DropdownButtonFormField<String>(
                          initialValue: draft.role,
                          decoration: _input('Role'),
                          items: [
                            for (final role in ProfileOptions.roles)
                              DropdownMenuItem(value: role, child: Text(role)),
                          ],
                          onChanged: (role) {
                            if (role != null) draft.role = role;
                          },
                        ),
                        const SizedBox(height: 16),
                        CountryField(
                          controller: draft.country,
                          label: 'Country',
                        ),
                        const SizedBox(height: 18),
                        const Text(
                          'Age range',
                          style: TextStyle(fontWeight: FontWeight.w600),
                        ),
                        const SizedBox(height: 6),
                        Wrap(
                          spacing: 6,
                          children: [
                            for (final age in ProfileOptions.ageRanges)
                              ChoiceChip(
                                label: Text(age),
                                selected: draft.age == age,
                                selectedColor: AppColors.purpleChipBg,
                                onSelected: (selected) =>
                                    draft.setAge(selected ? age : null),
                              ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        TextFormField(
                          controller: draft.bio,
                          maxLength: 160,
                          maxLines: 3,
                          decoration: _input('Bio'),
                          textCapitalization: TextCapitalization.sentences,
                        ),
                      ]),
                      const SizedBox(height: 16),
                      KeyedSubtree(
                        key: draft.skillsKey,
                        child: _card([
                          _title('Skills & Curiosities'),
                          Text(
                            'Choose at least 3 areas of curiosity.',
                            style: TextStyle(
                              color: draft.showSkillError
                                  ? Colors.red
                                  : AppColors.textMuted,
                            ),
                          ),
                          for (final group in SkillGroup.values) ...[
                            const Divider(
                              height: 24,
                              color: AppColors.cardBorder,
                            ),
                            _skills(context, draft, group),
                          ],
                        ]),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _skills(
    BuildContext context,
    EditProfileController draft,
    SkillGroup group,
  ) {
    final selected = draft.skills[group]!;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                group.label,
                style: const TextStyle(fontWeight: FontWeight.w700),
              ),
            ),
            TextButton(
              onPressed: () async {
                FocusScope.of(context).unfocus();
                final result = await showDialog<Set<String>>(
                  context: context,
                  builder: (_) => PostSkillPicker(
                    initial: selected,
                    categories: EditProfileController.categories,
                  ),
                );
                if (result != null && !draft.isClosed) {
                  draft.setSkills(group, result);
                }
              },
              child: Text(selected.isEmpty ? 'Add' : 'Edit'),
            ),
          ],
        ),
        Wrap(
          spacing: 6,
          runSpacing: 6,
          children: [
            for (final skill in selected)
              Chip(
                label: Text(skill),
                backgroundColor: AppColors.purpleChipBg,
                side: BorderSide.none,
                shape: const StadiumBorder(),
              ),
          ],
        ),
      ],
    );
  }

  Widget _title(String label) => Padding(
    padding: const EdgeInsets.only(bottom: 16),
    child: Text(
      label,
      style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w800),
    ),
  );

  InputDecoration _input(String label) => InputDecoration(
    labelText: label,
    border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(14),
      borderSide: const BorderSide(color: AppColors.inputBorder),
    ),
  );

  Widget _card(List<Widget> children) => Container(
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(20),
      border: Border.all(color: AppColors.cardBorder),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: children,
    ),
  );
}
