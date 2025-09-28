import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart'; // for defaultTargetPlatform
import 'package:splash_view/source/presentation/pages/pages.dart';
import 'package:splash_view/source/presentation/presentation.dart';
import 'home_screen.dart'; // import your HomeScreen

class Splashscreen extends StatefulWidget {
  const Splashscreen({super.key});

  @override
  State<Splashscreen> createState() => _SplashscreenState();
}

class _SplashscreenState extends State<Splashscreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SplashView(
        bottomLoading: true,
        loadingIndicator: defaultTargetPlatform == TargetPlatform.iOS
            ? const LinearProgressIndicator(color: Colors.green)
            : const LinearProgressIndicator(color: Colors.deepPurple),
        duration: const Duration(seconds: 4),
        logo: Image.asset("assets/images/ricky.png"),
        title: const Text(
          "Ricky and Morty",
          style: TextStyle(fontFamily: "RainCartoon", fontSize: 40),
        ),
        done: Done(const HomeScreen()),
      ),
    );
  }
}
