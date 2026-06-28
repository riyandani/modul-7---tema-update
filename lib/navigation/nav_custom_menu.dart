import 'package:flutter/material.dart';

class NavCustomMenu extends StatefulWidget {
  const NavCustomMenu({Key? key}) : super(key: key);

  @override
  State<NavCustomMenu> createState() => _NavCustomMenuState();
}

class _NavCustomMenuState extends State<NavCustomMenu> {
  int _selectedIndex = 0;

  final List<MenuItem> menuItems = [
    MenuItem(
      label: 'Home',
      icon: Icons.home,
      color: Colors.blue,
    ),
    MenuItem(
      label: 'Favorites',
      icon: Icons.favorite,
      color: Colors.red,
    ),
    MenuItem(
      label: 'Downloads',
      icon: Icons.download,
      color: Colors.green,
    ),
    MenuItem(
      label: 'Settings',
      icon: Icons.settings,
      color: Colors.orange,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Custom Navigation Menu'),
      ),
      body: Column(
        children: [
          Expanded(
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    menuItems[_selectedIndex].icon,
                    size: 80,
                    color: menuItems[_selectedIndex].color,
                  ),
                  const SizedBox(height: 20),
                  Text(
                    menuItems[_selectedIndex].label,
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    'Anda sedang di halaman ${menuItems[_selectedIndex].label}',
                    style: TextStyle(fontSize: 16, color: Colors.grey[600]),
                  ),
                ],
              ),
            ),
          ),
          // Custom Menu Bar
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.3),
                  blurRadius: 10,
                  offset: const Offset(0, -2),
                ),
              ],
            ),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: List.generate(
                  menuItems.length,
                  (index) => GestureDetector(
                    onTap: () {
                      setState(() {
                        _selectedIndex = index;
                      });
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 12,
                      ),
                      decoration: BoxDecoration(
                        color: _selectedIndex == index
                            ? menuItems[index].color.withOpacity(0.2)
                            : Colors.transparent,
                        borderRadius: BorderRadius.circular(8),
                        border: _selectedIndex == index
                            ? Border.all(
                                color: menuItems[index].color,
                                width: 2,
                              )
                            : null,
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            menuItems[index].icon,
                            color: _selectedIndex == index
                                ? menuItems[index].color
                                : Colors.grey,
                            size: 24,
                          ),
                          const SizedBox(height: 4),
                          Text(
                            menuItems[index].label,
                            style: TextStyle(
                              fontSize: 12,
                              color: _selectedIndex == index
                                  ? menuItems[index].color
                                  : Colors.grey,
                              fontWeight: _selectedIndex == index
                                  ? FontWeight.bold
                                  : FontWeight.normal,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class MenuItem {
  final String label;
  final IconData icon;
  final Color color;

  MenuItem({
    required this.label,
    required this.icon,
    required this.color,
  });
}