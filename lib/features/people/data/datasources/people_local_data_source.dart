import 'package:faker/faker.dart';

import '../models/person_model.dart';

class PeopleLocalDataSource {
  final Faker faker;

  const PeopleLocalDataSource({required this.faker});

  Future<List<PersonModel>> getPeople() async {
    await Future<void>.delayed(const Duration(milliseconds: 400));

    return List.generate(
      15,
      (_) => PersonModel(
        id: faker.guid.guid(),
        name: faker.person.name(),
        email: faker.internet.email(),
        avatarUrl: 'https://picsum.photos/seed/${faker.guid.guid()}/100/100',
        createdAt: faker.date.dateTime(minYear: 2020, maxYear: 2024),
      ),
    );
  }
}

