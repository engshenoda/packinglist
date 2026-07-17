import 'package:flutter/material.dart';

class PackingItem {
  final String id;
  final String title;
  final bool isPacked;
  final IconData icon;

  PackingItem({
    required this.id,
    required this.title,
    this.isPacked = false,
    required this.icon,
  });

  PackingItem copyWith({
    String? id,
    String? title,
    bool? isPacked,
    IconData? icon,
  }) {
    return PackingItem(
      id: id ?? this.id,
      title: title ?? this.title,
      isPacked: isPacked ?? this.isPacked,
      icon: icon ?? this.icon,
    );
  }
}
