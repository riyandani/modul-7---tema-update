import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class GestureExample extends StatefulWidget {
  const GestureExample({super.key});

  @override
  State<GestureExample> createState() => _GestureExampleState();
}

class _GestureExampleState extends State<GestureExample> {
  bool showTrailing = false;
  int tappedIndex = -1;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Gesture Example")),
      body: ListView.builder(
        padding: const EdgeInsets.all(8.0),
        itemCount: 24, // Added 4 navigation items
        itemBuilder: (context, index) {
          // Navigation items at the top
          if (index < 4) {
            final navigationItems = [
              {
                'title': 'Tab Bar Navigation',
                'route': '/tab-bar',
                'icon': Icons.tab,
                'color': Colors.blue
              },
              {
                'title': 'Custom Menu Navigation',
                'route': '/custom-menu',
                'icon': Icons.menu,
                'color': Colors.green
              },
              {
                'title': 'Second Screen',
                'route': '/second',
                'icon': Icons.arrow_forward,
                'color': Colors.orange
              },
              {
                'title': 'Third Screen',
                'route': '/third',
                'icon': Icons.arrow_forward,
                'color': Colors.purple
              },
            ];

            final item = navigationItems[index];
            return Card(
              margin: const EdgeInsets.symmetric(vertical: 8.0),
              elevation: 4,
              child: ListTile(
                leading: Icon(item['icon'] as IconData,
                    color: item['color'] as Color, size: 28),
                title: Text(
                  item['title'] as String,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                trailing: const Icon(Icons.chevron_right),
                onTap: () {
                  context.push(item['route'] as String);
                },
              ),
            );
          }

          // Original gesture items (photo list)
          final photoIndex = index - 4;
          return Card(
            margin: const EdgeInsets.symmetric(vertical: 8.0),
            clipBehavior: Clip.antiAlias,
            child: GestureDetector(
              onVerticalDragEnd: (detail) {
                setState(() {
                  tappedIndex = photoIndex;
                });
              },
              onLongPress: () {
                showModalBottomSheet(
                    shape: RoundedRectangleBorder(
                        borderRadius:
                            BorderRadius.vertical(top: Radius.circular(32))),
                    context: context,
                    builder: (BuildContext context) => Container());
              },
              child: Column(
                children: [
                  Image.network(
                    'https://picsum.photos/id/${photoIndex + 10}/600/400',
                    height: 200,
                    width: double.infinity,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) =>
                        const Icon(Icons.image_not_supported),
                  ),
                  ListTile(
                    title: Text("Photo ${photoIndex + 1}",
                        style: Theme.of(context).textTheme.bodySmall),
                    subtitle: const Text("Source: Flutter CDN Example"),
                    trailing: Visibility(
                      visible: tappedIndex == photoIndex,
                      child: const Icon(
                        Icons.delete,
                        color: Colors.pink,
                      ),
                    ),
                  )
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
