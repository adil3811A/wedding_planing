

class ChecklistItem {
  String id;
  String title;
  bool done;


  ChecklistItem({required this.id, required this.title, this.done = false});


  factory ChecklistItem.fromJson(Map<String, dynamic> json) => ChecklistItem(
    id: json['id'],
    title: json['title'],
    done: json['done'] ?? false,
  );


  Map<String, dynamic> toJson() => {
    'id': id,
    'title': title,
    'done': done,
  };
}

