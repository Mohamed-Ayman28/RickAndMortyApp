import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:rickyy_morty/Models/characterModel.dart';
import 'package:rickyy_morty/Models/epsoideModel.dart';
import 'package:rickyy_morty/Models/location_model.dart';

class ApiService {
  static const String baseUrl = "https://rickandmortyapi.com/api";

  static Future<List<CharacterModel>> fetchCharacters() async {
    List<CharacterModel> allCharacters = [];

    for (int page = 1; page <= 9; page++) {
      final response = await http.get(
        Uri.parse("$baseUrl/character?page=$page"),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final results = data['results'] as List;

        allCharacters.addAll(
          results.map((e) => CharacterModel.fromJson(e)).toList(),
        );
      } else {
        throw Exception("Failed to load characters");
      }
    }

    return allCharacters.take(160).toList();
  }

  static Future<List<EpisodeModel>> fetchEpisodes() async {
    List<EpisodeModel> allEpisodes = [];

    for (int page = 1; page <= 3; page++) {
      final response = await http.get(Uri.parse("$baseUrl/episode?page=$page"));

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final results = data['results'] as List;

        allEpisodes.addAll(
          results.map((e) => EpisodeModel.fromJson(e)).toList(),
        );
      } else {
        throw Exception("Failed to load episodes");
      }
    }

    return allEpisodes.take(51).toList();
  }

  static Future<List<LocationModel>> fetchLocations() async {
    List<LocationModel> allLocations = [];

    for (int page = 1; page <= 7; page++) {
      final response = await http.get(
        Uri.parse("$baseUrl/location?page=$page"),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final results = data['results'] as List;

        allLocations.addAll(
          results.map((e) => LocationModel.fromJson(e)).toList(),
        );
      } else {
        throw Exception("Failed to load locations");
      }
    }

    return allLocations.take(126).toList();
  }
}
