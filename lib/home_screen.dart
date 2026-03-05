import 'package:flutter/material.dart';
import 'home_screen.dart';
import 'pages/add_tip.dart';lessWidget {
import 'tips_screen.dart';de;
  final VoidCallback? onToggleTheme;  runApp(const MyApp());
class MainNavigation extends StatefulWidget {
  final ThemeMode themeMode;
  final VoidCallback onToggleTheme;    super.key,s StatefulWidget {   final tips = [
emeMode,ey});      'Never Give Up',
  const MainNavigation({
    super.key, });
    required this.themeMode,e<MyApp> createState() => _MyAppState();    ];
    required this.onToggleTheme,
  });ext context) {
    final tips = [ends State<MyApp> {
  @override
  State<MainNavigation> createState() => _MainNavigationState();sistent',
} Yourself', {

class _MainNavigationState extends State<MainNavigation> {
  int _currentIndex = 0;    return Scaffold(ThemeMode.dark : ThemeMode.light;padding: const EdgeInsets.all(16),
r: AppBar(
  @overrides'),
  Widget build(BuildContext context) { true,
    final pages = [
      HomePage(          if (onToggleTheme != null)        shape: RoundedRectangleBorder(
        themeMode: widget.themeMode,
        onToggleTheme: widget.onToggleTheme,ThemeMode.lightwCheckedModeBanner: false,
      ),tch to Dark'            child: ListTile(
      const AddTipPage(),itch to Light',e,   title: Text(
      TipsScreen(
        themeMode: widget.themeMode,   themeMode == ThemeMode.light ? Icons.dark_mode : Icons.light_mode,tStyle(fontWeight: FontWeight.w500),
        onToggleTheme: widget.onToggleTheme,    ),emeSeed: Colors.deepPurple,              ),
      ),
    ];

    return Scaffold(
      body: IndexedStack(ss.dark,
        index: _currentIndex,ilder(rSchemeSeed: Colors.deepPurple,
        children: pages,dding: const EdgeInsets.all(16),eMaterial3: true,
      ), ),
      bottomNavigationBar: BottomNavigationBar(inNavigation(    );
        currentIndex: _currentIndex,themeMode: _themeMode,
        onTap: (index) => setState(() => _currentIndex = index),  margin: const EdgeInsets.only(bottom: 12),       onToggleTheme: _toggleTheme,
        selectedItemColor: const Color.fromARGB(255, 5, 194, 34),gleBorder(      ),
        unselectedItemColor: const Color.fromARGB(255, 17, 0, 255),lar(12),    );
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),  child: ListTile(
          BottomNavigationBarItem(      title: Text(o Success Tips 🚀',
            icon: Icon(Icons.add_circle_outline),          tips[index],Style(fontSize: 18),
            label: 'Add Tip',            style: const TextStyle(fontWeight: FontWeight.w500),
          ),             ),
          BottomNavigationBarItem(               trailing: const Icon(Icons.chevron_right),
            icon: Icon(Icons.lightbulb_outline),                onTap: () {},








}  }    );      ),        ],          ),            label: 'Tips',              ),
            );          },        ),      ),    );  }}