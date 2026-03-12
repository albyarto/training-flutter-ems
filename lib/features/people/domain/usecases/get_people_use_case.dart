import 'package:dartz/dartz.dart';

import '../entities/person_entity.dart';
import '../repositories/people_repository.dart';
import '../value_objects/people_failure.dart';

class GetPeopleUseCase {
  final PeopleRepository repository;

  const GetPeopleUseCase({required this.repository});

  Future<Either<PeopleFailure, List<PersonEntity>>> call() {
    return repository.getPeople();
  }
}

