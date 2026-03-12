import 'package:flutter/material.dart';

import '../app/app_routes.dart';
import 'basics_tab.dart';
import 'form_tab.dart';
import 'list_tab.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        drawer: Drawer(
          child: SafeArea(
            child: ListView(
              padding: EdgeInsets.zero,
              children: [
                const ListTile(
                  title: Text(
                    'Flutter Training',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text('Widget, routes, clean architecture'),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.home),
                  title: const Text('Home (Tabs)'),
                  onTap: () {
                    Navigator.pop(context);
                    Navigator.pushReplacementNamed(context, AppRoutes.home);
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.layers),
                  title: const Text('Clean Architecture Demo'),
                  subtitle: const Text('BLoC + usecase + repository'),
                  onTap: () {
                    Navigator.pop(context);
                    Navigator.pushNamed(context, AppRoutes.cleanPeople);
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.person),
                  title: const Text('Profile (Hive + BLoC)'),
                  subtitle: const Text('Local storage with Hive'),
                  onTap: () {
                    Navigator.pop(context);
                    Navigator.pushNamed(context, AppRoutes.profile);
                  },
                ),
              ],
            ),
          ),
        ),
        appBar: PreferredSize(
          preferredSize: const Size.fromHeight(100.0),
          child: AppBar(
            title: const Text('Flutter Demo'),
            bottom: const TabBar(
              tabs: [
                Tab(icon: Icon(Icons.widgets), text: 'Basics'),
                Tab(icon: Icon(Icons.list), text: 'Lists'),
                Tab(icon: Icon(Icons.edit_document), text: 'Form'),
              ],
            ),
          ),
        ),
        body: const TabBarView(
          children: [
            BasicsTab(),
            ListTab(),
            FormTab(),
          ],
        ),
      ),
    );
  }
}
