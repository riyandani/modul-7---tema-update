import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:ppbl2026/state/theme_provider.dart';

class ThirdScreen extends StatelessWidget {
  const ThirdScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Third Screen - Theme Switcher'),
      ),
      body: Center(
        child: Consumer<ThemeProvider>(
          builder: (context, themeProvider, child) {
            final isDarkMode = themeProvider.isDarkMode;
            
            return Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Theme Icon Display
                Icon(
                  isDarkMode ? Icons.dark_mode : Icons.light_mode,
                  size: 80,
                  color: isDarkMode ? Colors.yellow : Colors.orange,
                ),
                const SizedBox(height: 24),
                
                // Current Theme Text
                Text(
                  isDarkMode ? 'Dark Theme' : 'Light Theme',
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 32),
                
                // Toggle Button
                ElevatedButton.icon(
                  onPressed: () {
                    themeProvider.toggleTheme();
                  },
                  icon: Icon(
                    isDarkMode ? Icons.light_mode : Icons.dark_mode,
                    size: 24,
                  ),
                  label: Text(
                    isDarkMode ? 'Switch to Light Mode' : 'Switch to Dark Mode',
                    style: const TextStyle(fontSize: 16),
                  ),
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 32,
                      vertical: 16,
                    ),
                  ),
                ),
                const SizedBox(height: 48),
                
                // Info Card
                Container(
                  margin: const EdgeInsets.symmetric(horizontal: 24),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: Theme.of(context).primaryColor,
                      width: 2,
                    ),
                  ),
                  child: Text(
                    isDarkMode
                        ? 'Tema gelap sedang aktif. Tekan tombol untuk beralih ke tema terang.'
                        : 'Tema terang sedang aktif. Tekan tombol untuk beralih ke tema gelap.',
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontSize: 14),
                  ),
                ),
              ],
            );
          },
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 2,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Main',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.image),
            label: 'Photos',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.palette),
            label: 'Theme',
          ),
        ],
        onTap: (index) {
          if (index == 0) {
            context.pop();
          } else if (index == 1) {
            context.push('/second');
          }
        },
      ),
    );
  }
}