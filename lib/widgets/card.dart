import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rickyy_morty/Models/characterModel.dart';
import 'package:rickyy_morty/consts/Colors.dart';
import 'package:rickyy_morty/controllers/cubit/favorites_cubit.dart';
import 'package:rickyy_morty/widgets/characterdetails.dart';

class CharacterCard extends StatelessWidget {
  final CharacterModel character;
  const CharacterCard({Key? key, required this.character}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => CustomCharacterDetails(character: character),
          ),
        );
      },
      child: Card(
        color: AppColors.appBar,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        clipBehavior: Clip.antiAlias,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Stack(
              children: [
                AspectRatio(
                  aspectRatio: 11 / 9,
                  child: ClipRRect(
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(20),
                      topRight: Radius.circular(20),
                    ),
                    child: Image.network(character.image, fit: BoxFit.cover),
                  ),
                ),
                Positioned(
                  top: 3,
                  right: 0,
                  child: BlocBuilder<FavoritesCubit, FavoritesState>(
                    builder: (context, state) {
                      final cubit = context.read<FavoritesCubit>();
                      final isFav = cubit.isCharacterFavorite(character);

                      return IconButton(
                        onPressed: () {
                          cubit.toggleCharacter(character);
                        },
                        icon: Icon(
                          isFav
                              ? Icons.favorite
                              : Icons.favorite_border_outlined,
                          color: isFav ? Colors.red : Colors.white,
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Text(
                character.name,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
            ),
            const SizedBox(height: 6),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.circle,
                  size: 12,
                  color: character.status == "Alive"
                      ? Colors.green
                      : Colors.red,
                ),
                const SizedBox(width: 6),
                Text(
                  character.status,
                  style: TextStyle(
                    color: character.status == "Alive"
                        ? Colors.green
                        : Colors.red,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 6),
            Text(
              character.species,
              style: TextStyle(color: AppColors.subTexts),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }
}
