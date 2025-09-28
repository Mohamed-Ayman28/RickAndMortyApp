import 'package:flutter/material.dart';
import 'package:rickyy_morty/Models/characterModel.dart';
import 'package:rickyy_morty/consts/Colors.dart';

class CustomCharacterDetails extends StatelessWidget {
  const CustomCharacterDetails({super.key, required this.character});

  final CharacterModel character;

  Widget buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            label,
            style: TextStyle(
              color: AppColors.subTexts,
              fontSize: 18,
              fontWeight: FontWeight.w500,
            ),
          ),
          SizedBox(width: 10),
          Text(
            value,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.w400,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.appBackground,
      appBar: AppBar(
        backgroundColor: AppColors.appBar,
        elevation: 0,
        title: Text(
          character.name ?? "Character Details",
          style: const TextStyle(color: Colors.white),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 20),

            // Character Image
            CircleAvatar(
              radius: 100,
              backgroundImage: NetworkImage(character.image ?? ""),
            ),
            const SizedBox(height: 16),

            // Name
            Text(
              character.name ?? "Unknown",
              style: const TextStyle(
                color: Colors.white,
                fontSize: 30,
                fontWeight: FontWeight.bold,
              ),
            ),

            // Status
            Text(
              "Status: ${character.status ?? "Unknown"}",
              style: TextStyle(color: AppColors.subTexts, fontSize: 18),
            ),
            const SizedBox(height: 20),

            // Details Title
            const Text(
              "Details",
              style: TextStyle(
                color: Color(0xff43A8B4),
                fontFamily: "RainCartoon",
                fontSize: 30,
              ),
            ),
            const SizedBox(height: 10),

            // Info Rows
            buildInfoRow("Species :", character.species ?? "Unknown"),
            buildInfoRow("Gender :", character.gender ?? "Unknown"),
            buildInfoRow("Origin :", character.origin?.name ?? "Unknown"),
            buildInfoRow("Location :", character.location?.name ?? "Unknown"),

            const SizedBox(height: 20),

            // Episodes count
            const Text(
              "Episodes",
              style: TextStyle(
                color: Color(0xff43A8B4),
                fontFamily: "RainCartoon",
                fontSize: 30,
              ),
            ),
            Text(
              "Appears in ${character.episode?.length ?? 0} episodes",
              style: const TextStyle(color: Colors.white, fontSize: 18),
            ),
          ],
        ),
      ),
    );
  }
}
