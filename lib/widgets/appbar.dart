import 'package:flutter/material.dart';
import 'package:rickyy_morty/consts/Colors.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  const CustomAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: AppColors.appBar,
      toolbarHeight: 80,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
      leading: Padding(
        padding: const EdgeInsets.only(left: 10),
        child: Image.asset("assets/images/ricky.png"),
      ),
      actions: [
        IconButton(
          onPressed: () {},
          icon: Icon(Icons.notifications_active, color: AppColors.icons),
        ),
        IconButton(
          onPressed: () {},
          icon: Icon(Icons.settings, color: AppColors.icons),
        ),
      ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(80);
}
