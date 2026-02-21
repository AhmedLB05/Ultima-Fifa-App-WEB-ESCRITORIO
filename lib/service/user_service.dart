import 'dart:convert';
import 'package:http/http.dart';
import 'package:ultimate_kick_ahmedlb/model/user_card_model.dart';
import 'package:ultimate_kick_ahmedlb/model/user_model.dart';

class UserService {
  final String _url = 'https://fifa-api-lh5u.onrender.com';

  Future<User?> login(String email, String password) async {
    final response = await post(
      Uri.parse('$_url/api/users/login'),
      body: jsonEncode({"email": email, "password": password}),
      headers: {'Content-Type': 'application/json'},
    );
    if (response.statusCode == 200) {
      return User.fromRawJson(response.body);
    }
    return null;
  }

  Future<bool> register(String email, String password, String username) async {
    final response = await post(
      Uri.parse('$_url/api/users/register'),
      body: jsonEncode({
        "username": username,
        "email": email,
        "password": password,
      }),
      headers: {'Content-Type': 'application/json'},
    );
    if (response.statusCode == 201) {
      return true;
    }
    return false;
  }

  Future<UserClass?> getProfile(String token) async {
    final response = await get(
      Uri.parse('$_url/api/users/profile'),
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      },
    );

    if (response.statusCode == 200) {
      return UserClass.fromJson(json.decode(response.body)['DATA']);
    }
    return null;
  }

  Future<List<Datum>?> getUserCards(String userId, String token) async {
    final response = await get(
      Uri.parse('$_url/api/users/$userId/cards'),
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      },
    );

    if (response.statusCode == 200) {
      return UserCard.fromRawJson(response.body).data;
    }
    return null;
  }

  Future<bool> updateUsername(
    String userId,
    String newUsername,
    String token,
  ) async {
    final response = await patch(
      Uri.parse('$_url/api/users/$userId'),
      body: jsonEncode({"username": newUsername}),
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      },
    );
    if (response.statusCode == 200) {
      return true;
    }
    return false;
  }

  Future<List<Datum>?> comprarSobre(String userId, String token) async {
    final response = await post(
      Uri.parse('$_url/api/game/open/$userId'),
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      },
    );

    if (response.statusCode == 200) {
      return UserCard.fromRawJson(response.body).data;
    }
    return null;
  }

  Future<int?> venderCarta(String userId, String cardId, String token) async {
    final response = await post(
      Uri.parse('$_url/api/game/sell/$userId/$cardId'),
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      },
    );

    if (response.statusCode == 200) {
      return json.decode(response.body)['DATA']['coins'];
    }
    return null;
  }
}
