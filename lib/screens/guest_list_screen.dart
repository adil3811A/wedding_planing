import 'package:flutter/material.dart';

import '../local_storage.dart';
import '../models/guest.dart';
class GuestListScreen extends StatefulWidget {
  static const route = '/guests';
  const GuestListScreen({super.key});

  @override
  State<GuestListScreen> createState() => _GuestListScreenState();
}

class _GuestListScreenState extends State<GuestListScreen> {
  late List<Guest> guests;

  @override
  void initState() {
    super.initState();
    guests = LocalStorage.getGuests();
  }

  Future<void> _save() async => LocalStorage.saveGuests(guests);

  Future<void> _addOrEdit({Guest? guest}) async {
    final controller = TextEditingController(text: guest?.name ?? '');
    final isEdit = guest != null;
    final result = await showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(isEdit ? 'Edit Guest' : 'Add Guest'),
        content: TextField(
          controller: controller,
          decoration: const InputDecoration(hintText: 'Guest name'),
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
        guest!.name = result;
      } else {
        guests.add(Guest(id: DateTime.now().millisecondsSinceEpoch.toString(), name: result));
      }
    });
    await _save();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Guest List')),
      body: ListView.builder(
        itemCount: guests.length,
        itemBuilder: (context, index) {
          final g = guests[index];
          return Dismissible(
            key: ValueKey(g.id),
            onDismissed: (_) async {
              setState(() => guests.removeAt(index));
              await _save();
            },
            background: Container(color: Colors.red.withOpacity(0.1)),
            child: SwitchListTile(
              title: Text(g.name),
              subtitle: Text(g.rsvp ? 'RSVP: Yes' : 'RSVP: No'),
              value: g.rsvp,
              onChanged: (v) async {
                setState(() => g.rsvp = v);
                await _save();
              },
              secondary: IconButton(onPressed: () => _addOrEdit(guest: g), icon: const Icon(Icons.edit)),
            ),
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
