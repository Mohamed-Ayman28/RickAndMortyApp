import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rickyy_morty/Models/location_model.dart';
import 'package:rickyy_morty/consts/Colors.dart';
import 'package:rickyy_morty/controllers/cubit/favorites_cubit.dart';

class LocationCard extends StatelessWidget {
  final LocationModel location;
  const LocationCard({Key? key, required this.location}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      color: AppColors.appBar,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: ListTile(
        title: Text(
          location.name,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        subtitle: Text(
          "${location.type} • ${location.dimension}",
          style: const TextStyle(color: Colors.grey),
        ),
        trailing: BlocBuilder<FavoritesCubit, FavoritesState>(
          builder: (context, state) {
            final cubit = context.read<FavoritesCubit>();
            final isFav = cubit.isLocationFavorite(location);
            return IconButton(
              icon: Icon(isFav ? Icons.favorite : Icons.favorite_border),
              color: isFav ? Colors.red : Colors.white,
              onPressed: () => cubit.toggleLocation(location),
            );
          },
        ),
      ),
    );
  }
}
