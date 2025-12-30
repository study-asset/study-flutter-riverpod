import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

// Screens
import 'package:study_flutter_riverpod/screens/count_screen.dart';
import 'package:study_flutter_riverpod/screens/delay_screen.dart';
import 'package:study_flutter_riverpod/screens/name_screen.dart';

// Widgets
import 'package:study_flutter_riverpod/shared/custom_bottom_navigation_bar.dart';

class Paths {
  static const name = "/name";
  static const count = "/count";
  static const delay = "/delay";
}

class CustomRouter {
  static final GoRouter config = GoRouter(
    initialLocation: Paths.name,
    routes: [
      ShellRoute(
        builder: (context, state, child) => Scaffold(
          body: child,
          bottomNavigationBar: CustomBottomNavigationBar(state: state),
        ),
        routes: [
          GoRoute(path: Paths.name, builder: (context, state) => NameScreen()),
          GoRoute(
            path: Paths.count,
            builder: (context, state) => CountScreen(),
          ),
          GoRoute(
            path: Paths.delay,
            builder: (context, state) => DelayScreen(),
          ),
        ],
      ),
    ],
  );
}
