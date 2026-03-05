import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  final ThemeMode? themeMode;
  final VoidCallback? onToggleTheme;

  const HomePage({
    super.key,
    this.themeMode,
    this.onToggleTheme,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Home'),
        actions: [
          if (onToggleTheme != null)
            IconButton(
              tooltip: themeMode == ThemeMode.light ? 'Switch to Dark' : 'Switch to Light',
              icon: Icon(
                themeMode == ThemeMode.light ? Icons.dark_mode : Icons.light_mode,
              ),
              onPressed: onToggleTheme,
            ),
        ],
      ),
      body: const Center(
        child: Text('Welcome to Success Tips'),
      ),
    );
  }
}
