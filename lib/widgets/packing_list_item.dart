import 'package:flutter/material.dart';
import '../models/packing_item.dart';

class PackingListItem extends StatelessWidget {
  final PackingItem item;
  final VoidCallback onToggle;

  const PackingListItem({
    super.key,
    required this.item,
    required this.onToggle,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onToggle,
      child: Container(
        decoration: BoxDecoration(
          color: const Color(0xFFF4F8FB),
          borderRadius: BorderRadius.circular(16),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        margin: const EdgeInsets.symmetric(horizontal: 24, vertical: 6),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: const BoxDecoration(
                color: Color(0xFFD9E8F5),
                shape: BoxShape.circle,
              ),
              child: Icon(
                item.icon,
                color: const Color(0xFF0C5A86),
                size: 20,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Text(
                item.title,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: item.isPacked ? Colors.grey : const Color(0xFF0C5A86),
                  decoration: item.isPacked ? TextDecoration.lineThrough : null,
                ),
              ),
            ),
            if (item.isPacked)
              Container(
                decoration: const BoxDecoration(
                  color: Color(0xFF00BFFF),
                  shape: BoxShape.circle,
                ),
                padding: const EdgeInsets.all(6),
                child: const Icon(
                  Icons.check,
                  size: 16,
                  color: Colors.white,
                ),
              )
            else
              const Padding(
                padding: EdgeInsets.all(6.0),
                child: Icon(
                  Icons.check,
                  size: 16,
                  color: Color(0xFFE5E9F0),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
