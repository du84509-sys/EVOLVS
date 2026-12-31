import 'package:flutter/material.dart';
import 'package:get/get.dart';

enum ProfileAction { post, settings }

class ProfileController extends GetxController {
  final activeAction = Rxn<ProfileAction>();

  Future<void> openAction(
    ProfileAction action,
    Future<void> Function() open,
  ) async {
    if (activeAction.value != null) return;
    activeAction.value = action;
    try {
      await open();
    } finally {
      if (!isClosed) activeAction.value = null;
    }
  }

  final selectedTab = 0.obs;

  ProfileController([ProfileData? initial]) {
    if (initial != null) _profile = initial.obs;
  }

  Rx<ProfileData>? _profile;
  Rx<ProfileData> get _state => _profile ??= const ProfileData().obs;
  ProfileData get data => _state.value;
  String get name => data.name;
  String get handle => '@${data.username}';
  String get role => data.role;
  String get country => data.country;
  final postsCount = 0;
  final connectionsCount = 0;
  int get skillsCount => {
    ...data.curious,
    ...data.canDo,
    ...data.learning,
    ...data.improve,
  }.length;
  List<String> get canDoSkills => data.canDo;
  List<String> get curiositySkills => data.curious;

  void applyChanges(ProfileData next) {
    _state.value = next;
  }

  void selectTab(int index) {
    if (index >= 0 && index < 3) selectedTab.value = index;
  }
}

class ProfileData {
  const ProfileData({
    this.name = 'Dhruv Upadhyay',
    this.username = 'dhruvupadhyay',
    this.role = 'Student',
    this.country = 'India',
    this.age,
    this.bio = '',
    this.photo = const NetworkImage(
      'https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=200',
    ),
    this.canDo = const ['Python', 'AI/ML', 'UI/UX', 'Photography'],
    this.curious = const [
      'Python',
      'Cybersecurity',
      'AI/ML',
      'UI/UX',
      '3D',
      'Animation',
      'Photography',
      'Storytelling',
      'Entrepreneurship',
    ],
    this.learning = const [],
    this.improve = const [],
  });
  final String name, username, role, country, bio;
  final String? age;
  final ImageProvider? photo;
  final List<String> canDo, curious, learning, improve;
}
