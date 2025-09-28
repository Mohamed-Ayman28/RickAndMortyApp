import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:rickyy_morty/Models/characterModel.dart';
import 'package:rickyy_morty/Models/epsoideModel.dart';
import 'package:rickyy_morty/consts/Colors.dart';

class EpisodeDetails extends StatefulWidget {
  final EpisodeModel episode;
  const EpisodeDetails({Key? key, required this.episode}) : super(key: key);

  @override
  State<EpisodeDetails> createState() => _EpisodeDetailsState();
}

class _EpisodeDetailsState extends State<EpisodeDetails> {
  late Future<List<CharacterModel>> _charactersFuture;

  @override
  void initState() {
    super.initState();
    _charactersFuture = _fetchCharacters(widget.episode.characters);
  }

  Future<List<CharacterModel>> _fetchCharacters(List<String> urls) async {
    if (urls.isEmpty) return [];

    final ids = urls
        .map((u) {
          final parts = u.split('/');
          return parts.isNotEmpty ? parts.last : '';
        })
        .where((id) => id.isNotEmpty)
        .toSet()
        .toList();

    if (ids.isEmpty) return [];

    final idParam = ids.join(',');
    final uri = Uri.parse('https://rickandmortyapi.com/api/character/$idParam');

    final res = await http.get(uri);
    if (res.statusCode != 200) {
      throw Exception('Failed to load characters (${res.statusCode})');
    }

    final decoded = json.decode(res.body);

    final List<dynamic> dataList = decoded is List ? decoded : [decoded];

    return dataList
        .map((d) => CharacterModel.fromJson(d as Map<String, dynamic>))
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    final episode = widget.episode;

    return Scaffold(
      backgroundColor: AppColors.appBackground,
      appBar: AppBar(
        backgroundColor: AppColors.appBar,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          "Episode Details",
          style: TextStyle(color: Colors.white),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Play Button
            Container(
              width: 90,
              height: 90,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.green,
              ),
              child: const Icon(
                Icons.play_arrow,
                size: 50,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 16),

            // Episode Code
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: Colors.black.withOpacity(0.3),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                episode.episode,
                style: const TextStyle(
                  color: Colors.green,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(height: 12),

            // Title
            Text(
              episode.name,
              style: const TextStyle(
                fontSize: 22,
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),

            // Air Date
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.calendar_today, size: 16, color: Colors.grey),
                const SizedBox(width: 6),
                Text(
                  episode.airDate,
                  style: const TextStyle(color: Colors.grey, fontSize: 14),
                ),
              ],
            ),

            const SizedBox(height: 20),

            // Characters Section header (with count)
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "Characters in this episode (${episode.characters.length})",
                style: TextStyle(
                  color: Colors.white.withOpacity(0.9),
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(height: 12),

            // Characters list (fetched from API)
            FutureBuilder<List<CharacterModel>>(
              future: _charactersFuture,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                } else if (snapshot.hasError) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 12.0),
                    child: Text(
                      "Failed to load characters: ${snapshot.error}",
                      style: const TextStyle(color: Colors.red),
                    ),
                  );
                } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
                  return const Text(
                    "No characters found",
                    style: TextStyle(color: Colors.white),
                  );
                }

                final characters = snapshot.data!;

                return Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  children: characters
                      .map((c) => _characterCard(context, c))
                      .toList(),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _characterCard(BuildContext context, CharacterModel character) {
    return InkWell(
      onTap: () {
        ///
      },
      child: Container(
        width: 150,
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: AppColors.appBar,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CircleAvatar(
              radius: 30,
              backgroundImage: NetworkImage(character.image),
            ),
            const SizedBox(height: 8),
            Text(
              character.name,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 4),
            Text(character.species, style: const TextStyle(color: Colors.grey)),
            const SizedBox(height: 6),
            Row(
              children: [
                Icon(
                  Icons.circle,
                  size: 10,
                  color: character.status.toLowerCase() == 'alive'
                      ? Colors.green
                      : Colors.red,
                ),
                const SizedBox(width: 6),
                Text(
                  character.status,
                  style: const TextStyle(color: Colors.white70, fontSize: 12),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
