import 'package:flutter/material.dart';

import '../local_storage.dart';
import '../models/checklist_item.dart';
import '../widgets/checklist_tile.dart';

class ChecklistScreen extends StatefulWidget {
  static const route = '/checklist';
  const ChecklistScreen({super.key});

  @override
  State<ChecklistScreen> createState() => _ChecklistScreenState();
}

class _ChecklistScreenState extends State<ChecklistScreen> {
  late List<ChecklistItem> items;

  @override
  void initState() {
    super.initState();
    items = LocalStorage.getChecklist();
  }

  Future<void> _save() async => LocalStorage.saveChecklist(items);

  void _addOrEdit({ChecklistItem? item}) async {
    final controller = TextEditingController(text: item?.title ?? '');
    final isEdit = item != null;
    final result = await showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(isEdit ? 'Edit Task' : 'Add Task'),
        content: TextField(
          controller: controller,
          decoration: const InputDecoration(hintText: 'Task title'),
          autofocus: true,
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
          FilledButton(onPressed: () => Navigator.pop(context, controller.text.trim()), child: const Text('Save')),
        ],
      ),
    );
    if (result == null || result.isEmpty) return;
    setState(() {
      if (isEdit) {
        item!.title = result;
      } else {
        items.add(ChecklistItem(id: DateTime.now().millisecondsSinceEpoch.toString(), title: result));
      }
    });
    await _save();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Wedding Checklist')),
      body: ListView.separated(
        itemCount: items.length,
        separatorBuilder: (_, __) => const Divider(height: 0),
        itemBuilder: (context, index) {
          final item = items[index];
          return ChecklistTile(
            item: item,
            onChanged: (v) async {
              setState(() => item.done = v ?? false);
              await _save();
            },
            onEdit: () => _addOrEdit(item: item),
            onDelete: () async {
              setState(() => items.removeAt(index));
              await _save();
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _addOrEdit(),
        child: const Icon(Icons.add),
      ),
    );
  }
}