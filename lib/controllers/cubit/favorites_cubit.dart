import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:rickyy_morty/Models/characterModel.dart';
import 'package:rickyy_morty/Models/epsoideModel.dart';
import 'package:rickyy_morty/Models/location_model.dart';
import 'package:rickyy_morty/helpers/DB_helper.dart';

part 'favorites_state.dart';

class FavoritesCubit extends Cubit<FavoritesState> {
  FavoritesCubit() : super(FavoritesInitial([], [], []));

  void loadFromDB() {
    final characters = DBHelper.getCharacters()
        .map((e) => CharacterModel.fromJson(e))
        .toList();

    final episodes = DBHelper.getEpisodes()
        .map((e) => EpisodeModel.fromJson(e))
        .toList();

    final locations = DBHelper.getLocations()
        .map((e) => LocationModel.fromJson(e))
        .toList();

    emit(FavoritesInitial(characters, episodes, locations));
  }

  void toggleCharacter(CharacterModel character) {
    final chars = List<CharacterModel>.from(state.characters);

    if (isCharacterFavorite(character)) {
      chars.removeWhere((c) => c.id == character.id);
      DBHelper.removeCharacter(character.id);
    } else {
      chars.add(character);
      DBHelper.saveCharacter(character.toJson());
    }

    emit(FavoritesInitial(chars, state.episodes, state.locations));
  }

  void toggleEpisode(EpisodeModel episode) {
    final eps = List<EpisodeModel>.from(state.episodes);

    if (isEpisodeFavorite(episode)) {
      eps.removeWhere((e) => e.id == episode.id);
      DBHelper.removeEpisode(episode.id);
    } else {
      eps.add(episode);
      DBHelper.saveEpisode(episode.toJson());
    }

    emit(FavoritesInitial(state.characters, eps, state.locations));
  }

  void toggleLocation(LocationModel location) {
    final locs = List<LocationModel>.from(state.locations);

    if (isLocationFavorite(location)) {
      locs.removeWhere((l) => l.id == location.id);
      DBHelper.removeLocation(location.id);
    } else {
      locs.add(location);
      DBHelper.saveLocation(location.toJson());
    }

    emit(FavoritesInitial(state.characters, state.episodes, locs));
  }

  bool isCharacterFavorite(CharacterModel c) =>
      state.characters.any((ch) => ch.id == c.id);

  bool isEpisodeFavorite(EpisodeModel e) =>
      state.episodes.any((ep) => ep.id == e.id);

  bool isLocationFavorite(LocationModel l) =>
      state.locations.any((loc) => loc.id == l.id);

  List<dynamic> get allFavorites => [
    ...state.characters,
    ...state.episodes,
    ...state.locations,
  ];
}
