class CurrentUser {
  CurrentUser({
    this.imgpath = 'https://cdn.pixabay.com/photo/2015/10/05/22/37/blank-profile-picture-973460_1280.png',
    required this.name,
    required this.email,
    required this.pass,
    required this.id,
  });

  final String id;
  final String name;
  final String email;
  final String pass;
  final String imgpath;

  factory CurrentUser.fromJson(Map<String, dynamic> json) => CurrentUser(
    name: json['name'],

    email: json['email'],
    pass: json['pass'],
    id: json['id'],
  );

  Map<String, dynamic> toJson() {
    return {'id': id, 'name': name, 'email': email, 'pass': pass};
  }
}
