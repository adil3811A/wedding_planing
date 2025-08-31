class Venue {
  final String name;
  final String location;
  final int price; // in INR
  final int capacity;


  Venue({required this.name, required this.location, required this.price, required this.capacity});
}


List<Venue> sampleVenues() => [
  Venue(name: 'Royal Palace', location: 'Mumbai', price: 500000, capacity: 350),
  Venue(name: 'Sunrise Banquet', location: 'Delhi', price: 300000, capacity: 200),
  Venue(name: 'Lakeview Resort', location: 'Udaipur', price: 800000, capacity: 500),
  Venue(name: 'Garden Bliss', location: 'Pune', price: 250000, capacity: 180),
  Venue(name: 'Golden Orchid', location: 'Bengaluru', price: 450000, capacity: 300),
  Venue(name: 'Emerald Hall', location: 'Hyderabad', price: 280000, capacity: 220),
  Venue(name: 'Regal Heights', location: 'Chennai', price: 400000, capacity: 280),
  Venue(name: 'Pink Petals', location: 'Jaipur', price: 350000, capacity: 260),
  Venue(name: 'Sea Breeze', location: 'Goa', price: 700000, capacity: 400),
  Venue(name: 'City Lights', location: 'Kolkata', price: 320000, capacity: 240),
];