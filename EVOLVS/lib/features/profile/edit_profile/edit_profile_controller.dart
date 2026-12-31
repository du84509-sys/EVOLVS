import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

import '../../../core/profile_options.dart';
import '../create_post/post_skill_categories.dart';
import '../profile_controller.dart';

enum SkillGroup {
  curious('Areas of curiosity'),
  canDo('Skills I can do'),
  learning('Currently learning'),
  improve('Want to improve');

  const SkillGroup(this.label);
  final String label;
}

class EditProfileController extends GetxController {
  EditProfileController(this.profile) {
    final data = profile.data;
    name.text = data.name;
    username.text = data.username;
    country.text = data.country;
    bio.text = data.bio;
    role = data.role;
    age = data.age;
    photo = data.photo;
    skills = {
      SkillGroup.curious: data.curious.toSet(),
      SkillGroup.canDo: data.canDo.toSet(),
      SkillGroup.learning: data.learning.toSet(),
      SkillGroup.improve: data.improve.toSet(),
    };
  }

  final ProfileController profile;
  final form = GlobalKey<FormState>();
  final skillsKey = GlobalKey();
  final name = TextEditingController();
  final username = TextEditingController();
  final country = TextEditingController();
  final bio = TextEditingController();
  late String role;
  String? age;
  ImageProvider? photo;
  bool picking = false;
  String? photoError;
  bool showSkillError = false;
  late final Map<SkillGroup, Set<String>> skills;

  static final categories = <String, List<String>>{
    ...ProfileOptions.skillCategories,
    'MORE SKILLS': [
      for (final skill
          in postSkillCategories.values.expand((list) => list).toSet())
        if (!ProfileOptions.skillCategories.values.any(
          (list) => list.contains(skill),
        ))
          skill,
    ],
  };

  void setAge(String? value) {
    age = value;
    update();
  }

  void setSkills(SkillGroup group, Set<String> value) {
    skills[group] = value;
    if (skills[SkillGroup.curious]!.length >= 3) showSkillError = false;
    update();
  }

  Future<void> pickPhoto() async {
    if (picking) return;
    picking = true;
    photoError = null;
    update();
    try {
      final file = await ImagePicker().pickImage(
        source: ImageSource.gallery,
        maxWidth: 1024,
        maxHeight: 1024,
        imageQuality: 88,
      );
      if (file == null || isClosed) return;
      final bytes = await file.readAsBytes();
      if (!isClosed) photo = MemoryImage(bytes);
    } catch (_) {
      photoError = 'Could not open this photo. Please try again.';
    } finally {
      if (!isClosed) {
        picking = false;
        update();
      }
    }
  }

  void removePhoto() {
    photo = null;
    photoError = null;
    update();
  }

  void save() {
    if (picking || !form.currentState!.validate()) return;
    if (skills[SkillGroup.curious]!.length < 3) {
      showSkillError = true;
      update();
      Scrollable.ensureVisible(skillsKey.currentContext!, alignment: 0.1);
      return;
    }
    profile.applyChanges(
      ProfileData(
        name: name.text.trim(),
        username: username.text.trim(),
        role: role,
        country: country.text.trim(),
        age: age,
        bio: bio.text.trim(),
        photo: photo,
        curious: skills[SkillGroup.curious]!.toList(),
        canDo: skills[SkillGroup.canDo]!.toList(),
        learning: skills[SkillGroup.learning]!.toList(),
        improve: skills[SkillGroup.improve]!.toList(),
      ),
    );
    Get.back();
  }

  @override
  void onClose() {
    for (final field in [name, username, country, bio]) {
      field.dispose();
    }
    super.onClose();
  }
}
