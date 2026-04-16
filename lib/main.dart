import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/news_provider.dart';
import 'views/main_navigation.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => NewsProvider()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'News App - Nguyễn Thùy Linh',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.pink,
        useMaterial3: true,
      ),
      home: const WelcomeScreen(), // Bắt đầu bằng trang chào mừng
    );
  }
}

// Giữ nguyên WelcomeScreen của bạn
class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.pinkAccent,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.person_outline_rounded, size: 130, color: Colors.white),
            const SizedBox(height: 30),
            const Text('Xin chào!', style: TextStyle(fontSize: 34, fontWeight: FontWeight.bold, color: Colors.white)),
            const Text('Nguyễn Thùy Linh', style: TextStyle(fontSize: 28, color: Colors.white)),
            const SizedBox(height: 50),
            ElevatedButton(
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => const MainNavigation()),
                );
              },
              child: const Text('Vào Trang Chủ'),
            ),
          ],
        ),
      ),
    );
  }
}