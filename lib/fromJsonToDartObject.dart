import 'dart:convert';



class User {
  String name;
  int age;
  double height;

  // Normal constructor
  User(this.name, this.age,this.height);

  // Factory constructor to convert Map -> User
  factory User.fromJson(Map<String, dynamic> json) {
    return User(
        json['name'],
        json['age'],
        json['height']
    );
  }
}







void main(){
  // Decoder le data json
  String data = '''
      {
        "name" : "Mohammed",
        "age" : 22,
        "height" : 181.0
      }
      ''';


  Map<String,dynamic> userMap = jsonDecode(data);
  print(userMap);

  // Maintenat userMap est une Map
  // {name: Mohammed, age: 22, height: 181}


  // Maintenat on va converti le Map -> User Object

  User oneUser = User.fromJson(userMap);


  print("Name: ${oneUser.name}");
  print("Age: ${oneUser.age}");
  print("Height: ${oneUser.height}");

}













