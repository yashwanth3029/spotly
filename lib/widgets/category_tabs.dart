import 'package:flutter/material.dart';

class CategoryTabs extends StatefulWidget {
  final Function(String) onCategorySelected;

  const CategoryTabs({super.key, required this.onCategorySelected});

  @override
  State<CategoryTabs> createState() => _CategoryTabsState();
}

class _CategoryTabsState extends State<CategoryTabs> {
  int selectedIndex = 0;
  final List<Map<String, dynamic>> categories = [
    {'name': 'Music', 'icon': Icons.music_note},
    {'name': 'Standup', 'icon': Icons.mic},
    {'name': 'Poetry', 'icon': Icons.book},
    {'name': 'Sports', 'icon': Icons.sports_soccer},
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.black,
        borderRadius: BorderRadius.circular(10),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: List.generate(categories.length, (index) {
          final isSelected = selectedIndex == index;
          final item = categories[index];

          return GestureDetector(
            onTap: () {
              setState(() => selectedIndex = index);
              widget.onCategorySelected(item['name']);
            },
            child: Column(
              children: [
                Icon(item['icon'],
                    color: isSelected ? Colors.green : Colors.white, size: 22),
                const SizedBox(height: 6),
                Text(
                  item['name'],
                  style: TextStyle(
                    color: isSelected ? Colors.green : Colors.white,
                    fontWeight: isSelected ? FontWeight.bold : FontWeight.w400,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          );
        }),
      ),
    );
  }
}
