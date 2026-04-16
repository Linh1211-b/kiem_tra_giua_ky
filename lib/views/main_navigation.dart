import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../main.dart';
import '../providers/auth_provider.dart';
import 'home_screen.dart';
import 'favorite_screen.dart';
import 'about_screen.dart';

class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  Widget _currentBody = const HomeScreen();
  String _currentTitle = "DANH SÁCH TIN TỨC";

  void _onChangePage(Widget screen, String title) {
    setState(() {
      _currentBody = screen;
      _currentTitle = title;
    });
  }

  @override
  Widget build(BuildContext context) {
    final authProvider = context.watch<AuthProvider>();
    
    return Scaffold(
      appBar: AppBar(
        title: Text(_currentTitle, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
        centerTitle: true,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0.5,
      ),
      body: Row(
        children: [
          Container(
            width: 260,
            color: Colors.white,
            child: Column(
              children: [
                UserAccountsDrawerHeader(
                  decoration: const BoxDecoration(color: Color(0xFF4A90E2)),
                  currentAccountPicture: const CircleAvatar(
                    backgroundImage: NetworkImage('https://bit.ly/earth-cute-png'),
                  ),
                  accountName: Text(authProvider.username ?? 'Nguyễn Thùy Linh', style: const TextStyle(fontWeight: FontWeight.bold)),
                  accountEmail: const Text('20223398 - K13.07'),
                ),
                ListTile(
                  leading: const Icon(Icons.article_outlined, color: Colors.blue),
                  title: const Text('Tin tức'),
                  onTap: () => _onChangePage(const HomeScreen(), "DANH SÁCH TIN TỨC"),
                ),
                ListTile(
                  leading: const Icon(Icons.favorite_border, color: Colors.red),
                  title: const Text('Yêu thích'),
                  onTap: () => _onChangePage(const FavoriteScreen(), "TIN TỨC YÊU THÍCH"),
                ),
                ListTile(
                  leading: const Icon(Icons.person_outline, color: Colors.orange),
                  title: const Text('Hồ sơ sinh viên'),
                  onTap: () => _onChangePage(const AboutScreen(), "HỒ SƠ SINH VIÊN"),
                ),
                const Spacer(),
                const Divider(),
                ListTile(
                  leading: const Icon(Icons.logout),
                  title: const Text('Đăng xuất'),
                  onTap: () {
                    context.read<AuthProvider>().logout();
                    Navigator.of(context).pushAndRemoveUntil(
                      MaterialPageRoute(builder: (context) => const WelcomeScreen()),
                          (route) => false,
                    );
                  },
                ),
              ],
            ),
          ),
          const VerticalDivider(width: 1),
          Expanded(child: _currentBody),
        ],
      ),
    );
  }
}
