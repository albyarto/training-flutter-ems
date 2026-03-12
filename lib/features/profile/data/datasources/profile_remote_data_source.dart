import 'package:faker/faker.dart';

import '../models/profile_model.dart';

class ProfileRemoteDataSource {
  final Faker faker;

  const ProfileRemoteDataSource({required this.faker});

  Future<ProfileModel> fetchProfile() async {
    await Future<void>.delayed(const Duration(milliseconds: 500));

    return ProfileModel.fromJson({
      'name': faker.person.name(),
      'email': faker.internet.email(),
      'phone': faker.phoneNumber.us(),
      'updatedAt': DateTime.now().toIso8601String(),
    });
  }
}

