import 'dart:math';
import 'package:flutter/material.dart';
import 'package:rickyy_morty/Models/characterModel.dart';
import 'package:rickyy_morty/consts/Colors.dart';
import 'package:rickyy_morty/helpers/apihelper.dart';
import 'package:rickyy_morty/screens/characters/characters_screen.dart';
import 'package:rickyy_morty/screens/episodes/episodes_screen.dart';
import 'package:rickyy_morty/screens/fav_screens.dart';
import 'package:rickyy_morty/screens/locations/locations_screen.dart';
import 'package:rickyy_morty/widgets/appbar.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  final List<Widget> _pages = [
    const HomePageContent(),
    const CharactersScreen(),
    const EpisodesScreen(),
    const LocationsScreen(),
    const BookMarksScreen(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(),
      body: _pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        backgroundColor: AppColors.appBar,
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        selectedItemColor: Colors.green,
        unselectedItemColor: Colors.grey,
        showUnselectedLabels: true,
        selectedLabelStyle: const TextStyle(
          color: Colors.green,
          fontWeight: FontWeight.bold,
        ),
        unselectedLabelStyle: const TextStyle(color: Colors.grey),
        items: [
          BottomNavigationBarItem(
            icon: Image.asset("assets/icons/home.png", height: 30),
            activeIcon: Image.asset("assets/icons/home.png", height: 30),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon: Image.asset("assets/icons/alien.png", height: 30),
            activeIcon: Image.asset("assets/icons/alien.png", height: 30),
            label: "Characters",
          ),
          BottomNavigationBarItem(
            icon: Image.asset("assets/icons/episode.png", height: 30),
            activeIcon: Image.asset("assets/icons/episode.png", height: 30),
            label: "Episodes",
          ),
          BottomNavigationBarItem(
            icon: Image.asset("assets/icons/world.png", height: 30),
            activeIcon: Image.asset("assets/icons/world.png", height: 30),
            label: "Locations",
          ),
          BottomNavigationBarItem(
            icon: Image.asset("assets/icons/favorits.png", height: 30),
            activeIcon: Image.asset("assets/icons/favorits.png", height: 30),
            label: "Favorites",
          ),
        ],
      ),
    );
  }
}

/// ✅ Extracted HomePage UI
class HomePageContent extends StatelessWidget {
  const HomePageContent({super.key});

  Future<CharacterModel> _fetchRandomCharacter() async {
    final characters = await ApiService.fetchCharacters();
    final randomIndex = Random().nextInt(characters.length);
    return characters[randomIndex];
  }

  void _showCharacterBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) {
        return FutureBuilder<CharacterModel>(
          future: _fetchRandomCharacter(),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(
                child: Padding(
                  padding: EdgeInsets.all(30),
                  child: CircularProgressIndicator(),
                ),
              );
            } else if (snapshot.hasError) {
              return _errorBox(snapshot.error.toString());
            } else if (!snapshot.hasData) {
              return _errorBox("No character found");
            }

            final character = snapshot.data!;
            return DraggableScrollableSheet(
              expand: false,
              initialChildSize: 0.6,
              minChildSize: 0.4,
              maxChildSize: 0.9,
              builder: (context, scrollController) {
                return Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: AppColors.appBackground,
                    borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(25),
                    ),
                  ),
                  child: SingleChildScrollView(
                    controller: scrollController,
                    child: Column(
                      children: [
                        Container(
                          height: 5,
                          width: 50,
                          margin: const EdgeInsets.only(bottom: 15),
                          decoration: BoxDecoration(
                            color: Colors.grey[600],
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(16),
                          child: Image.network(
                            character.image,
                            height: 200,
                            width: 200,
                            fit: BoxFit.cover,
                          ),
                        ),
                        const SizedBox(height: 16),
                        Text(
                          character.name,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          "Status: ${character.status}",
                          style: const TextStyle(
                            color: Colors.white70,
                            fontSize: 16,
                          ),
                        ),
                        Text(
                          "Species: ${character.species}",
                          style: const TextStyle(
                            color: Colors.white70,
                            fontSize: 16,
                          ),
                        ),
                        Text(
                          "Gender: ${character.gender}",
                          style: const TextStyle(
                            color: Colors.white70,
                            fontSize: 16,
                          ),
                        ),
                        const SizedBox(height: 20),
                        ElevatedButton.icon(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.selections,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          onPressed: () => Navigator.pop(context),
                          icon: const Icon(Icons.close, color: Colors.white),
                          label: const Text(
                            "Close",
                            style: TextStyle(color: Colors.white),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            );
          },
        );
      },
    );
  }

  Widget _errorBox(String text) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.appBackground,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(25)),
      ),
      child: Text(text, style: const TextStyle(color: Colors.red)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const Text(
            "Ricky & Morty",
            style: TextStyle(
              fontFamily: "RainCartoon",
              fontSize: 45,
              color: Color(0xff43A8B4),
            ),
          ),
          const SizedBox(height: 4),
          const Text(
            "Universe Explorer",
            style: TextStyle(color: Colors.white, fontSize: 20),
          ),
          Text(
            "Wubba Lubba Dub Dub! 🛸",
            style: TextStyle(color: AppColors.subTexts, fontSize: 15),
          ),
          const SizedBox(height: 20),

          /// 🔮 Random Character Button
          GestureDetector(
            onTap: () => _showCharacterBottomSheet(context),
            child: Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                color: AppColors.selections,
                shape: BoxShape.circle,
              ),
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: const [
                    Icon(Icons.repeat_rounded, color: Colors.white, size: 28),
                    SizedBox(height: 6),
                    Text(
                      "Random Portal",
                      style: TextStyle(color: Colors.white, fontSize: 12),
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 20),
          Text(
            "Tap to explore a random dimension!",
            style: TextStyle(color: AppColors.subTexts),
          ),
          const SizedBox(height: 30),
          Expanded(
            child: GridView.builder(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
                childAspectRatio: 0.5,
              ),
              itemCount: 3,
              itemBuilder: (context, index) {
                final items = [
                  {
                    "icon": Icons.play_arrow,
                    "title": "Episodes",
                    "count": "51",
                  },
                  {"icon": Icons.people, "title": "Characters", "count": "826"},
                  {"icon": Icons.public, "title": "Locations", "count": "108"},
                ];

                final item = items[index];

                return Card(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                  elevation: 3,
                  color: AppColors.appBar,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Icon(
                        item["icon"] as IconData,
                        color: Colors.green,
                        size: 32,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        item["title"] as String,
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      Text(
                        item["count"] as String,
                        style: TextStyle(color: AppColors.subTexts),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
