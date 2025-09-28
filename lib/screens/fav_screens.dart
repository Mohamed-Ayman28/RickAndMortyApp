import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rickyy_morty/controllers/cubit/favorites_cubit.dart';
import 'package:rickyy_morty/Models/characterModel.dart';
import 'package:rickyy_morty/Models/epsoideModel.dart';
import 'package:rickyy_morty/Models/location_model.dart';
import 'package:rickyy_morty/consts/Colors.dart';

class BookMarksScreen extends StatelessWidget {
  const BookMarksScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<FavoritesCubit>();

    return Scaffold(
      backgroundColor: AppColors.appBackground,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: const [
                Icon(Icons.favorite, color: Colors.red, size: 35),
                SizedBox(width: 8),
                Text(
                  "Favorites",
                  style: TextStyle(
                    color: Color(0xff43A8B4),
                    fontSize: 35,
                    fontFamily: "RainCartoon",
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),

          // List
          Expanded(
            child: BlocBuilder<FavoritesCubit, FavoritesState>(
              builder: (context, state) {
                if (state is FavoritesInitial &&
                    state.characters.isEmpty &&
                    state.episodes.isEmpty &&
                    state.locations.isEmpty) {
                  cubit.loadFromDB();
                }

                final all = cubit.allFavorites;

                if (all.isEmpty) {
                  return const Center(
                    child: Text(
                      "No favorites yet",
                      style: TextStyle(color: Colors.white, fontSize: 16),
                    ),
                  );
                }

                return ListView.builder(
                  itemCount: all.length,
                  itemBuilder: (context, index) {
                    final item = all[index];

                    // Character
                    if (item is CharacterModel) {
                      return ListTile(
                        leading: CircleAvatar(
                          backgroundImage: NetworkImage(item.image),
                        ),
                        title: Text(
                          item.name,
                          style: const TextStyle(color: Colors.white),
                        ),
                        subtitle: Text(
                          "${item.status} • ${item.species} • ${item.gender}",
                          style: const TextStyle(color: Colors.grey),
                        ),
                        trailing: IconButton(
                          icon: const Icon(
                            Icons.remove_circle_outline,
                            color: Colors.white,
                          ),
                          onPressed: () => cubit.toggleCharacter(item),
                        ),
                      );
                    }

                    // Episode
                    if (item is EpisodeModel) {
                      return ListTile(
                        leading: const Icon(Icons.movie, color: Colors.white),
                        title: Text(
                          item.name,
                          style: const TextStyle(color: Colors.white),
                        ),
                        subtitle: Text(
                          "${item.episode} • ${item.airDate}",
                          style: const TextStyle(color: Colors.grey),
                        ),
                        trailing: IconButton(
                          icon: const Icon(
                            Icons.remove_circle_outline,
                            color: Colors.white,
                          ),
                          onPressed: () => cubit.toggleEpisode(item),
                        ),
                      );
                    }

                    // Location
                    if (item is LocationModel) {
                      return ListTile(
                        leading: const Icon(
                          Icons.location_on,
                          color: Colors.white,
                        ),
                        title: Text(
                          item.name,
                          style: const TextStyle(color: Colors.white),
                        ),
                        subtitle: Text(
                          "${item.type} • ${item.dimension}"
                          "${item.residents != null ? " • ${item.residents!.length} residents" : ""}",
                          style: const TextStyle(color: Colors.grey),
                        ),
                        trailing: IconButton(
                          icon: const Icon(
                            Icons.remove_circle_outline,
                            color: Colors.white,
                          ),
                          onPressed: () => cubit.toggleLocation(item),
                        ),
                      );
                    }

                    return const SizedBox.shrink();
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
