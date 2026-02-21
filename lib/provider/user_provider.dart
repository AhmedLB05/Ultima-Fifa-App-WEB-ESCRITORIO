import 'package:flutter/material.dart';
import 'package:ultimate_kick_ahmedlb/model/user_card_model.dart';
import 'package:ultimate_kick_ahmedlb/model/user_model.dart';
import 'package:ultimate_kick_ahmedlb/preferences/user_preferences.dart';
import 'package:ultimate_kick_ahmedlb/service/user_service.dart';

class UserProvider with ChangeNotifier {
  final _prefs = UserPreferences();
  final UserService _userService = UserService();

  UserClass? user;
  List<Datum> userCards = [];
  bool isLoadingData = true;

  Future<bool> login(String email, String password) async {
    User? responseData = await _userService.login(email, password);

    if (responseData != null) {
      _prefs.setUserToken(responseData.data.token);
      _prefs.setUserEmail(responseData.data.user.email);
      _prefs.setUserName(responseData.data.user.username);
      await cargarPerfil();

      return true;
    }
    return false;
  }

  Future<bool> register(String email, String password, String username) async {
    return await _userService.register(email, password, username);
  }

  Future<void> cargarPerfil() async {
    isLoadingData = true;
    notifyListeners();

    user = await _userService.getProfile(_prefs.token);
    if (user != null) {
      userCards =
          await _userService.getUserCards(user!.userId, _prefs.token) ?? [];
    }

    isLoadingData = false;
    notifyListeners();
  }

  Future<bool> updateUsername(String newUsername) async {
    if (user == null) return false;

    bool exito = await _userService.updateUsername(
      user!.userId,
      newUsername,
      _prefs.token,
    );
    if (exito) {
      user!.username = newUsername;
      _prefs.setUserName(newUsername);
      notifyListeners();
      return true;
    }
    return false;
  }

  Future<List<Datum>?> comprarSobre() async {
    if (user == null || user!.coins < 300) return null;

    List<Datum>? nuevasCartas = await _userService.comprarSobre(
      user!.userId,
      _prefs.token,
    );
    if (nuevasCartas != null) {
      user!.coins -= 300;
      userCards.addAll(nuevasCartas);
      notifyListeners();
      return nuevasCartas;
    }
    return null;
  }

  Future<bool> venderCarta(String cardId) async {
    if (user == null) return false;

    int? nuevasMonedas = await _userService.venderCarta(
      user!.userId,
      cardId,
      _prefs.token,
    );
    if (nuevasMonedas != null) {
      user!.coins = nuevasMonedas;
      userCards.removeWhere((carta) => carta.cardId == cardId);
      notifyListeners();
      return true;
    }
    return false;
  }

  void clearData() {
    user = null;
    userCards = [];
    _prefs.clearUserPreferences();
    notifyListeners();
  }
}
