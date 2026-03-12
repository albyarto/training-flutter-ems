import 'package:flutter/material.dart';

import 'app_routes.dart';
import '../features/people/presentation/pages/clean_people_detail_page.dart';
import '../features/people/presentation/pages/clean_people_page.dart';
import '../features/profile/presentation/pages/profile_page.dart';
import '../models/person_model.dart';
import '../screens/home_screen.dart';
import '../screens/person_detail_screen.dart';

abstract class AppRouter {
  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppRoutes.home:
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => const HomeScreen(),
        );
      case AppRoutes.personDetail:
        final person = settings.arguments as Person;
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => PersonDetailScreen(person: person),
        );
      case AppRoutes.cleanPeople:
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => const CleanPeoplePage(),
        );
      case AppRoutes.cleanPersonDetail:
        final args = settings.arguments as CleanPersonDetailArgs;
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => CleanPeopleDetailPage(person: args.person),
        );
      case AppRoutes.profile:
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => const ProfilePage(),
        );
      default:
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => Scaffold(
            appBar: AppBar(title: const Text('Not Found')),
            body: Center(child: Text('Route not found: ${settings.name}')),
          ),
        );
    }
  }
}
