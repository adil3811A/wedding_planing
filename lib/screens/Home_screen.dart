
import 'package:flutter/material.dart';
import 'package:wedding_planing/widgets/vanue_card.dart';

import '../local_storage.dart';
import 'budget_screen.dart';
import 'checklist_screen.dart';
import 'guest_list_screen.dart';
class HomeScreen extends StatelessWidget {
  static const route = '/home';
  const HomeScreen({super.key});


  @override
  Widget build(BuildContext context) {
    final user = LocalStorage.getUser();


    return Scaffold(
      appBar: AppBar(
        title: Text('Welcome, ${user?.name ?? 'Guest'}'),
        actions: [
          IconButton(
            tooltip: 'Logout',
            onPressed: () async {
              await LocalStorage.logout();
              if (!context.mounted) return;
              Navigator.of(context).pushReplacementNamed('/');
            },
            icon: const Icon(Icons.logout),
          )
        ],
      ),
      body: GridView.count(
        crossAxisCount: 2,
        padding: const EdgeInsets.all(16),
        mainAxisSpacing: 16,
        crossAxisSpacing: 16,
        children: const [
          _HomeCard(title: 'Checklist', icon: Icons.checklist, route: ChecklistScreen.route),
          _HomeCard(title: 'Venues', icon: Icons.location_city, route: VenueScreen.route),
          _HomeCard(title: 'Budget', icon: Icons.calculate, route: BudgetScreen.route),
          _HomeCard(title: 'Guests', icon: Icons.group, route: GuestListScreen.route),
        ],
      ),
    );
  }
}


class _HomeCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final String route;
  const _HomeCard({required this.title, required this.icon, required this.route});


  @override
  Widget build(BuildContext context) {
    return Hero(
      tag: title,
      child: Card(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        child: InkWell(
          borderRadius: BorderRadius.circular(24),
          onTap: () => Navigator.pushNamed(context, route),
          child: Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(icon, size: 44),
                const SizedBox(height: 8),
                Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}