import 'package:dartz/dartz.dart';

import '../entities/profile_entity.dart';
import '../value_objects/profile_failure.dart';

abstract class ProfileRepository {
  Future<Either<ProfileFailure, ProfileEntity>> getProfile({
    bool forceRefresh = false,
  });

  Future<Either<ProfileFailure, ProfileEntity>> saveProfile(ProfileEntity profile);

  Future<Either<ProfileFailure, Unit>> clearProfile();
}

