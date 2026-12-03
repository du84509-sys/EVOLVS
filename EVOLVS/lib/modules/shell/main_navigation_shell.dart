import 'package:flutter/material.dart';
import '../home/screens/home_screen.dart';
import '../profile/screens/profile_screen.dart';
import 'widgets/evolvs_drawer.dart';
import 'widgets/top_header.dart';
import 'widgets/shell_bottom_nav.dart';

class MainNavigationShell extends StatefulWidget {
  const MainNavigationShell({super.key});

  @override
  State<MainNavigationShell> createState() => _MainNavigationShellState();
}

class _MainNavigationShellState extends State<MainNavigationShell> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  int _currentScreenIndex = 0; // 0 = Home, 1 = Profile

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      drawer: EvolvsDrawer(
        currentIndex: _currentScreenIndex,
        onNavigate: (index) {
          setState(() => _currentScreenIndex = index);
          Navigator.pop(context);
        },
      ),
      body: SafeArea(
        child: Column(
          children: [
            TopHeader(onMenuTap: () => _scaffoldKey.currentState?.openDrawer()),
            Expanded(
              child: _currentScreenIndex == 0
                  ? const HomeScreen()
                  : const ProfileScreen(),
            ),
          ],
        ),
      ),
      bottomNavigationBar: ShellBottomNav(
        currentIndex: _currentScreenIndex,
        onSelect: (index) => setState(() => _currentScreenIndex = index),
      ),
    );
  }
}
