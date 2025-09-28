import 'package:flutter/material.dart';
import 'package:rickyy_morty/Models/location_model.dart';
import 'package:rickyy_morty/consts/Colors.dart';
import 'package:rickyy_morty/helpers/apihelper.dart';
import 'package:rickyy_morty/widgets/location_card.dart';

class LocationsScreen extends StatefulWidget {
  const LocationsScreen({super.key});

  @override
  State<LocationsScreen> createState() => _LocationsScreenState();
}

class _LocationsScreenState extends State<LocationsScreen> {
  late Future<List<LocationModel>> _locationFuture;

  @override
  void initState() {
    super.initState();
    _locationFuture = ApiService.fetchLocations();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.appBackground,
      body: FutureBuilder<List<LocationModel>>(
        future: _locationFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(
              child: Text(
                "Error: ${snapshot.error}",
                style: const TextStyle(color: Colors.red),
              ),
            );
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(
              child: Text(
                "No Locations found",
                style: TextStyle(color: Colors.white),
              ),
            );
          }

          final locations = snapshot.data!;

          return ListView.builder(
            padding: const EdgeInsets.all(8),
            itemCount: locations.length,
            itemBuilder: (context, index) {
              final location = locations[index];
              return LocationCard(location: location);
            },
          );
        },
      ),
    );
  }
}
