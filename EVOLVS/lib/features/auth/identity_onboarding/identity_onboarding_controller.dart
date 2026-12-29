import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

import '../auth_api_service.dart';
import '../../navigation/main_navigation_shell.dart';
import '../../../app/routes/app_routes.dart';

class IdentityOnboardingController extends GetxController {
  IdentityOnboardingController({
    required this.userEmail,
    required AuthApiService authApi,
    required ImagePicker imagePicker,
  })  : _authApi = authApi,
        _imagePicker = imagePicker;

  final String userEmail;
  final AuthApiService _authApi;
  final ImagePicker _imagePicker;

  // TEXT CONTROLLERS

  final fullNameController = TextEditingController();
  final usernameController = TextEditingController();
  final countryController = TextEditingController();
  final bioController = TextEditingController();
  final scrollController = ScrollController();

  // REACTIVE STATE

  final _currentStep = 0.obs;
  final _skillTab = 0.obs;

  final _profileImage = Rxn<File>();
  final _selectedRole = RxnString();
  final _selectedAgeRange = RxnString();

  final _curiousSkills = <String>{}.obs;
  final _canDoSkills = <String>{}.obs;
  final _learningSkills = <String>{}.obs;
  final _improveSkills = <String>{}.obs;

  final _fullName = ''.obs;
  final _username = ''.obs;
  final _country = ''.obs;
  final _searchQuery = ''.obs;

  final _isPickingImage = false.obs;
  final _isSubmitting = false.obs;
  final _isLoggingOut = false.obs;

  // GETTERS

  int get currentStep => _currentStep.value;
  int get skillTab => _skillTab.value;

  File? get profileImage => _profileImage.value;
  String? get selectedRole => _selectedRole.value;
  String? get selectedAgeRange => _selectedAgeRange.value;

  Set<String> get curiousSkills => _curiousSkills.value;
  Set<String> get canDoSkills => _canDoSkills.value;
  Set<String> get learningSkills => _learningSkills.value;
  Set<String> get improveSkills => _improveSkills.value;

  bool get isSubmitting => _isSubmitting.value;
  bool get isLoggingOut => _isLoggingOut.value;

  bool get isBusy =>
      _isPickingImage.value ||
          isSubmitting ||
          isLoggingOut;

  // AVAILABLE ROLES

  final roles = const [
    'Student',
    'Builder',
    'Creator',
    'Developer',
    'Designer',
    'Entrepreneur',
    'Researcher',
    'Professional',
    'Freelancer',
    'Educator',
    'Artist',
    'Explorer',
    'Other',
  ];

  // AGE RANGES

  final ageRanges = const [
    'Under 18',
    '18-24',
    '25-34',
    '35-44',
    '45+',
  ];

  // SKILL CATEGORIES

  final skillCategories = const <String, List<String>>{
    'TECHNOLOGY': [
      'Python',
      'JavaScript',
      'AI/ML',
      'Flutter',
      'React',
      'Cloud Computing',
      'Cybersecurity',
      'Data Science',
    ],
    'DESIGN & CREATIVE': [
      'UI/UX',
      'Graphic Design',
      'Figma',
      '3D Modeling',
      'Video Editing',
      'Motion Graphics',
      'Illustration',
    ],
    'MEDIA & CONTENT': [
      'Photography',
      'Copywriting',
      'Podcasting',
      'Scriptwriting',
      'Content Strategy',
      'Journalism',
    ],
    'BUSINESS & ENTREPRENEURSHIP': [
      'Startup Strategy',
      'Marketing',
      'Sales',
      'Product Management',
      'Leadership',
      'Networking',
    ],
    'FINANCE & ECONOMICS': [
      'Investing',
      'Crypto & Web3',
      'Personal Finance',
      'Trading',
      'Economics',
      'Accounting',
    ],
    'SCIENCE & RESEARCH': [
      'Physics',
      'Biology',
      'Neuroscience',
      'Psychology',
      'Astronomy',
      'Chemistry',
    ],
    'THINKING & INTELLECTUAL': [
      'Philosophy',
      'Logic',
      'Critical Thinking',
      'Speed Reading',
      'Memory Techniques',
    ],
    'COMMUNICATION': [
      'Public Speaking',
      'Negotiation',
      'Storytelling',
      'Active Listening',
      'Languages',
    ],
  };

