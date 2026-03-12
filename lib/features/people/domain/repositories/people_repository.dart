import 'package:dartz/dartz.dart';

import '../entities/person_entity.dart';
import '../value_objects/people_failure.dart';

abstract class PeopleRepository {
  Future<Either<PeopleFailure, List<PersonEntity>>> getPeople();
}

