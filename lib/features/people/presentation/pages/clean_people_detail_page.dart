import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../domain/entities/person_entity.dart';

class CleanPersonDetailArgs {
  final PersonEntity person;

  const CleanPersonDetailArgs(this.person);
}

class CleanPeopleDetailPage extends StatelessWidget {
  final PersonEntity person;

  const CleanPeopleDetailPage({super.key, required this.person});

  @override
  Widget build(BuildContext context) {
    final createdAt = DateFormat('dd MMM yyyy, HH:mm').format(person.createdAt);

    return Scaffold(
      appBar: AppBar(title: const Text('Detail (Entity)')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 32,
                      backgroundImage: NetworkImage(person.avatarUrl),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            person.name,
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(person.email),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('ID: ${person.id}'),
                    const SizedBox(height: 8),
                    Text('Created at: $createdAt'),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

