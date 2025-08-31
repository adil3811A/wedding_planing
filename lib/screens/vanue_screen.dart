import 'package:flutter/material.dart';


class VenuesScreen extends StatefulWidget {
  @override
  _VenuesScreenState createState() => _VenuesScreenState();
}


class _VenuesScreenState extends State<VenuesScreen> {
  final List<Map<String, dynamic>> venues = [
    {"name": "Royal Palace", "location": "Mumbai", "price": 500000, "capacity": 300},
    {"name": "Sunset Resort", "location": "Goa", "price": 300000, "capacity": 200},
    {"name": "Grand Heritage", "location": "Delhi", "price": 700000, "capacity": 500},
    {"name": "Ocean View", "location": "Chennai", "price": 400000, "capacity": 250},
    {"name": "Golden Lawn", "location": "Pune", "price": 200000, "capacity": 150},
  ];


  double? budget;
  int? capacity;


  @override
  Widget build(BuildContext context) {
    List<Map<String, dynamic>> filteredVenues = venues.where((venue) {
      final matchesBudget = budget == null || venue['price'] <= budget!;
      final matchesCapacity = capacity == null || venue['capacity'] >= capacity!;
      return matchesBudget && matchesCapacity;
    }).toList();


    return Scaffold(
      appBar: AppBar(
        title: Text("Wedding Venues"),
      ),
      body: Column(
          children: [
      Padding(
      padding: const EdgeInsets.all(8.0),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: "Max Budget",
                border: OutlineInputBorder(),
              ),
              onChanged: (val) => setState(() => budget = double.tryParse(val)),
            ),
          ),
          SizedBox(width: 10),
          Expanded(
            child: TextField(
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: "Min Capacity",
                border: OutlineInputBorder(),
              ),
              onChanged: (val) => setState(() => capacity = int.tryParse(val)),
            ),
          ),
        ],
      ),
    ),
            Expanded(
              child: ListView.builder(
                itemCount: filteredVenues.length,
                itemBuilder: (context, index) {
                  final venue = filteredVenues[index];
                  return Card(
                    margin: EdgeInsets.all(8),
                    child: ListTile(
                      title: Text(venue['name']),
                      subtitle: Text("${venue['location']} | Capacity: ${venue['capacity']}"),
                      trailing: Text("₹${venue['price']}"),
                    ),
                  );
                },
              ),
            ),
          ],
      ),
    );
  }
}