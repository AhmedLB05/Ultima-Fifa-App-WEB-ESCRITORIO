import 'package:shared_preferences/shared_preferences.dart';

class UserPreferences {
  static final UserPreferences _instancia = UserPreferences._internal();

  factory UserPreferences() {
    return _instancia;
  }

  UserPreferences._internal();
  SharedPreferences? _prefs;

  Future iniPrefs() async {
    _prefs = await SharedPreferences.getInstance();
    if (_prefs == null) {
      throw Exception("Error al cargar las preferencias de usuario");
    }
  }

  bool get onboardingVisto {
    return _prefs!.getBool('onboardingVisto') ?? false;
  }

  void setOnboardingVisto(bool valor) {
    _prefs!.setBool('onboardingVisto', valor);
  }

  String get token {
    return _prefs!.getString('token') ?? '';
  }

  void setUserToken(String token) {
    _prefs!.setString('token', token);
  }

  String get email {
    return _prefs!.getString('email') ?? '';
  }

  void setUserEmail(String email) {
    _prefs!.setString('email', email);
  }

  String get username {
    return _prefs!.getString('username') ?? '';
  }

  void setUserName(String username) {
    _prefs!.setString('username', username);
  }

  String get alineacionGuardada {
    return _prefs!.getString('alineacion') ?? '';
  }

  void setAlineacion(String alineacionJson) {
    _prefs!.setString('alineacion', alineacionJson);
  }

  void clearUserPreferences() {
    _prefs!.remove('token');
    _prefs!.remove('email');
    _prefs!.remove('username');
    _prefs!.remove('alineacion');
  }
}
