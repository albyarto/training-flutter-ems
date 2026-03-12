import 'package:dartz/dartz.dart';

import '../../domain/entities/profile_entity.dart';
import '../../domain/repositories/profile_repository.dart';
import '../../domain/value_objects/profile_failure.dart';
import '../datasources/profile_local_data_source.dart';
import '../datasources/profile_remote_data_source.dart';
import '../models/profile_model.dart';

class ProfileRepositoryImpl implements ProfileRepository {
  final ProfileLocalDataSource localDataSource;
  final ProfileRemoteDataSource remoteDataSource;

  const ProfileRepositoryImpl({
    required this.localDataSource,
    required this.remoteDataSource,
  });

  @override
  Future<Either<ProfileFailure, ProfileEntity>> getProfile({
    bool forceRefresh = false,
  }) async {
    try {
      if (!forceRefresh) {
        final cached = localDataSource.getProfile();
        if (cached != null) return Right(cached);
      }

      final remote = await remoteDataSource.fetchProfile();
      await localDataSource.saveProfile(remote);
      return Right(remote);
    } catch (e) {
      return Left(ProfileFailure('Failed to load profile: $e'));
    }
  }

  @override
  Future<Either<ProfileFailure, ProfileEntity>> saveProfile(
    ProfileEntity profile,
  ) async {
    try {
      final model = ProfileModel(
        name: profile.name,
        email: profile.email,
        phone: profile.phone,
        updatedAt: profile.updatedAt,
      );
      final saved = await localDataSource.saveProfile(model);
      return Right(saved);
    } catch (e) {
      return Left(ProfileFailure('Failed to save profile: $e'));
    }
  }

  @override
  Future<Either<ProfileFailure, Unit>> clearProfile() async {
    try {
      await localDataSource.clearProfile();
      return const Right(unit);
    } catch (e) {
      return Left(ProfileFailure('Failed to clear profile: $e'));
    }
  }
}

