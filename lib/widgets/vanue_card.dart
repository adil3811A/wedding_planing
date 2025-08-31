import 'package:flutter/material.dart';

import '../models/venues.dart';

class VenueScreen extends StatefulWidget {
  static const route = '/venues';
  const VenueScreen({super.key});

  @override
  State<VenueScreen> createState() => _VenueScreenState();
}

class _VenueScreenState extends State<VenueScreen> {
  final venues = sampleVenues();
  double maxBudget = 800000;
  double minCapacity = 100;

  @override
  Widget build(BuildContext context) {
    final filtered = venues.where((v) => v.price <= maxBudget && v.capacity >= minCapacity).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Venues')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(Icons.currency_rupee, size: 18),
                    const SizedBox(width: 6),
                    Text('Budget ≤ ₹${maxBudget.toInt()}'),
                  ],
                ),
                Slider(
                  min: 100000,
                  max: 1000000,
                  divisions: 18,
                  value: maxBudget,
                  label: '₹${maxBudget.toInt()}',
                  onChanged: (v) => setState(() => maxBudget = v),
                ),
                Row(
                  children: [
                    const Icon(Icons.group, size: 18),
                    const SizedBox(width: 6),
                    Text('Capacity ≥ ${minCapacity.toInt()}'),
                  ],
                ),
                Slider(
                  min: 50,
                  max: 600,
                  divisions: 11,
                  value: minCapacity,
                  label: minCapacity.toInt().toString(),
                  onChanged: (v) => setState(() => minCapacity = v),
                ),
              ],
            ),
          ),
          const Divider(height: 0),
          Expanded(
            child: ListView.builder(
              itemCount: filtered.length,
              itemBuilder: (context, index) {
                final v = filtered[index];
                return Card(
                  margin: const EdgeInsets.all(12),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                  child: ListTile(
                    title: Text(v.name, style: const TextStyle(fontWeight: FontWeight.w600)),
                    subtitle: Text('${v.location} • Capacity: ${v.capacity}'),
                    trailing: Text('₹${v.price ~/ 1000}k'),
                  ),
                );
              },
            ),
          )
        ],
      ),
    );
  }
}
