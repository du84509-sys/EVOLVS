import 'package:flutter/material.dart';
import '../../core/app_shared.dart';
import '../home/home_screen.dart';
import '../discover/discover_screen.dart';
import '../profile/profile_screen.dart';
import '../drawer/evolvs_drawer.dart';

class MainNavigationShell extends StatefulWidget {
const MainNavigationShell({super.key});

@override
State<MainNavigationShell> createState() => _MainNavigationShellState();
}

class _MainNavigationShellState extends State<MainNavigationShell> {
final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
int _currentScreenIndex = 0; // 0 = Home, 1 = Discover, 2 = Profile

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
_buildTopHeader(),
Expanded(
child: IndexedStack(
index: _currentScreenIndex,
children: const [
HomeScreen(),
DiscoverScreen(),
ProfileScreen(),
],
),
),
],
),
),
bottomNavigationBar: _buildBottomNavigationBar(),
);
}

Widget _buildTopHeader() {
return Container(
padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
decoration: const BoxDecoration(
color: AppColors.pureWhite,
border: Border(bottom: BorderSide(color: AppColors.cardBorder, width: 1)),
),
child: Row(
children: [
IconButton(
onPressed: () => _scaffoldKey.currentState?.openDrawer(),
icon: const Icon(Icons.menu_rounded, color: AppColors.textBlack, size: 28),
padding: EdgeInsets.zero,
constraints: const BoxConstraints(),
),
const SizedBox(width: 14),
const EvolvsLogo(),
const Spacer(),
IconButton(
onPressed: () {},
icon: const Icon(Icons.tune_rounded, color: AppColors.textBlack, size: 22),
padding: EdgeInsets.zero,
constraints: const BoxConstraints(),
),
],
),
);
}

Widget _buildBottomNavigationBar() {
return Container(
decoration: const BoxDecoration(
color: AppColors.pureWhite,
border: Border(top: BorderSide(color: AppColors.cardBorder, width: 1)),
),
child: SafeArea(
top: false,
child: Padding(
padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
child: Row(
mainAxisAlignment: MainAxisAlignment.spaceAround,
children: [
IconButton(
onPressed: () => setState(() => _currentScreenIndex = 0),
icon: Icon(
_currentScreenIndex == 0 ? Icons.home_rounded : Icons.home_outlined,
color: _currentScreenIndex == 0 ? AppColors.accentPurple : AppColors.textBlack,
size: 26,
),
),
IconButton(
onPressed: () => setState(() => _currentScreenIndex = 1),
icon: Icon(
Icons.search_rounded,
color: _currentScreenIndex == 1 ? AppColors.accentPurple : AppColors.textBlack,
size: 26,
),
),
IconButton(
onPressed: () {},
icon: const Icon(Icons.chat_bubble_outline_rounded, color: AppColors.textBlack, size: 24),
),
IconButton(
onPressed: () {},
icon: const Icon(Icons.notifications_none_rounded, color: AppColors.textBlack, size: 26),
),
IconButton(
onPressed: () => setState(() => _currentScreenIndex = 1),
icon: Icon(
Icons.grid_view_rounded,
color: _currentScreenIndex == 1 ? AppColors.accentPurple : AppColors.textBlack,
size: 24,
),
),
GestureDetector(
onTap: () => setState(() => _currentScreenIndex = 2),
child: Container(
padding: const EdgeInsets.all(2),
decoration: BoxDecoration(
shape: BoxShape.circle,
border: Border.all(
color: _currentScreenIndex == 2 ? AppColors.accentPurple : Colors.transparent,
width: 2.2,
),
),
child: buildSafeAvatar('https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=150', radius: 13),
),
),
],
),
),
),
);
}
}

/// ==============================================================
/// 10. HOME FEED SCREEN
/// ==============================================================
