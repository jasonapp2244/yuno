import 'package:flutter/material.dart';

class MultiSelectChipField extends StatelessWidget {
  final String title;
  final List<String> selectedItems;
  final VoidCallback onTap;
  final ValueChanged<String> onRemove;

  const MultiSelectChipField({
    super.key,
    required this.title,
    required this.selectedItems,
    required this.onTap,
    required this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.grey.shade100,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(title, style: TextStyle(fontSize: 16)),
                Spacer(),
                Icon(Icons.keyboard_arrow_down),
              ],
            ),
            const SizedBox(height: 12),

            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: selectedItems.map((item) {
                return Chip(
                  label: Text(item),
                  deleteIcon: Icon(Icons.close, size: 18),
                  onDeleted: () => onRemove(item),
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }
}
