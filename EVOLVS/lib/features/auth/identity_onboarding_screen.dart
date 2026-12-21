import 'dart:io';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';
import '../../core/app_shared.dart';
import '../navigation/main_navigation_shell.dart';
import 'auth_api_service.dart';

class IdentityOnboardingScreen extends StatefulWidget {
  final String userEmail;

  const IdentityOnboardingScreen({super.key, required this.userEmail});

  @override
  State<IdentityOnboardingScreen> createState() => _IdentityOnboardingScreenState();
}

class _IdentityOnboardingScreenState extends State<IdentityOnboardingScreen> {
  int _currentStep = 0; // 0: Identity, 1: Curiosity, 2: Skills

  // Step 1 Controllers & State
  final _fullNameController = TextEditingController();
  final _usernameController = TextEditingController();
  final _countryController = TextEditingController();
  final _bioController = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  File? _profileImage;
  String? _selectedRole;
  String? _selectedAgeRange;

  final List<String> _roles = [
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

  final List<String> _ageRanges = [
    'Under 18',
    '18-24',
    '25-34',
    '35-44',
    '45+',
  ];

  // Step 2 & 3 State (Curiosity & Skills)
  final Set<String> _curiousSkills = {};
  final Set<String> _canDoSkills = {};
  final Set<String> _learningSkills = {};
  final Set<String> _improveSkills = {};
  int _skillTab = 0; // 0: Can Do, 1: Learning, 2: Improve

  final Map<String, List<String>> _skillCategories = {
    'TECHNOLOGY': ['Python', 'JavaScript', 'AI/ML', 'Flutter', 'React', 'Cloud Computing', 'Cybersecurity', 'Data Science'],
    'DESIGN & CREATIVE': ['UI/UX', 'Graphic Design', 'Figma', '3D Modeling', 'Video Editing', 'Motion Graphics', 'Illustration'],
    'MEDIA & CONTENT': ['Photography', 'Copywriting', 'Podcasting', 'Scriptwriting', 'Content Strategy', 'Journalism'],
    'BUSINESS & ENTREPRENEURSHIP': ['Startup Strategy', 'Marketing', 'Sales', 'Product Management', 'Leadership', 'Networking'],
    'FINANCE & ECONOMICS': ['Investing', 'Crypto & Web3', 'Personal Finance', 'Trading', 'Economics', 'Accounting'],
    'SCIENCE & RESEARCH': ['Physics', 'Biology', 'Neuroscience', 'Psychology', 'Astronomy', 'Chemistry'],
    'THINKING & INTELLECTUAL': ['Philosophy', 'Logic', 'Critical Thinking', 'Speed Reading', 'Memory Techniques'],
    'COMMUNICATION': ['Public Speaking', 'Negotiation', 'Storytelling', 'Active Listening', 'Languages'],
  };

  @override
  void dispose() {
    _fullNameController.dispose();
    _usernameController.dispose();
    _countryController.dispose();
    _bioController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  bool _isStep1Valid() {
    return _fullNameController.text.trim().isNotEmpty &&
        _usernameController.text.trim().isNotEmpty &&
        _selectedRole != null;
  }

  bool _isStep2Valid() {
    return _curiousSkills.length >= 3;
  }

  Future<void> _pickImage() async {
    try {
      final picker = ImagePicker();
      final pickedFile = await picker.pickImage(source: ImageSource.gallery);
      if (pickedFile != null) {
        setState(() {
          _profileImage = File(pickedFile.path);
        });
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Could not pick image: $e')),
        );
      }
    }
  }

  Future<void> _onContinue() async {
    if (_currentStep == 0) {
      if (!_isStep1Valid()) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Please fill in your name, username, and select a role.')),
        );
        return;
      }
      setState(() => _currentStep = 1);
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (_scrollController.hasClients) {
          _scrollController.jumpTo(0.0);
        }
      });
    } else if (_currentStep == 1) {
      if (!_isStep2Valid()) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Please choose at least 3 curious skills to continue.')),
        );
        return;
      }
      setState(() => _currentStep = 2);
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (_scrollController.hasClients) {
          _scrollController.jumpTo(0.0);
        }
      });
    } else {
      // Complete Onboarding -> Navigate to Main App
      await AuthApiService().setCompletedOnboarding();
      if (!mounted) return;
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (_) => const MainNavigationShell()),
        (route) => false,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    const purpleColor = Color(0xFF8F18F0);

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(32),
            child: Container(
              color: purpleColor,
              child: Column(
                children: [
                  _buildTopBar(),
                  Expanded(
                    child: SingleChildScrollView(
                      controller: _scrollController,
                      padding: const EdgeInsets.fromLTRB(20, 10, 20, 20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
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
    );
  }

  Widget _buildTopBar() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      color: Colors.white,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const EvolvsLogo(),
          ElevatedButton(
            onPressed: () async {
              try {
                await AuthApiService().logout();
              } catch (_) {}
              if (mounted) {
                Navigator.pop(context);
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF8F18F0),
              foregroundColor: Colors.white,
              elevation: 0,
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
            ),
            child: Text(
              'Log out',
              style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w700),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeaderTitle() {
    String stepLabel = '01 / 03 • IDENTITY';
    if (_currentStep == 1) stepLabel = '02 / 03 • CURIOSITY';
    if (_currentStep == 2) stepLabel = '03 / 03 • SKILLS';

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
          'Tell us who you are, what you\'re curious about, and what you\'re focusing on.',
          style: GoogleFonts.inter(
            color: Colors.white70,
            fontSize: 13,
            height: 1.3,
          ),
        ),
        const SizedBox(height: 16),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              stepLabel,
              style: GoogleFonts.inter(
                color: Colors.white,
                fontSize: 12,
                fontWeight: FontWeight.w800,
                letterSpacing: 1.1,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        ClipRRect(
          borderRadius: BorderRadius.circular(4),
          child: LinearProgressIndicator(
            value: (_currentStep + 1) / 3,
            backgroundColor: Colors.white24,
            valueColor: const AlwaysStoppedAnimation<Color>(Colors.white),
            minHeight: 6,
          ),
        ),
      ],
    );
  }

  Widget _buildCardContainer() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.black, width: 1.5),
      ),
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (_currentStep == 0) _buildStep1Identity(),
          if (_currentStep == 1) _buildStep2Curiosity(),
          if (_currentStep == 2) _buildStep3Skills(),
          const SizedBox(height: 24),
          _buildLiveProfileCard(),
          const SizedBox(height: 20),
          SizedBox(
            width: double.infinity,
            height: 50,
            child: ElevatedButton(
              onPressed: _onContinue,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.black,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(25),
                ),
              ),
              child: Text(
                _currentStep == 2 ? 'Complete Setup →' : 'Continue →',
                style: GoogleFonts.inter(fontSize: 15, fontWeight: FontWeight.w800),
              ),
            ),
          ),
          const SizedBox(height: 8),
          Center(
            child: Text(
              _currentStep == 0
                  ? 'Your name is needed to continue.'
                  : _currentStep == 1
                  ? 'Choose at least 3 skills to continue.'
                  : 'You are all set to evolve!',
              style: GoogleFonts.inter(fontSize: 11, color: Colors.grey.shade600),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStep1Identity() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          decoration: BoxDecoration(
            color: const Color(0xFFF3E8FF),
            borderRadius: BorderRadius.circular(6),
          ),
          child: Text(
            'STEP 01 — IDENTITY',
            style: GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.w800, color: const Color(0xFF8F18F0)),
          ),
        ),
        const SizedBox(height: 12),
        Text(
          'WHO ARE YOU?',
          style: GoogleFonts.inter(fontSize: 22, fontWeight: FontWeight.w900, color: Colors.black),
        ),
        const SizedBox(height: 4),
        Text(
          'Start with the basics. You can change these anytime.',
          style: GoogleFonts.inter(fontSize: 13, color: Colors.grey.shade600),
        ),
        const SizedBox(height: 20),
        // Add Photo placeholder with picker
        Center(
          child: GestureDetector(
            onTap: _pickImage,
            child: Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: Colors.grey.shade400, width: 1.5),
                image: _profileImage != null
                    ? DecorationImage(
                        image: FileImage(_profileImage!),
                        fit: BoxFit.cover,
                      )
                    : null,
              ),
              child: _profileImage == null
                  ? Center(
                      child: Text(
                        '+ Add photo',
                        textAlign: TextAlign.center,
                        style: GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.w700, color: Colors.grey.shade600),
                      ),
                    )
                  : null,
            ),
          ),
        ),
        const SizedBox(height: 20),
        _buildTextFieldLabel('FULL NAME'),
        const SizedBox(height: 6),
        _buildInputField(controller: _fullNameController, hint: 'e.g. Priya Sharma'),
        const SizedBox(height: 16),
        _buildTextFieldLabel('USERNAME'),
        const SizedBox(height: 6),
        _buildInputField(controller: _usernameController, hint: 'e.g. priya_sharma21'),
        const SizedBox(height: 6),
        Text(
          'Your username is how people will find you. Example: priya_sharma21',
          style: GoogleFonts.inter(fontSize: 11, color: Colors.grey.shade500),
        ),
        const SizedBox(height: 16),
        _buildTextFieldLabel('WHAT DESCRIBES YOU RIGHT NOW?'),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: _roles.map((role) {
            final isSelected = _selectedRole == role;
            return ChoiceChip(
              label: Text(role),
              selected: isSelected,
              selectedColor: Colors.black,
              backgroundColor: Colors.grey.shade100,
              labelStyle: GoogleFonts.inter(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: isSelected ? Colors.white : Colors.black,
              ),
              onSelected: (_) => setState(() => _selectedRole = role),
            );
          }).toList(),
        ),
        const SizedBox(height: 16),
        _buildTextFieldLabel('COUNTRY'),
        const SizedBox(height: 6),
        _buildInputField(controller: _countryController, hint: 'Select your country'),
        const SizedBox(height: 16),
        _buildTextFieldLabel('AGE RANGE'),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: _ageRanges.map((age) {
            final isSelected = _selectedAgeRange == age;
            return ChoiceChip(
              label: Text(age),
              selected: isSelected,
              selectedColor: Colors.black,
              backgroundColor: Colors.grey.shade100,
              labelStyle: GoogleFonts.inter(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: isSelected ? Colors.white : Colors.black,
              ),
              onSelected: (_) => setState(() => _selectedAgeRange = age),
            );
          }).toList(),
        ),
        const SizedBox(height: 16),
        _buildTextFieldLabel('BIO (OPTIONAL)'),
        const SizedBox(height: 6),
        TextField(
          controller: _bioController,
          maxLines: 3,
          maxLength: 160,
          decoration: InputDecoration(
            hintText: 'e.g. Design student who loves UI, photography and learning AI.',
            hintStyle: GoogleFonts.inter(fontSize: 13, color: Colors.grey.shade400),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
            contentPadding: const EdgeInsets.all(12),
          ),
        ),
      ],
    );
  }

  Widget _buildStep2Curiosity() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          decoration: BoxDecoration(
            color: const Color(0xFFF3E8FF),
            borderRadius: BorderRadius.circular(6),
          ),
          child: Text(
            'STEP 02 — CURIOSITY',
            style: GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.w800, color: const Color(0xFF8F18F0)),
          ),
        ),
        const SizedBox(height: 12),
        Text(
          'WHAT ARE YOU CURIOUS ABOUT?',
          style: GoogleFonts.inter(fontSize: 22, fontWeight: FontWeight.w900, color: Colors.black),
        ),
        const SizedBox(height: 4),
        Text(
          'Choose the areas you want to explore, learn about, or understand better.',
          style: GoogleFonts.inter(fontSize: 13, color: Colors.grey.shade600),
        ),
        const SizedBox(height: 16),
        TextField(
          decoration: InputDecoration(
            hintText: 'Search for a skill...',
            prefixIcon: const Icon(Icons.search, color: Colors.grey),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
            contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
          ),
        ),
        const SizedBox(height: 16),
        ..._skillCategories.entries.map((entry) {
          const purpleColor = Color(0xFF8F18F0);
          return ExpansionTile(
            title: Text(
              entry.key,
              style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w800, color: Colors.black),
            ),
            children: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: entry.value.map((skill) {
                    final isSelected = _curiousSkills.contains(skill);
                    return FilterChip(
                      label: Text(skill),
                      selected: isSelected,
                      selectedColor: purpleColor,
                      backgroundColor: Colors.grey.shade100,
                      labelStyle: GoogleFonts.inter(
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        color: isSelected ? Colors.white : Colors.black,
                      ),
                      onSelected: (selected) {
                        setState(() {
                          if (selected) {
                            _curiousSkills.add(skill);
                          } else {
                            _curiousSkills.remove(skill);
                          }
                        });
                      },
                    );
                  }).toList(),
                ),
              ),
            ],
          );
        }),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.grey.shade50,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.grey.shade200),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('YOUR SELECTION', style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w800)),
                  Text('Selected: ${_curiousSkills.length} / 10', style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w700, color: const Color(0xFF8F18F0))),
                ],
              ),
              const SizedBox(height: 6),
              Text(
                _curiousSkills.isEmpty
                    ? 'Nothing picked yet — choose at least 3 skills to continue.'
                    : _curiousSkills.join(', '),
                style: GoogleFonts.inter(fontSize: 12, color: Colors.grey.shade700),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildStep3Skills() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          decoration: BoxDecoration(
            color: const Color(0xFFF3E8FF),
            borderRadius: BorderRadius.circular(6),
          ),
          child: Text(
            'STEP 03 — SKILLS',
            style: GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.w800, color: const Color(0xFF8F18F0)),
          ),
        ),
        const SizedBox(height: 12),
        Text(
          'WHAT CAN YOU DO?',
          style: GoogleFonts.inter(fontSize: 22, fontWeight: FontWeight.w900, color: Colors.black),
        ),
        const SizedBox(height: 4),
        Text(
          'Choose a list below, then tap skills to add them. You can switch lists anytime.',
          style: GoogleFonts.inter(fontSize: 13, color: Colors.grey.shade600),
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            _buildTabButton('CAN DO', 0, _canDoSkills.length),
            const SizedBox(width: 8),
            _buildTabButton('LEARNING', 1, _learningSkills.length),
            const SizedBox(width: 8),
            _buildTabButton('IMPROVE', 2, _improveSkills.length),
          ],
        ),
        const SizedBox(height: 16),
        ..._skillCategories.entries.map((entry) {
          const purpleColor = Color(0xFF8F18F0);
          return ExpansionTile(
            title: Text(
              entry.key,
              style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w800, color: Colors.black),
            ),
            children: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: entry.value.map((skill) {
                    final targetSet = _skillTab == 0 ? _canDoSkills : (_skillTab == 1 ? _learningSkills : _improveSkills);
                    final isSelected = targetSet.contains(skill);
                    return FilterChip(
                      label: Text(skill),
                      selected: isSelected,
                      selectedColor: purpleColor,
                      backgroundColor: Colors.grey.shade100,
                      labelStyle: GoogleFonts.inter(
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        color: isSelected ? Colors.white : Colors.black,
                      ),
                      onSelected: (selected) {
                        setState(() {
                          if (selected) {
                            targetSet.add(skill);
                          } else {
                            targetSet.remove(skill);
                          }
                        });
                      },
                    );
                  }).toList(),
                ),
              ),
            ],
          );
        }),
      ],
    );
  }

  Widget _buildTabButton(String title, int index, int count) {
    final isActive = _skillTab == index;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => _skillTab = index),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            color: isActive ? Colors.black : Colors.grey.shade100,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            children: [
              Text(
                title,
                style: GoogleFonts.inter(
                  fontSize: 11,
                  fontWeight: FontWeight.w800,
                  color: isActive ? Colors.white : Colors.black,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                '$count',
                style: GoogleFonts.inter(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: isActive ? const Color(0xFF8F18F0) : Colors.grey.shade600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextFieldLabel(String label) {
    return Text(
      label,
      style: GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.w800, color: Colors.black, letterSpacing: 0.8),
    );
  }

  Widget _buildInputField({required TextEditingController controller, required String hint}) {
    return TextField(
      controller: controller,
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: GoogleFonts.inter(fontSize: 13, color: Colors.grey.shade400),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      ),
    );
  }

  Widget _buildLiveProfileCard() {
    final name = _fullNameController.text.trim().isEmpty ? 'Your Name' : _fullNameController.text.trim();
    final username = _usernameController.text.trim().isEmpty ? '@username' : '@${_usernameController.text.trim()}';
    final role = _selectedRole ?? 'STUDENT';
    final country = _countryController.text.trim().isEmpty ? 'India' : _countryController.text.trim();

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.black, width: 1.2),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'EVOLVS PROFILE',
                style: GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.w800, letterSpacing: 1.1),
              ),
              Row(
                children: [
                  Container(
                    width: 7,
                    height: 7,
                    decoration: const BoxDecoration(shape: BoxShape.circle, color: Color(0xFF8F18F0)),
                  ),
                  const SizedBox(width: 4),
                  Text(
                    'LIVE',
                    style: GoogleFonts.inter(fontSize: 10, fontWeight: FontWeight.w800, color: const Color(0xFF8F18F0)),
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
                  border: Border.all(color: Colors.black, width: 1),
                  image: _profileImage != null
                      ? DecorationImage(
                          image: FileImage(_profileImage!),
                          fit: BoxFit.cover,
                        )
                      : null,
                ),
                child: _profileImage == null
                    ? const Icon(Icons.person, color: Colors.grey)
                    : null,
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      username,
                      style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w900, color: Colors.black),
                    ),
                    Text(
                      name.toUpperCase(),
                      style: GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.w700, color: Colors.grey.shade600),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          _buildProfileMetaRow('ROLE', role.toUpperCase()),
          _buildProfileMetaRow('COUNTRY', country),
          if (_curiousSkills.isNotEmpty)
            _buildProfileMetaRow('CURIOUS ABOUT', _curiousSkills.take(3).join(' • ') + (_curiousSkills.length > 3 ? ' +${_curiousSkills.length - 3}' : '')),
          if (_canDoSkills.isNotEmpty)
            _buildProfileMetaRow('I CAN DO', _canDoSkills.take(3).join(' • ')),
        ],
      ),
    );
  }

  Widget _buildProfileMetaRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(top: 6),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: GoogleFonts.inter(fontSize: 9, fontWeight: FontWeight.w800, color: const Color(0xFF8F18F0), letterSpacing: 0.8),
          ),
          Text(
            value,
            style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w700, color: Colors.black87),
          ),
        ],
      ),
    );
  }
}
