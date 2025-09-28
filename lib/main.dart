import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rickyy_morty/consts/Colors.dart';
import 'package:rickyy_morty/controllers/cubit/favorites_cubit.dart';
import 'package:rickyy_morty/helpers/DB_helper.dart';
import 'package:rickyy_morty/screens/splashscreen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await DBHelper.init();

  runApp(
    BlocProvider(
      create: (_) => FavoritesCubit()..loadFromDB(),
      child: const RickyMortonApp(),
    ),
  );
}

class RickyMortonApp extends StatelessWidget {
  const RickyMortonApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: AppColors.appBackground,
        appBarTheme: AppBarTheme(backgroundColor: AppColors.appBar),
      ),
      home: const Splashscreen(),
    );
  }
}