  // LIFECYCLE

  @override
  void onInit() {
    super.onInit();

    fullNameController.addListener(_updateProfilePreview);
    usernameController.addListener(_updateProfilePreview);
    countryController.addListener(_updateProfilePreview);
  }

  @override
  void onClose() {
    fullNameController.removeListener(_updateProfilePreview);
    usernameController.removeListener(_updateProfilePreview);
    countryController.removeListener(_updateProfilePreview);

    fullNameController.dispose();
    usernameController.dispose();
    countryController.dispose();
    bioController.dispose();
    scrollController.dispose();

    _authApi.dispose();

    super.onClose();
  }

  // LIVE PROFILE PREVIEW

  void _updateProfilePreview() {
    _fullName.value = fullNameController.text.trim();
    _username.value = usernameController.text.trim();
    _country.value = countryController.text.trim();
  }

  String get previewName =>
      _fullName.value.isEmpty
          ? 'Your Name'
          : _fullName.value;

  String get previewUsername =>
      _username.value.isEmpty
          ? '@username'
          : '@${_username.value}';

  String get previewRole => selectedRole ?? 'STUDENT';

  String get previewCountry =>
      _country.value.isEmpty
          ? 'India'
          : _country.value;

  // ROLE SELECTION

  void selectRole(String role) {
    if (!isBusy) {
      _selectedRole.value = role;
    }
  }

  // AGE SELECTION

  void selectAgeRange(String age) {
    if (!isBusy) {
      _selectedAgeRange.value = age;
    }
  }

  // SKILL SEARCH

  void searchSkills(String query) {
    _searchQuery.value = query.trim().toLowerCase();
  }

  bool get hasSearchQuery =>
      _searchQuery.value.isNotEmpty;

  Map<String, List<String>> get filteredSkillCategories {
    final query = _searchQuery.value;

    if (query.isEmpty) {
      return skillCategories;
    }

    final result = <String, List<String>>{};

    for (final entry in skillCategories.entries) {
      final matches = entry.key.toLowerCase().contains(query)
          ? entry.value
          : entry.value
          .where(
            (skill) => skill.toLowerCase().contains(query),
      )
          .toList();

      if (matches.isNotEmpty) {
        result[entry.key] = matches;
      }
    }

    return result;
  }

  // CURIOSITY SELECTION

  void toggleCuriousSkill(String skill, bool selected) {
    if (isBusy) return;

    if (selected) {
      _curiousSkills.add(skill);
    } else {
      _curiousSkills.remove(skill);
    }
  }

  // SKILL TAB SELECTION

  void selectSkillTab(int index) {
    if (!isBusy && index >= 0 && index <= 2) {
      _skillTab.value = index;
    }
  }

  RxSet<String> get _activeSkillSet {
    switch (skillTab) {
      case 1:
        return _learningSkills;

      case 2:
        return _improveSkills;

      default:
        return _canDoSkills;
    }
  }

  Set<String> get activeSkills => _activeSkillSet.value;

  void toggleSkill(String skill, bool selected) {
    if (isBusy) return;

    final target = _activeSkillSet;

    if (selected) {
      target.add(skill);
    } else {
      target.remove(skill);
    }
  }

  // PROFILE IMAGE

