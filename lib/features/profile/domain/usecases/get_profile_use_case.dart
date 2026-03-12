import 'package:dartz/dartz.dart';

import '../entities/profile_entity.dart';
import '../repositories/profile_repository.dart';
import '../value_objects/profile_failure.dart';

class GetProfileUseCase {
  final ProfileRepository repository;

  const GetProfileUseCase({required this.repository});

  Future<Either<ProfileFailure, ProfileEntity>> call({
    bool forceRefresh = false,
  }) {
    return repository.getProfile(forceRefresh: forceRefresh);
  }
}

