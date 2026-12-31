import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../core/app_shared.dart';
import '../../../core/widgets/country_field.dart';
import 'identity_onboarding_controller.dart';

class IdentityOnboardingScreen
    extends GetView<IdentityOnboardingController> {
  const IdentityOnboardingScreen({super.key});

  static const _purple = Color(0xFF8F18F0);

  @override
  Widget build(BuildContext context) {
    return Obx(
          () => Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(32),
              child: Container(
                color: _purple,
                child: Column(
                  children: [
                    _buildTopBar(),
                    Expanded(
                      child: SingleChildScrollView(
                        controller: controller.scrollController,
                        padding: const EdgeInsets.fromLTRB(
                          20, 10, 20, 20,
                        ),
                        child: Column(
                          crossAxisAlignment:
                          CrossAxisAlignment.start,
                          children: [
                            _buildHeaderTitle(),
                            const SizedBox(height: 16),
                            _buildCardContainer(),
                          ],
                        ),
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

  // TOP BAR

  Widget _buildTopBar() {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 20,
        vertical: 12,
      ),
      color: Colors.white,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const EvolvsLogo(),

          ElevatedButton(
            onPressed: controller.isBusy
                ? null
                : controller.logout,
            style: ElevatedButton.styleFrom(
              backgroundColor: _purple,
              foregroundColor: Colors.white,
              elevation: 0,
              padding: const EdgeInsets.symmetric(
                horizontal: 14,
                vertical: 6,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
            ),
            child: Text(
              controller.isLoggingOut
                  ? 'Logging out...'
                  : 'Log out',
              style: GoogleFonts.inter(
                fontSize: 12,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // HEADER TITLE

  Widget _buildHeaderTitle() {
    const stepLabels = [
      '01 / 03 • IDENTITY',
      '02 / 03 • CURIOSITY',
      '03 / 03 • SKILLS',
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'BUILD YOUR\nEVOLV IDENTITY.',
          style: GoogleFonts.inter(
            color: Colors.white,
            fontSize: 28,
            fontWeight: FontWeight.w900,
            height: 1.05,
          ),
        ),

        const SizedBox(height: 6),

        Text(
          "Tell us who you are, what you're curious about, "
              "and what you're focusing on.",
          style: GoogleFonts.inter(
            color: Colors.white70,
            fontSize: 13,
            height: 1.3,
          ),
        ),

        const SizedBox(height: 16),

        Text(
          stepLabels[controller.currentStep],
          style: GoogleFonts.inter(
            color: Colors.white,
            fontSize: 12,
            fontWeight: FontWeight.w800,
            letterSpacing: 1.1,
          ),
        ),

        const SizedBox(height: 8),

        ClipRRect(
          borderRadius: BorderRadius.circular(4),
          child: LinearProgressIndicator(
            value: (controller.currentStep + 1) / 3,
            backgroundColor: Colors.white24,
            valueColor:
            const AlwaysStoppedAnimation<Color>(
              Colors.white,
            ),
            minHeight: 6,
          ),
        ),
      ],
    );
  }

  // MAIN CARD

  Widget _buildCardContainer() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: Colors.black,
          width: 1.5,
        ),
      ),
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (controller.currentStep == 0)
            _buildStep1Identity(),

          if (controller.currentStep == 1)
            _buildStep2Curiosity(),

          if (controller.currentStep == 2)
            _buildStep3Skills(),

          const SizedBox(height: 24),

          Obx(() => _buildLiveProfileCard()),

          const SizedBox(height: 20),

          SizedBox(
            width: double.infinity,
            height: 50,
            child: ElevatedButton(
              onPressed: controller.isBusy
                  ? null
                  : controller.onContinue,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.black,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(25),
                ),
              ),
              child: controller.isSubmitting
                  ? const SizedBox(
                width: 22,
                height: 22,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: Colors.white,
                ),
              )
                  : Text(
                controller.currentStep == 2
                    ? 'Complete Setup →'
                    : 'Continue →',
                style: GoogleFonts.inter(
                  fontSize: 15,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
          ),

          const SizedBox(height: 8),

          Center(
            child: Text(
              controller.currentStep == 0
                  ? 'Enter your name, username and role to continue.'
                  : controller.currentStep == 1
                  ? 'Choose at least 3 skills to continue.'
                  : 'You are all set to evolve!',
              style: GoogleFonts.inter(
                fontSize: 11,
                color: Colors.grey.shade600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // REUSABLE STEP HEADING

  Widget _buildStepHeading(
      String label,
      String title,
      String subtitle,
      ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(
            horizontal: 10,
            vertical: 4,
          ),
          decoration: BoxDecoration(
            color: const Color(0xFFF3E8FF),
            borderRadius: BorderRadius.circular(6),
          ),
          child: Text(
            label,
            style: GoogleFonts.inter(
              fontSize: 11,
              fontWeight: FontWeight.w800,
              color: _purple,
            ),
          ),
        ),

        const SizedBox(height: 12),

        Text(
          title,
          style: GoogleFonts.inter(
            fontSize: 22,
            fontWeight: FontWeight.w900,
            color: Colors.black,
          ),
        ),

        const SizedBox(height: 4),

        Text(
          subtitle,
          style: GoogleFonts.inter(
            fontSize: 13,
            color: Colors.grey.shade600,
          ),
        ),
      ],
    );
  }

  // STEP 01 — IDENTITY

  Widget _buildStep1Identity() {
    final image = controller.profileImage;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildStepHeading(
          'STEP 01 — IDENTITY',
          'WHO ARE YOU?',
          'Start with the basics. You can change these anytime.',
        ),

        const SizedBox(height: 20),

        Center(
          child: GestureDetector(
            onTap: controller.isBusy
                ? null
                : controller.pickImage,
            child: Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: Colors.grey.shade400,
                  width: 1.5,
                ),
                image: image == null
                    ? null
                    : DecorationImage(
                  image: FileImage(image),
                  fit: BoxFit.cover,
                ),
              ),
              child: image == null
                  ? Center(
                child: Text(
                  '+ Add photo',
                  textAlign: TextAlign.center,
                  style: GoogleFonts.inter(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    color: Colors.grey.shade600,
                  ),
                ),
              )
                  : null,
            ),
          ),
        ),

        const SizedBox(height: 20),

        _buildTextFieldLabel('FULL NAME'),

        const SizedBox(height: 6),

        _buildInputField(
          controller.fullNameController,
          'e.g. Priya Sharma',
        ),

        const SizedBox(height: 16),

        _buildTextFieldLabel('USERNAME'),

        const SizedBox(height: 6),

        _buildInputField(
          controller.usernameController,
          'e.g. priya_sharma21',
        ),

        const SizedBox(height: 6),

        Text(
          'Your username is how people will find you. '
              'Example: priya_sharma21',
          style: GoogleFonts.inter(
            fontSize: 11,
            color: Colors.grey.shade500,
          ),
        ),

        const SizedBox(height: 16),

        _buildTextFieldLabel(
          'WHAT DESCRIBES YOU RIGHT NOW?',
        ),

        const SizedBox(height: 8),

        _buildChoices(
          controller.roles,
          controller.selectedRole,
          controller.selectRole,
        ),

        const SizedBox(height: 16),

        _buildTextFieldLabel('COUNTRY'),

        const SizedBox(height: 6),

        CountryField(
          controller: controller.countryController,
          enabled: !controller.isBusy,
        ),

        const SizedBox(height: 16),

        _buildTextFieldLabel('AGE RANGE'),

        const SizedBox(height: 8),

        _buildChoices(
          controller.ageRanges,
          controller.selectedAgeRange,
          controller.selectAgeRange,
        ),

        const SizedBox(height: 16),

        _buildTextFieldLabel('BIO (OPTIONAL)'),

        const SizedBox(height: 6),

        TextField(
          controller: controller.bioController,
          enabled: !controller.isBusy,
          maxLines: 3,
          maxLength: 160,
          decoration: InputDecoration(
            hintText:
            'e.g. Design student who loves UI, '
                'photography and learning AI.',
            hintStyle: GoogleFonts.inter(
              fontSize: 13,
              color: Colors.grey.shade400,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            contentPadding: const EdgeInsets.all(12),
          ),
        ),
      ],
    );
  }

  // REUSABLE CHOICE CHIPS

  Widget _buildChoices(
      List<String> items,
      String? selectedItem,
      void Function(String) onSelected,
      ) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: items.map((item) {
        final selected = item == selectedItem;

        return ChoiceChip(
          label: Text(item),
          selected: selected,
          selectedColor: Colors.black,
          backgroundColor: Colors.grey.shade100,
          labelStyle: GoogleFonts.inter(
            fontSize: 12,
            fontWeight: FontWeight.w700,
            color: selected ? Colors.white : Colors.black,
          ),
          onSelected: controller.isBusy
              ? null
              : (_) => onSelected(item),
        );
      }).toList(),
    );
  }

  // STEP 02 — CURIOSITY

  Widget _buildStep2Curiosity() {
    final categories = controller.filteredSkillCategories;
    final selected = controller.curiousSkills;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildStepHeading(
          'STEP 02 — CURIOSITY',
          'WHAT ARE YOU CURIOUS ABOUT?',
          'Choose the areas you want to explore, '
              'learn about, or understand better.',
        ),

        const SizedBox(height: 16),

        TextField(
          enabled: !controller.isBusy,
          onChanged: controller.searchSkills,
          decoration: InputDecoration(
            hintText: 'Search for a skill...',
            prefixIcon: const Icon(
              Icons.search,
              color: Colors.grey,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 12,
            ),
          ),
        ),

        const SizedBox(height: 16),

        if (categories.isEmpty)
          Text(
            'No matching skills found. Try a different search.',
            style: GoogleFonts.inter(
              fontSize: 12,
              color: Colors.grey.shade600,
            ),
          ),

        _buildSkillCategories(
          categories: categories,
          selectedSkills: selected,
          onSelected: controller.toggleCuriousSkill,
          expandForSearch: controller.hasSearchQuery,
        ),

        const SizedBox(height: 16),

        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.grey.shade50,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: Colors.grey.shade200,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment:
                MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'YOUR SELECTION',
                    style: GoogleFonts.inter(
                      fontSize: 12,
                      fontWeight: FontWeight.w800,
                    ),
                  ),

                  Text(
                    'Selected: ${selected.length}',
                    style: GoogleFonts.inter(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: _purple,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 6),

              Text(
                selected.isEmpty
                    ? 'Nothing picked yet — choose at least 3 skills to continue.'
                    : selected.join(', '),
                style: GoogleFonts.inter(
                  fontSize: 12,
                  color: Colors.grey.shade700,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // STEP 03 — SKILLS

  Widget _buildStep3Skills() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildStepHeading(
          'STEP 03 — SKILLS',
          'WHAT CAN YOU DO?',
          'Choose a list below, then tap skills to add them. '
              'You can switch lists anytime.',
        ),

        const SizedBox(height: 16),

        Row(
          children: [
            _buildTabButton(
              'CAN DO',
              0,
              controller.canDoSkills.length,
            ),

            const SizedBox(width: 8),

            _buildTabButton(
              'LEARNING',
              1,
              controller.learningSkills.length,
            ),

            const SizedBox(width: 8),

            _buildTabButton(
              'IMPROVE',
              2,
              controller.improveSkills.length,
            ),
          ],
        ),

        const SizedBox(height: 16),

        _buildSkillCategories(
          categories: controller.skillCategories,
          selectedSkills: controller.activeSkills,
          onSelected: controller.toggleSkill,
        ),
      ],
    );
  }

  // REUSABLE SKILL CATEGORY WIDGET

  Widget _buildSkillCategories({
    required Map<String, List<String>> categories,
    required Set<String> selectedSkills,
    required void Function(String, bool) onSelected,
    bool expandForSearch = false,
  }) {
    return Column(
      children: categories.entries.map((entry) {
        return ExpansionTile(
          key: ValueKey(
            '${entry.key}-$expandForSearch',
          ),
          initiallyExpanded: expandForSearch,
          title: Text(
            entry.key,
            style: GoogleFonts.inter(
              fontSize: 13,
              fontWeight: FontWeight.w800,
              color: Colors.black,
            ),
          ),
          children: [
            Padding(
              padding: const EdgeInsets.all(8),
              child: Wrap(
                spacing: 6,
                runSpacing: 6,
                children: entry.value.map((skill) {
                  final selected =
                  selectedSkills.contains(skill);

                  return FilterChip(
                    label: Text(skill),
                    selected: selected,
                    selectedColor: _purple,
                    backgroundColor: Colors.grey.shade100,
                    labelStyle: GoogleFonts.inter(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      color: selected
                          ? Colors.white
                          : Colors.black,
                    ),
                    onSelected: controller.isBusy
                        ? null
                        : (value) => onSelected(skill, value),
                  );
                }).toList(),
              ),
            ),
          ],
        );
      }).toList(),
    );
  }

  // SKILL TAB BUTTON

  Widget _buildTabButton(
      String title,
      int index,
      int count,
      ) {
    final active = controller.skillTab == index;

    return Expanded(
      child: GestureDetector(
        onTap: controller.isBusy
            ? null
            : () => controller.selectSkillTab(index),
        child: Container(
          padding: const EdgeInsets.symmetric(
            vertical: 10,
          ),
          decoration: BoxDecoration(
            color: active
                ? Colors.black
                : Colors.grey.shade100,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            children: [
              Text(
                title,
                style: GoogleFonts.inter(
                  fontSize: 11,
                  fontWeight: FontWeight.w800,
                  color: active
                      ? Colors.white
                      : Colors.black,
                ),
              ),

              const SizedBox(height: 2),

              Text(
                '$count',
                style: GoogleFonts.inter(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: active
                      ? _purple
                      : Colors.grey.shade600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // REUSABLE FIELD LABEL

  Widget _buildTextFieldLabel(String label) {
    return Text(
      label,
      style: GoogleFonts.inter(
        fontSize: 11,
        fontWeight: FontWeight.w800,
        color: Colors.black,
        letterSpacing: 0.8,
      ),
    );
  }

  // REUSABLE INPUT FIELD

  Widget _buildInputField(
      TextEditingController textController,
      String hint,
      ) {
    return TextField(
      controller: textController,
      enabled: !controller.isBusy,
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: GoogleFonts.inter(
          fontSize: 13,
          color: Colors.grey.shade400,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 14,
          vertical: 12,
        ),
      ),
    );
  }

  // LIVE PROFILE CARD

  Widget _buildLiveProfileCard() {
    final image = controller.profileImage;
    final curious = controller.curiousSkills;
    final canDo = controller.canDoSkills;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: Colors.black,
          width: 1.2,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment:
            MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'EVOLVS PROFILE',
                style: GoogleFonts.inter(
                  fontSize: 11,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 1.1,
                ),
              ),

              Row(
                children: [
                  Container(
                    width: 7,
                    height: 7,
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      color: _purple,
                    ),
                  ),

                  const SizedBox(width: 4),

                  Text(
                    'LIVE',
                    style: GoogleFonts.inter(
                      fontSize: 10,
                      fontWeight: FontWeight.w800,
                      color: _purple,
                    ),
                  ),
                ],
              ),
            ],
          ),

          const Divider(height: 16),

          Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.grey.shade200,
                  border: Border.all(
                    color: Colors.black,
                    width: 1,
                  ),
                  image: image == null
                      ? null
                      : DecorationImage(
                    image: FileImage(image),
                    fit: BoxFit.cover,
                  ),
                ),
                child: image == null
                    ? const Icon(
                  Icons.person,
                  color: Colors.grey,
                )
                    : null,
              ),

              const SizedBox(width: 10),

              Expanded(
                child: Column(
                  crossAxisAlignment:
                  CrossAxisAlignment.start,
                  children: [
                    Text(
                      controller.previewUsername,
                      style: GoogleFonts.inter(
                        fontSize: 14,
                        fontWeight: FontWeight.w900,
                        color: Colors.black,
                      ),
                    ),

                    Text(
                      controller.previewName
                          .toUpperCase(),
                      style: GoogleFonts.inter(
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        color: Colors.grey.shade600,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 10),

          _buildProfileMetaRow(
            'ROLE',
            controller.previewRole.toUpperCase(),
          ),

          _buildProfileMetaRow(
            'COUNTRY',
            controller.previewCountry,
          ),

          if (curious.isNotEmpty)
            _buildProfileMetaRow(
              'CURIOUS ABOUT',
              curious.take(3).join(' • ') +
                  (curious.length > 3
                      ? ' +${curious.length - 3}'
                      : ''),
            ),

          if (canDo.isNotEmpty)
            _buildProfileMetaRow(
              'I CAN DO',
              canDo.take(3).join(' • '),
            ),
        ],
      ),
    );
  }

  // PROFILE METADATA ROW

  Widget _buildProfileMetaRow(
      String label,
      String value,
      ) {
    return Padding(
      padding: const EdgeInsets.only(top: 6),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: GoogleFonts.inter(
              fontSize: 9,
              fontWeight: FontWeight.w800,
              color: _purple,
              letterSpacing: 0.8,
            ),
          ),

          Text(
            value,
            style: GoogleFonts.inter(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: Colors.black87,
            ),
          ),
        ],
      ),
    );
  }
}
