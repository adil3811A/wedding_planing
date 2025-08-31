import 'package:flutter/material.dart';

class BudgetScreen extends StatefulWidget {
  static const route = '/budget';
  const BudgetScreen({super.key});

  @override
  State<BudgetScreen> createState() => _BudgetScreenState();
}

class _BudgetScreenState extends State<BudgetScreen> {
  final _ctrl = TextEditingController(text: '1000000');
  double venuePct = 0.5, cateringPct = 0.3, decorPct = 0.2;

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final total = double.tryParse(_ctrl.text) ?? 0;
    final venue = total * venuePct;
    final catering = total * cateringPct;
    final decor = total * decorPct;

    return Scaffold(
      appBar: AppBar(title: const Text('Budget Calculator')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
                controller: _ctrl,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: 'Total Budget (₹)')
            ),
            const SizedBox(height: 16),
            _PctRow(label: 'Venue', value: venuePct, onChanged: (v) => setState(() => venuePct = v)),
            _PctRow(label: 'Catering', value: cateringPct, onChanged: (v) => setState(() => cateringPct = v)),
            _PctRow(label: 'Décor', value: decorPct, onChanged: (v) => setState(() => decorPct = v)),
            const SizedBox(height: 8),
            Text('Total %: ${((venuePct + cateringPct + decorPct) * 100).toStringAsFixed(0)}%'),
            const SizedBox(height: 16),
            Card(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    _MoneyRow(label: 'Venue', amount: venue),
                    _MoneyRow(label: 'Catering', amount: catering),
                    _MoneyRow(label: 'Décor', amount: decor),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PctRow extends StatelessWidget {
  final String label;
  final double value;
  final ValueChanged<double> onChanged;
  const _PctRow({required this.label, required this.value, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SizedBox(width: 80, child: Text(label)),
        Expanded(
          child: Slider(
            min: 0,
            max: 1,
            divisions: 20,
            value: value,
            label: '${(value * 100).toStringAsFixed(0)}% ',
            onChanged: onChanged,
          ),
        ),
      ],
    );
  }
}

class _MoneyRow extends StatelessWidget {
  final String label;
  final double amount;
  const _MoneyRow({required this.label, required this.amount});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: const Icon(Icons.check_circle_outline),
      title: Text(label),
      trailing: Text('₹${amount.toStringAsFixed(0)}'),
    );
  }
}

