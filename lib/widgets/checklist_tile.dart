import 'package:flutter/material.dart';

import '../models/checklist_item.dart';

class ChecklistTile extends StatelessWidget {
  final ChecklistItem item;
  final ValueChanged<bool?> onChanged;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const ChecklistTile({super.key, required this.item, required this.onChanged, required this.onEdit, required this.onDelete});

  @override
  Widget build(BuildContext context) {
    return Dismissible(
      key: ValueKey(item.id),
      background: Container(color: Colors.red.withOpacity(0.1)),
      onDismissed: (_) => onDelete(),
      child: ListTile(
        leading: Checkbox(value: item.done, onChanged: onChanged),
        title: Text(
          item.title,
          style: TextStyle(
            decoration: item.done ? TextDecoration.lineThrough : null,
            color: item.done ? Colors.grey : null,
          ),
        ),
        trailing: IconButton(onPressed: onEdit, icon: const Icon(Icons.edit)),
      ),
    );
  }
}