
class Guest {
  String id;
  String name;
  bool rsvp; // true = attending


  Guest({required this.id, required this.name, this.rsvp = false});


  factory Guest.fromJson(Map<String, dynamic> json) =>
      Guest(id: json['id'], name: json['name'], rsvp: json['rsvp'] ?? false);


  Map<String, dynamic> toJson() => {'id': id, 'name': name, 'rsvp': rsvp};
}