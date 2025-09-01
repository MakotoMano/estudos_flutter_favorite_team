import 'dart:convert';

import 'package:favorite_team/model/team.dart';
import 'package:shared_preferences/shared_preferences.dart';

class UserSettingsRepository {
  static const _key = 'favorite_team';
  static const _keyShowIntro = 'show_intro';

  //Metodo para recuperar o time selecionado pelo usuario
  Future<Team?> getTeam() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonStr = prefs.getString(_key);

    if(jsonStr == null) return null;

    try {
      final map = jsonDecode(jsonStr) as Map<String, dynamic>;
      return Team.fromJson(map); 
    } catch (e) {
      return null; 
    }
  }

  //Salva/Armazena o time do SharedPreferences
  Future<void> setTeam(Team team) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_key, jsonEncode(team.toJson()));
  }
  //Exclui o time do SharedPreferences
  Future<void> clearTeam() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_key);
  }

  Future<bool> getShowIntro() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_keyShowIntro) ?? true;
  }

  Future<void> setshowIntro(bool value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_key, value);
  }

}