  Future<void> pickImage() async {
    if (isClosed || isBusy) return;

    _isPickingImage.value = true;

    try {
      final image = await _imagePicker.pickImage(
        source: ImageSource.gallery,
      );

      if (isClosed || image == null) return;

      _profileImage.value = File(image.path);
    } on PlatformException catch (error) {
      if (error.code == 'photo_access_denied' ||
          error.code == 'photo_access_restricted') {
        _showError(
          'Photo access is unavailable. '
              'Check your device permissions and try again.',
        );
      } else {
        _showError(
          'Could not open your photo gallery. Please try again.',
        );
      }
    } catch (error) {
      debugPrint(
        'Photo selection failed: ${error.runtimeType}',
      );

      _showError(
        'Could not select the photo. Please try again.',
      );
    } finally {
      if (!isClosed) {
        _isPickingImage.value = false;
      }
    }
  }

  // IDENTITY VALIDATION

  String? _validateIdentity() {
    if (fullNameController.text.trim().isEmpty) {
      return 'Enter your full name.';
    }

    if (usernameController.text.trim().isEmpty) {
      return 'Enter a username.';
    }

    if (selectedRole == null) {
      return 'Select a role that best describes you.';
    }

    return null;
  }

  // CHANGE ONBOARDING STEP

  void _goToStep(int step) {
    FocusManager.instance.primaryFocus?.unfocus();

    _currentStep.value = step;

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!isClosed && scrollController.hasClients) {
        scrollController.jumpTo(0);
      }
    });
  }

  // CONTINUE BUTTON

  Future<void> onContinue() async {
    if (isClosed || isBusy) return;

    if (currentStep == 0) {
      final error = _validateIdentity();

      if (error != null) {
        _showError(error);
        return;
      }

      _goToStep(1);
      return;
    }

    if (currentStep == 1) {
      if (curiousSkills.length < 3) {
        _showError(
          'Select at least 3 skills you are curious about.',
        );

        return;
      }

      _goToStep(2);
      return;
    }

    await _completeOnboarding();
  }

  // COMPLETE ONBOARDING

  Future<void> _completeOnboarding() async {
    FocusManager.instance.primaryFocus?.unfocus();

    // TODO: Integrate an API to save profile details,
    // selected skills and profile image.

    await _runRequest(
      loading: _isSubmitting,
      operation: () async {
        await _authApi.setCompletedOnboarding();
      },
      failureMessage:
      'Could not complete your setup. Please try again.',
      onSuccess: () {
        Get.offAllNamed(AppRoutes.navigation);
      },
    );
  }

  // LOGOUT

  Future<void> logout() async {
    await _runRequest(
      loading: _isLoggingOut,
      operation: () async {
        await _authApi.logout();
      },
      failureMessage:
      'Could not log out. Please try again.',
      onSuccess: () {
        Get.offAllNamed(
          '/auth',
          arguments: {'isLogin': true},
        );
      },
    );
  }

  // COMMON REQUEST AND ERROR HANDLER

  Future<void> _runRequest({
    required RxBool loading,
    required Future<void> Function() operation,
    required String failureMessage,
    required VoidCallback onSuccess,
  }) async {
    if (isClosed || isBusy) return;

    loading.value = true;

    var succeeded = false;

    try {
      await operation();
      succeeded = true;
    } on SocketException {
      _showError(
        'Could not connect. '
            'Check your internet connection and try again.',
      );
    } on TimeoutException {
      _showError(
        'The request took too long. Please try again.',
      );
    } catch (error) {
      debugPrint(
        'Onboarding request failed: ${error.runtimeType}',
      );

      _showError(failureMessage);
    } finally {
      if (!isClosed) {
        loading.value = false;
      }
    }

    if (succeeded && !isClosed) {
      onSuccess();
    }
  }

  // ERROR MESSAGE

  void _showError(String message) {
    if (isClosed) return;

    if (Get.isSnackbarOpen) {
      Get.closeCurrentSnackbar();
    }

    Get.rawSnackbar(
      message: message,
      snackPosition: SnackPosition.BOTTOM,
      snackStyle: SnackStyle.FLOATING,
      backgroundColor: const Color(0xFFB91C1C),
      margin: const EdgeInsets.all(12),
      borderRadius: 12,
      duration: const Duration(seconds: 4),
    );
  }
}