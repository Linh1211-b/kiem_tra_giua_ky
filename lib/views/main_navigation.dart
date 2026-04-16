import 'package:flutter/material.dart';
import '../main.dart';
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
    return Scaffold(
      // AppBar duy nhất của ứng dụng nằm ở đây
      appBar: AppBar(
        title: Text(_currentTitle, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
        centerTitle: true,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0.5,
      ),
      body: Row(
        children: [
          // PHẦN 1: SIDEBAR MENU CỐ ĐỊNH BÊN TRÁI
          Container(
            width: 260,
            color: Colors.white,
            child: Column(
              children: [
                const UserAccountsDrawerHeader(
                  decoration: BoxDecoration(color: Color(0xFF4A90E2)),
                  currentAccountPicture: CircleAvatar(
                    backgroundImage: NetworkImage('https://bit.ly/earth-cute-png'),
                  ),
                  accountName: Text('Nguyễn Thùy Linh', style: TextStyle(fontWeight: FontWeight.bold)),
                  accountEmail: Text('20223398 - K13.07'),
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
          // PHẦN 2: NỘI DUNG HIỂN THỊ BÊN PHẢI
          Expanded(child: _currentBody),
        ],
      ),
    );
  }
}