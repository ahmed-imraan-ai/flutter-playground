import 'package:flutter/material.dart';
import 'package:learn_flutter/screens/about.dart';
import 'package:learn_flutter/screens/details.dart';
import 'package:learn_flutter/screens/home.dart';
import 'package:go_router/go_router.dart';

void main() {
  runApp(AppRoot());
}

class AppRoot extends StatelessWidget {
  AppRoot({super.key});
  // Declare routing information
  final _router = GoRouter(
    initialLocation: '/',
    routes: [
      // top-level route
      GoRoute(
        path: '/',
        builder: (context, state) => const HomeScreen(title: 'Learn Flutter'),
        routes: [
          GoRoute(
            path: 'detail',
            pageBuilder: (context, state) => const MaterialPage(
              fullscreenDialog: true,
              child: DetailsScreen(),
            ),
          ),
        ],
      ),
      GoRoute(path: '/about', builder: (context, state) => const AboutScreen()),
    ],
  );

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.blue,
          brightness: Brightness.dark,
        ),
        useMaterial3: false,
      ),
      routerConfig: _router,
    );
  }
}
