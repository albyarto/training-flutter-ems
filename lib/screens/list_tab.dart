import 'package:flutter/material.dart';
import 'package:faker/faker.dart' hide Person;
import 'package:intl/intl.dart';

import '../app/app_routes.dart';
import '../models/person_model.dart';

class ListTab extends StatefulWidget {
  const ListTab({super.key});

  @override
  State<ListTab> createState() => _ListTabState();
}

class _ListTabState extends State<ListTab> {
  final faker = Faker();
  late List<Person> _people;
  var _mode = _PeopleListMode.separated;

  @override
  void initState() {
    super.initState();
    // Generate dummy data using faker
    _people = List.generate(
      20,
      (index) => Person(
        id: faker.guid.guid(),
        name: faker.person.name(),
        email: faker.internet.email(),
        imageUrl:
            'https://picsum.photos/seed/${faker.guid.guid()}/100/100', // Unique placeholder images
        createdAt: faker.date.dateTime(minYear: 2020, maxYear: 2024),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
          child: Row(
            children: [
              const Expanded(
                child: Text(
                  'ListView demo (Builder/Separated)',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                ),
              ),
              IconButton(
                tooltip: 'Add random person',
                onPressed: () {
                  setState(() {
                    _people = [
                      Person(
                        id: faker.guid.guid(),
                        name: faker.person.name(),
                        email: faker.internet.email(),
                        imageUrl:
                            'https://picsum.photos/seed/${faker.guid.guid()}/100/100',
                        createdAt: faker.date
                            .dateTime(minYear: 2020, maxYear: 2024),
                      ),
                      ..._people,
                    ];
                  });
                },
                icon: const Icon(Icons.add),
              ),
              PopupMenuButton<_PeopleListMode>(
                initialValue: _mode,
                onSelected: (value) => setState(() => _mode = value),
                itemBuilder: (context) => const [
                  PopupMenuItem(
                    value: _PeopleListMode.separated,
                    child: Text('ListView.separated'),
                  ),
                  PopupMenuItem(
                    value: _PeopleListMode.builder,
                    child: Text('ListView.builder'),
                  ),
                ],
              ),
            ],
          ),
        ),
        const Divider(height: 1),
        Expanded(
          child: switch (_mode) {
            _PeopleListMode.separated => ListView.separated(
                padding: const EdgeInsets.all(16.0),
                itemCount: _people.length,
                separatorBuilder: (context, index) => const Divider(),
                itemBuilder: (context, index) =>
                    _PersonTile(person: _people[index]),
              ),
            _PeopleListMode.builder => ListView.builder(
                padding: const EdgeInsets.all(16.0),
                itemCount: _people.length,
                itemBuilder: (context, index) =>
                    _PersonTile(person: _people[index]),
              ),
          },
        ),
      ],
    );
  }
}

enum _PeopleListMode { separated, builder }

class _PersonTile extends StatelessWidget {
  final Person person;

  const _PersonTile({required this.person});

  @override
  Widget build(BuildContext context) {
    final formattedDate = DateFormat('dd MMM yyyy').format(person.createdAt);

    return Card(
      elevation: 2,
      margin: const EdgeInsets.only(bottom: 8.0),
      child: ListTile(
        contentPadding: const EdgeInsets.all(8.0),
        leading: CircleAvatar(
          radius: 25,
          backgroundImage: NetworkImage(person.imageUrl),
        ),
        title: Text(
          person.name,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(person.email),
            const SizedBox(height: 4),
            Text(
              'Joined: $formattedDate',
              style: const TextStyle(fontSize: 12, color: Colors.grey),
            ),
          ],
        ),
        onTap: () {
          person.sayHello();
          Navigator.pushNamed(
            context,
            AppRoutes.personDetail,
            arguments: person,
          );
        },
      ),
    );
  }
}
