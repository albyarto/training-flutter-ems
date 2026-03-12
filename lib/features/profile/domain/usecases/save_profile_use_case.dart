import 'package:dartz/dartz.dart';

import '../entities/profile_entity.dart';
import '../repositories/profile_repository.dart';
import '../value_objects/profile_failure.dart';

class SaveProfileUseCase {
  final ProfileRepository repository;

  const SaveProfileUseCase({required this.repository});

  Future<Either<ProfileFailure, ProfileEntity>> call(ProfileEntity profile) {
    return repository.saveProfile(profile);
  }
}

