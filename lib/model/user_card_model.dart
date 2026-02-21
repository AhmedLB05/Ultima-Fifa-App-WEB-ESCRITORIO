import 'dart:convert';

class UserCard {
  int estado;
  List<Datum> data;
  String mensaje;

  UserCard({required this.estado, required this.data, required this.mensaje});

  factory UserCard.fromRawJson(String str) =>
      UserCard.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory UserCard.fromJson(Map<String, dynamic> json) => UserCard(
    estado: json["ESTADO"],
    data: List<Datum>.from(json["DATA"].map((x) => Datum.fromJson(x))),
    mensaje: json["MENSAJE"],
  );

  Map<String, dynamic> toJson() => {
    "ESTADO": estado,
    "DATA": List<dynamic>.from(data.map((x) => x.toJson())),
    "MENSAJE": mensaje,
  };
}

class Datum {
  String cardId;
  String name;
  int rating;
  String position;
  String team;
  String league;
  String nation;
  String rarity;
  String imageUrl;
  Map<String, int> stats;

  Datum({
    required this.cardId,
    required this.name,
    required this.rating,
    required this.position,
    required this.team,
    required this.league,
    required this.nation,
    required this.rarity,
    required this.imageUrl,
    required this.stats,
  });

  factory Datum.fromRawJson(String str) => Datum.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
    cardId: json["cardId"],
    name: json["name"],
    rating: json["rating"],
    position: json["position"],
    team: json["team"],
    league: json["league"],
    nation: json["nation"],
    rarity: json["rarity"],
    imageUrl: json["imageUrl"],
    stats: Map.from(json["stats"]).map((k, v) => MapEntry<String, int>(k, v)),
  );

  Map<String, dynamic> toJson() => {
    "cardId": cardId,
    "name": name,
    "rating": rating,
    "position": position,
    "team": team,
    "league": league,
    "nation": nation,
    "rarity": rarity,
    "imageUrl": imageUrl,
    "stats": Map.from(stats).map((k, v) => MapEntry<String, dynamic>(k, v)),
  };
}
