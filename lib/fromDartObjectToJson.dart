import 'dart:convert';

class User {
  String name;
  int age;
  double height;

  User(this.name, this.age, this.height);

  // Convert Dart object -> Map
  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'age': age,
      'height': height,
    };
  }
}

void main() {
  // 1️⃣ Create a Dart object
  User oneUser = User("Mohammed", 22, 181.0);

  // 2️⃣ Convert object -> Map -> JSON string
  String jsonString = jsonEncode(oneUser.toJson());

  // 3️⃣ Print JSON string
  print("JSON String from object: $jsonString");
}