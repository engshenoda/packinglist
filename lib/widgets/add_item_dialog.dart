import 'package:flutter/material.dart';

class AddItemDialog extends StatefulWidget {
  final ValueChanged<String> onSubmit;

  const AddItemDialog({super.key, required this.onSubmit});

  @override
  State<AddItemDialog> createState() => _AddItemDialogState();
}

class _AddItemDialogState extends State<AddItemDialog> {
  late TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      title: const Text("Add New Item"),
      content: TextField(
        controller: _controller,
        decoration: const InputDecoration(
          hintText: "Item name (e.g. Camera)",
        ),
        autofocus: true,
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text("Cancel"),
        ),
        ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF00BFFF),
          ),
          onPressed: () {
            final text = _controller.text;
            if (text.isNotEmpty) {
              widget.onSubmit(text);
              Navigator.pop(context);
            }
          },
          child: const Text("Add", style: TextStyle(color: Colors.white)),
        ),
      ],
    );
  }
}
