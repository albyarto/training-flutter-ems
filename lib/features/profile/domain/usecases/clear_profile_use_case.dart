import 'package:dartz/dartz.dart';

import '../repositories/profile_repository.dart';
import '../value_objects/profile_failure.dart';

class ClearProfileUseCase {
  final ProfileRepository repository;

  const ClearProfileUseCase({required this.repository});

  Future<Either<ProfileFailure, Unit>> call() {
    return repository.clearProfile();
  }
}

