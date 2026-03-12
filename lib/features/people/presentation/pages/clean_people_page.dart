import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

import '../../../../app/app_routes.dart';
import '../../../../di/injection.dart';
import '../../domain/entities/person_entity.dart';
import '../bloc/clean_people_bloc.dart';
import 'clean_people_detail_page.dart';

class CleanPeoplePage extends StatelessWidget {
  const CleanPeoplePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<CleanPeopleBloc>()..add(const CleanPeopleRequested()),
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Clean People (BLoC)'),
          actions: [
            IconButton(
              tooltip: 'Refresh (event)',
              onPressed: () => context
                  .read<CleanPeopleBloc>()
                  .add(const CleanPeopleRefreshed()),
              icon: const Icon(Icons.refresh),
            ),
          ],
        ),
        body: BlocBuilder<CleanPeopleBloc, CleanPeopleState>(
          builder: (context, state) {
            return switch (state) {
              CleanPeopleInitial() => const SizedBox.shrink(),
              CleanPeopleLoading(:final isRefreshing) => Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const CircularProgressIndicator(),
                      const SizedBox(height: 12),
                      Text(isRefreshing ? 'Refreshing...' : 'Loading...'),
                    ],
                  ),
                ),
              CleanPeopleLoaded(:final people) => _PeopleList(people: people),
              CleanPeopleFailure(:final failure) => _FailureView(
                  message: failure.message,
                ),
            };
          },
        ),
      ),
    );
  }
}

class _PeopleList extends StatelessWidget {
  final List<PersonEntity> people;

  const _PeopleList({required this.people});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemCount: people.length,
      separatorBuilder: (_, __) => const Divider(),
      itemBuilder: (context, index) {
        final person = people[index];
        final date = DateFormat('dd MMM yyyy').format(person.createdAt);

        return Card(
          child: ListTile(
            leading: CircleAvatar(backgroundImage: NetworkImage(person.avatarUrl)),
            title: Text(person.name),
            subtitle: Text('${person.email}\nJoined: $date'),
            isThreeLine: true,
            onTap: () {
              Navigator.pushNamed(
                context,
                AppRoutes.cleanPersonDetail,
                arguments: CleanPersonDetailArgs(person),
              );
            },
          ),
        );
      },
    );
  }
}

class _FailureView extends StatelessWidget {
  final String message;

  const _FailureView({required this.message});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              message,
              textAlign: TextAlign.center,
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () => context
                  .read<CleanPeopleBloc>()
                  .add(const CleanPeopleRequested()),
              child: const Text('Retry'),
            ),
          ],
        ),
      ),
    );
  }
}

