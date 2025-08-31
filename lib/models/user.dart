class AppUser {
  final String name;
  final String emailOrPhone;


  AppUser({required this.name, required this.emailOrPhone});


  factory AppUser.fromJson(Map<String, dynamic> json) =>
      AppUser(name: json['name'], emailOrPhone: json['emailOrPhone']);


  Map<String, dynamic> toJson() => {
    'name': name,
    'emailOrPhone': emailOrPhone,
  };
}