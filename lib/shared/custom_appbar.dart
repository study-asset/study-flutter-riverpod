import 'package:flutter/material.dart';

class CustomAppbar extends StatelessWidget implements PreferredSizeWidget {
  const CustomAppbar({
    super.key,
    required this.title,
    this.titleSize = 20,
    this.centerTitle = false,
  });

  final String title;
  final double titleSize;
  final bool centerTitle;

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: Text(title, style: TextStyle(fontSize: titleSize)),
      centerTitle: centerTitle,
      backgroundColor: Colors.white,
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(1),
        child: Container(color: Color.fromRGBO(0, 0, 0, 0.1), height: 1),
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(50);
}
