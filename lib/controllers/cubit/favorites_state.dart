part of 'favorites_cubit.dart';

@immutable
class FavoritesState {
  final List<CharacterModel> characters;
  final List<EpisodeModel> episodes;
  final List<LocationModel> locations;

  const FavoritesState(this.characters, this.episodes, this.locations);
}

class FavoritesInitial extends FavoritesState {
  FavoritesInitial(
    List<CharacterModel> characters,
    List<EpisodeModel> episodes,
    List<LocationModel> locations,
  ) : super(characters, episodes, locations);
}
