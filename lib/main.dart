import 'package:flutter/material.dart';
import 'package:device_preview/device_preview.dart';
import 'package:provider/provider.dart';
import 'screens/home_screen.dart';
import 'screens/history_screen.dart';
import 'screens/learning_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/settings_screen.dart';
import 'widgets/bottom_nav.dart';
import 'screens/user_provider.dart';

void main() {
  runApp(
    DevicePreview(
      enabled: true,
      builder: (context) => ChangeNotifierProvider(
        create: (_) => UserProvider(),
        child: SignSpeakApp(),
      ),
    ),
  );
}

class SignSpeakApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SignSpeak',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        fontFamily: 'Montserrat',
      ),
      useInheritedMediaQuery: true, // 👈 Required for device_preview
      locale: DevicePreview.locale(context),
      builder: DevicePreview.appBuilder,
      home: MainLayout(),
      debugShowCheckedModeBanner: false,
      routes: {
        '/profile': (ctx) => ProfileScreen(),
        '/sign_to_text': (ctx) => Scaffold(body: Center(child: Text('Sign to Text Screen'))),
        '/voice_to_sign': (ctx) => Scaffold(body: Center(child: Text('Voice to Sign Screen'))),
        '/text_to_sign': (ctx) => Scaffold(body: Center(child: Text('Text to Sign Screen'))),
        '/settings': (ctx) => SettingsScreen(),
      },
    );
  }
}

class MainLayout extends StatefulWidget {
  @override
  _MainLayoutState createState() => _MainLayoutState();
}

class _MainLayoutState extends State<MainLayout> {
  int _selectedIndex = 0;

  final List<Widget> _screens = [
    HomeScreen(),
    HistoryScreen(),
    LearningScreen(),
    ProfileScreen(),
    SettingsScreen(),
  ];

  void _onItemTapped(int index) {
    setState(() => _selectedIndex = index);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_selectedIndex],
      bottomNavigationBar: BottomNav(
        selectedIndex: _selectedIndex,
        onItemTapped: _onItemTapped,
      ),
    );
  }
}