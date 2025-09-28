import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rickyy_morty/Models/epsoideModel.dart';
import 'package:rickyy_morty/consts/Colors.dart';
import 'package:rickyy_morty/controllers/cubit/favorites_cubit.dart';

import 'package:rickyy_morty/screens/episodes/episode_details.dart';

class EpisodeCard extends StatelessWidget {
  final EpisodeModel episode;
  const EpisodeCard({Key? key, required this.episode}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      color: AppColors.appBar,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        title: Row(
          children: [
            const Icon(Icons.play_arrow, color: Colors.green),
            const SizedBox(width: 8),
            Text(
              episode.name,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        subtitle: Text(
          "${episode.episode} • ${episode.airDate}",
          style: const TextStyle(color: Colors.grey),
        ),
        trailing: BlocBuilder<FavoritesCubit, FavoritesState>(
          builder: (context, state) {
            final cubit = context.read<FavoritesCubit>();
            final isFav = cubit.isEpisodeFavorite(episode);
            return IconButton(
              icon: Icon(isFav ? Icons.favorite : Icons.favorite_border),
              color: isFav ? Colors.red : Colors.white,
              onPressed: () => cubit.toggleEpisode(episode),
            );
          },
        ),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => EpisodeDetails(episode: episode)),
          );
        },
      ),
    );
  }
}
