import 'package:hive/hive.dart';
import 'package:hive_flutter/hive_flutter.dart';

class DBHelper {
  static late Box<Map> _charactersBox;
  static late Box<Map> _episodesBox;
  static late Box<Map> _locationsBox;

  static Future<void> init() async {
    await Hive.initFlutter();

    _charactersBox = await Hive.openBox<Map>('characters');
    _episodesBox = await Hive.openBox<Map>('episodes');
    _locationsBox = await Hive.openBox<Map>('locations');
  }

  // ----------------- CHARACTERS -----------------
  static void saveCharacter(Map<String, dynamic> data) {
    _charactersBox.put(data['id'], data);
  }

  static void removeCharacter(int id) {
    _charactersBox.delete(id);
  }

  static List<Map<String, dynamic>> getCharacters() {
    return _charactersBox.values
        .map((e) => Map<String, dynamic>.from(e))
        .toList();
  }

  // ----------------- EPISODES -----------------
  static void saveEpisode(Map<String, dynamic> data) {
    _episodesBox.put(data['id'], data);
  }

  static void removeEpisode(int id) {
    _episodesBox.delete(id);
  }

  static List<Map<String, dynamic>> getEpisodes() {
    return _episodesBox.values
        .map((e) => Map<String, dynamic>.from(e))
        .toList();
  }

  // ----------------- LOCATIONS -----------------
  static void saveLocation(Map<String, dynamic> data) {
    _locationsBox.put(data['id'], data);
  }

  static void removeLocation(int id) {
    _locationsBox.delete(id);
  }

  static List<Map<String, dynamic>> getLocations() {
    return _locationsBox.values
        .map((e) => Map<String, dynamic>.from(e))
        .toList();
  }
}
