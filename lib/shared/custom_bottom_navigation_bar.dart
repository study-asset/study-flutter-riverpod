import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class CustomBottomNavigationBar extends StatelessWidget {
  const CustomBottomNavigationBar({super.key, required this.state});

  final GoRouterState state;

  static const paths = ['/name', '/count', '/delay'];

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      onTap: (index) => onTap(context, index),
      currentIndex: locationToIndex(),
      items: [
        BottomNavigationBarItem(icon: Icon(Icons.person), label: "Name"),
        BottomNavigationBarItem(icon: Icon(Icons.numbers), label: "Count"),
        BottomNavigationBarItem(icon: Icon(Icons.timer), label: "Delay"),
      ],
    );
  }

  void onTap(BuildContext context, int index) {
    context.go(paths[index]);
  }

  int locationToIndex() {
    if(state.matchedLocation.startsWith("/name")) return 0;
    if(state.matchedLocation.startsWith("/count")) return 1;
    return 2;
  }
}
