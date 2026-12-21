import 'dart:async';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../core/app_shared.dart';
import '../about/about_us_screen.dart';
import '../auth/auth_screen.dart';

class LandingScreen extends StatefulWidget {
  const LandingScreen({super.key});

  @override
  State<LandingScreen> createState() => _LandingScreenState();
}

class _LandingScreenState extends State<LandingScreen> {
  static const Color _purple = Color(0xFF8F18F0);
  static const Color _deepPurple = Color(0xFF5B0A9B);
  static const Color _navy = Color(0xFF17152B);

  late final ScrollController _rowOneController;
  late final ScrollController _rowTwoController;
  late final ScrollController _rowThreeController;

  Timer? _animationTimer;

  static const List<_Skill> _rowOneSkills = [
    _Skill(Icons.psychology_outlined, 'Psychology'),
    _Skill(Icons.fitness_center_rounded, 'Fitness'),
    _Skill(Icons.menu_book_rounded, 'Philosophy'),
    _Skill(Icons.palette_outlined, 'Art & Design'),
    _Skill(Icons.camera_alt_outlined, 'Photography'),
    _Skill(Icons.code_rounded, 'Technology'),
    _Skill(Icons.music_note_rounded, 'Music'),
    _Skill(Icons.science_outlined, 'Science'),
  ];

  static const List<_Skill> _rowTwoSkills = [
    _Skill(Icons.business_center_outlined, 'Business'),
    _Skill(Icons.edit_note_rounded, 'Writing'),
    _Skill(Icons.language_rounded, 'Languages'),
    _Skill(Icons.self_improvement_rounded, 'Wellness'),
    _Skill(Icons.design_services_outlined, 'Design'),
    _Skill(Icons.sports_esports_outlined, 'Gaming'),
    _Skill(Icons.restaurant_menu_rounded, 'Cooking'),
    _Skill(Icons.sports_soccer_rounded, 'Sports'),
  ];

  static const List<_Skill> _rowThreeSkills = [
    _Skill(Icons.brush_outlined, 'Drawing'),
    _Skill(Icons.mic_none_rounded, 'Communication'),
    _Skill(Icons.account_balance_outlined, 'Finance'),
    _Skill(Icons.spa_outlined, 'Mindfulness'),
    _Skill(Icons.movie_creation_outlined, 'Film'),
    _Skill(Icons.chair_alt_outlined, 'Crafts'),
    _Skill(Icons.travel_explore_rounded, 'Travel'),
    _Skill(Icons.favorite_border_rounded, 'Health'),
  ];

  Color _skillColor(String skillName) {
    const colors = [
      Color(0xFF8F18F0), // purple
      Color(0xFF2575FC), // blue
      Color(0xFFE04F9A), // pink
      Color(0xFF13A89E), // teal
      Color(0xFFFF8A34), // orange
      Color(0xFF6D5CE8), // indigo
      Color(0xFF47A447), // green
    ];

    final index = skillName.hashCode.abs() % colors.length;
    return colors[index];
  }

