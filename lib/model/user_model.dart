import 'dart:convert';

class User {
  int estado;
  Data data;
  String mensaje;

  User({required this.estado, required this.data, required this.mensaje});

  factory User.fromRawJson(String str) => User.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory User.fromJson(Map<String, dynamic> json) => User(
    estado: json["ESTADO"],
    data: Data.fromJson(json["DATA"]),
    mensaje: json["MENSAJE"],
  );

  Map<String, dynamic> toJson() => {
    "ESTADO": estado,
    "DATA": data.toJson(),
    "MENSAJE": mensaje,
  };
}

class Data {
  UserClass user;
  String token;

  Data({required this.user, required this.token});

  factory Data.fromRawJson(String str) => Data.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Data.fromJson(Map<String, dynamic> json) =>
      Data(user: UserClass.fromJson(json["user"]), token: json["token"]);

  Map<String, dynamic> toJson() => {"user": user.toJson(), "token": token};
}

class UserClass {
  String userId;
  String username;
  String email;
  dynamic password;
  int coins;
  String role;
  DateTime createdAt;

  UserClass({
    required this.userId,
    required this.username,
    required this.email,
    required this.password,
    required this.coins,
    required this.role,
    required this.createdAt,
  });

  factory UserClass.fromRawJson(String str) =>
      UserClass.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory UserClass.fromJson(Map<String, dynamic> json) => UserClass(
    userId: json["userId"],
    username: json["username"],
    email: json["email"],
    password: json["password"],
    coins: json["coins"],
    role: json["role"],
    createdAt: DateTime.parse(json["createdAt"]),
  );

  Map<String, dynamic> toJson() => {
    "userId": userId,
    "username": username,
    "email": email,
    "password": password,
    "coins": coins,
    "role": role,
    "createdAt": createdAt.toIso8601String(),
  };
}
