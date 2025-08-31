import 'package:flutter/material.dart';


class BudgetCalculatorScreen extends StatefulWidget {
  @override
  _BudgetCalculatorScreenState createState() => _BudgetCalculatorScreenState();
}


class _BudgetCalculatorScreenState extends State<BudgetCalculatorScreen> {
  final TextEditingController budgetController = TextEditingController();
  double? budget;


  @override
  Widget build(BuildContext context) {
    double venue = 0, catering = 0, decor = 0;
    if (budget != null) {
      venue = budget! * 0.5;
      catering = budget! * 0.3;
      decor = budget! * 0.2;
    }


    return Scaffold(
      appBar: AppBar(title: Text("Budget Calculator")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
              controller: budgetController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: "Enter total budget",
                border: OutlineInputBorder(),
              ),
              onChanged: (val) => setState(() => budget = double.tryParse(val)),
            ),
            SizedBox(height: 20),
            if (budget != null) ...[
              Text("Venue: ₹${venue.toStringAsFixed(0)}"),
              Text("Catering: ₹${catering.toStringAsFixed(0)}"),
              Text("Decor: ₹${decor.toStringAsFixed(0)}"),
            ]
          ],
        ),
      ),
    );
  }
}