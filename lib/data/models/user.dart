class User {
  int? id;
  String name;
  String username;
  String password;
  User({
    this.id,
    required this.name,
    required this.username,
    required this.password,
  });

  Map<String, dynamic> toMap() {
    return {'id': id, 'name': name, 'username': username, 'password': password};
  }

  factory User.fromMap(Map<String, dynamic> map) {
    return User(
      id: map['id'],
      name: map['name'],
      username: map['username'],
      password: map['password'],
    );
  }

  @override
  String toString() {
    return 'User(id: $id, name: $name, username: $username, password: $password)';
  }
}