  @override
  void initState() {
    super.initState();

    _rowOneController = ScrollController();
    _rowTwoController = ScrollController();
    _rowThreeController = ScrollController();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _startSkillRows();
    });
  }

  void _startSkillRows() {
    if (!mounted) return;

    _animationTimer = Timer.periodic(
      const Duration(milliseconds: 30),
          (_) {
        _moveRow(_rowOneController, 0.65);
        _moveRow(_rowTwoController, 0.8);
        _moveRow(_rowThreeController, 0.55);
      },
    );
  }

  void _moveRow(ScrollController controller, double distance) {
    if (!controller.hasClients) return;

    final position = controller.position;
    final nextPosition = position.pixels + distance;

    if (nextPosition >= position.maxScrollExtent) {
      controller.jumpTo(position.minScrollExtent);
    } else {
      controller.jumpTo(nextPosition);
    }
  }

  @override
  void dispose() {
    _animationTimer?.cancel();
    _rowOneController.dispose();
    _rowTwoController.dispose();
    _rowThreeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(32),
            child: Container(
              color: _purple,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 10, 20, 12),
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    final compact = constraints.maxHeight < 700;

                    return Column(
                      children: [
                        _buildHeader(compact),
                        SizedBox(height: compact ? 8 : 12),
                        _buildIndiaLine(compact),
                        SizedBox(height: compact ? 6 : 10),
                        _buildTagline(compact),
                        Expanded(
                          child: Center(
                            child: _buildSkillRows(compact),
                          ),
                        ),
                        _buildFeedDescription(compact),
                        SizedBox(height: compact ? 8 : 12),
                        _buildButtons(context, compact),
                      ],
                    );
                  },
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(bool compact) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(vertical: compact ? 5 : 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
      ),
      child: Center(
        child: Image.asset(
          'assets/icon/icon.png',
          height: compact ? 54 : 68,
          fit: BoxFit.contain,
        ),
      ),
    );
  }

  Widget _buildIndiaLine(bool compact) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text('🇮🇳', style: TextStyle(fontSize: compact ? 17 : 19)),
        const SizedBox(width: 7),
        Text(
          "India's Own Platform",
          style: GoogleFonts.inter(
            color: Colors.white,
            fontWeight: FontWeight.w700,
            fontSize: compact ? 14 : 16,
          ),
        ),
      ],
    );
  }

  Widget _buildTagline(bool compact) {
    return Text(
      'LESS SCROLLING.\nMORE EVOLVING.',
      textAlign: TextAlign.center,
      style: GoogleFonts.bebasNeue(
        color: Colors.white,
        fontSize: compact ? 46 : 52,
        height: 0.95,
        letterSpacing: 0.8,
        fontWeight: FontWeight.w700,
        shadows: [
          const Shadow(offset: Offset(0, 0.5), blurRadius: 0.5, color: Colors.white),
          const Shadow(offset: Offset(0.5, 0), blurRadius: 0.5, color: Colors.white),
        ],
      ),
    );
  }

  Widget _buildSkillRows(bool compact) {
    return SizedBox(
      height: compact ? 170 : 210,
      child: ClipRect(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _buildMovingRow(
              controller: _rowOneController,
              skills: _rowOneSkills,
              compact: compact,
            ),
            SizedBox(height: compact ? 9 : 12),
            _buildMovingRow(
              controller: _rowTwoController,
              skills: _rowTwoSkills,
              compact: compact,
            ),
            SizedBox(height: compact ? 9 : 12),
            _buildMovingRow(
              controller: _rowThreeController,
              skills: _rowThreeSkills,
              compact: compact,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMovingRow({
    required ScrollController controller,
    required List<_Skill> skills,
    required bool compact,
  }) {
    final repeatedSkills = [...skills, ...skills, ...skills];

    return SizedBox(
      height: compact ? 43 : 51,
      child: ListView.separated(
        controller: controller,
        scrollDirection: Axis.horizontal,
        physics: const NeverScrollableScrollPhysics(),
        padding: EdgeInsets.zero,
        itemCount: repeatedSkills.length,
        separatorBuilder: (context, index) {
          return SizedBox(width: compact ? 8 : 11);
        },
        itemBuilder: (context, index) {
          return _skillTile(repeatedSkills[index], compact);
        },
      ),
    );
  }

  Widget _skillTile(_Skill skill, bool compact) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: compact ? 12 : 16,
        vertical: compact ? 8 : 10,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(
          color: _purple.withOpacity(0.16),
        ),
        boxShadow: [
          BoxShadow(
            color: _navy.withOpacity(0.07),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            skill.icon,
            color: _skillColor(skill.name),
            size: compact ? 17 : 20,
          ),
          const SizedBox(width: 7),
          Text(
            skill.name,
            style: GoogleFonts.inter(
              color: _navy,
              fontWeight: FontWeight.w700,
              fontSize: compact ? 11 : 13,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFeedDescription(bool compact) {
    return Column(
      children: [
        Text(
          'Your feed. Your interests.',
          textAlign: TextAlign.center,
          style: GoogleFonts.inter(
            color: Colors.white,
            fontWeight: FontWeight.w900,
            fontSize: compact ? 18 : 21,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          'A social experience shaped around what you want to learn, '
              'create and explore.',
          textAlign: TextAlign.center,
          style: GoogleFonts.inter(
            color: Colors.white70,
            fontSize: compact ? 11 : 13,
            height: 1.25,
          ),
        ),
      ],
    );
  }

  Widget _buildButtons(BuildContext context, bool compact) {
    final buttonHeight = compact ? 40.0 : 48.0;
    final gap = compact ? 6.0 : 9.0;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          width: double.infinity,
          height: buttonHeight,
          child: ElevatedButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const AboutUsScreen(),
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.white,
              foregroundColor: _purple,
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(25),
              ),
            ),
            child: Text(
              'See How Evolvs Works',
              style: GoogleFonts.inter(
                fontSize: compact ? 13 : 15,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
        ),
        SizedBox(height: gap),
        SizedBox(
          width: double.infinity,
          height: buttonHeight,
          child: OutlinedButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const AuthScreen(isLogin: false),
                ),
              );
            },
            style: OutlinedButton.styleFrom(
              foregroundColor: Colors.white,
              side: const BorderSide(
                color: Colors.white,
                width: 1.5,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(25),
              ),
            ),
            child: Text(
              'Sign up',
              style: GoogleFonts.inter(
                fontSize: compact ? 14 : 16,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
        ),
        SizedBox(height: gap),
        SizedBox(
          width: double.infinity,
          height: buttonHeight,
          child: ElevatedButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const AuthScreen(isLogin: true),
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.white,
              foregroundColor: _deepPurple,
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(25),
              ),
            ),
            child: Text(
              'Sign In',
              style: GoogleFonts.inter(
                fontSize: compact ? 14 : 16,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _Skill {
  const _Skill(this.icon, this.name);

  final IconData icon;
  final String name;
}