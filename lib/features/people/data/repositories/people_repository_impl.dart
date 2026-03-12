import 'package:dartz/dartz.dart';

import '../../domain/entities/person_entity.dart';
import '../../domain/repositories/people_repository.dart';
import '../../domain/value_objects/people_failure.dart';
import '../datasources/people_local_data_source.dart';

class PeopleRepositoryImpl implements PeopleRepository {
  final PeopleLocalDataSource localDataSource;

  const PeopleRepositoryImpl({required this.localDataSource});

  @override
  Future<Either<PeopleFailure, List<PersonEntity>>> getPeople() async {
    try {
      final people = await localDataSource.getPeople();
      return Right(people);
    } catch (e) {
      return Left(PeopleFailure('Failed to load people: $e'));
    }
  }
}

