import 'package:flutter/material.dart';
import 'pages/profile_page.dart';
import 'pages/calculator_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  ThemeMode _themeMode = ThemeMode.light;

  void toggleTheme() {
    setState(() {
      _themeMode = _themeMode == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Profile & Kalkulator',
      theme: ThemeData.light(useMaterial3: true).copyWith(
        primaryColor: Colors.blueAccent,
        colorScheme: const ColorScheme.light(
          primary: Colors.blueAccent,
          secondary: Colors.orange,
        ),
        cardColor: Colors.white,
        scaffoldBackgroundColor: Colors.grey[100],
      ),
      darkTheme: ThemeData.dark(useMaterial3: true).copyWith(
        primaryColor: Colors.blueAccent,
        colorScheme: const ColorScheme.dark(
          primary: Colors.blueAccent,
          secondary: Colors.orange,
        ),
        cardColor: Colors.grey[850],
        scaffoldBackgroundColor: Colors.grey[900],
      ),
      themeMode: _themeMode,
      debugShowCheckedModeBanner: false,
      home: MainPage(toggleTheme: toggleTheme, themeMode: _themeMode),
    );
  }
}

class MainPage extends StatefulWidget {
  final VoidCallback toggleTheme;
  final ThemeMode themeMode;
  const MainPage({super.key, required this.toggleTheme, required this.themeMode});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int _selectedIndex = 0;

  static final List<Widget> _pages = const [
    ProfilePage(),
    CalculatorPage(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          _selectedIndex == 0 ? 'Profile Card' : 'Kalkulator Sederhana',
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Colors.blueAccent,   // ✅ Kembali ke warna biru
        foregroundColor: Colors.white,         // ✅ Teks putih
        actions: [
          IconButton(
            icon: Icon(widget.themeMode == ThemeMode.light ? Icons.dark_mode : Icons.light_mode),
            onPressed: widget.toggleTheme,
            tooltip: 'Toggle Theme',
            color: Colors.white,               // Ikon putih agar kontras di header biru
          ),
        ],
      ),
      body: _pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
          BottomNavigationBarItem(icon: Icon(Icons.calculate), label: 'Kalkulator'),
        ],
        currentIndex: _selectedIndex,
        selectedItemColor: Colors.blueAccent,
        onTap: _onItemTapped,
      ),
    );
  }
}