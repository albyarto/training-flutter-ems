import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../domain/entities/profile_entity.dart';

class ProfileSummaryCard extends StatelessWidget {
  final ProfileEntity? profile;

  const ProfileSummaryCard({super.key, required this.profile});

  @override
  Widget build(BuildContext context) {
    final p = profile;
    final colorScheme = Theme.of(context).colorScheme;

    if (p == null) {
      return Card(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Icon(Icons.info_outline, color: colorScheme.primary),
              const SizedBox(width: 12),
              const Expanded(
                child: Text('No profile in Hive yet. Tap refresh or save one.'),
              ),
            ],
          ),
        ),
      );
    }

    final updatedAt = DateFormat('dd MMM yyyy, HH:mm').format(p.updatedAt);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              p.name,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 4),
            Text(p.email),
            const SizedBox(height: 4),
            Text(p.phone),
            const SizedBox(height: 8),
            Text(
              'Updated: $updatedAt',
              style: const TextStyle(fontSize: 12, color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }
}

