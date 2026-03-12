import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import '../../domain/entities/person_entity.dart';
import '../../domain/usecases/get_people_use_case.dart';
import '../../domain/value_objects/people_failure.dart';

part 'clean_people_event.dart';
part 'clean_people_state.dart';

class CleanPeopleBloc extends Bloc<CleanPeopleEvent, CleanPeopleState> {
  final GetPeopleUseCase getPeople;

  CleanPeopleBloc({required this.getPeople})
      : super(const CleanPeopleInitial()) {
    on<CleanPeopleRequested>(_onRequested);
    on<CleanPeopleRefreshed>(_onRefreshed);
  }

  Future<void> _onRequested(
    CleanPeopleRequested event,
    Emitter<CleanPeopleState> emit,
  ) async {
    emit(const CleanPeopleLoading());
    final result = await getPeople();
    result.fold(
      (failure) => emit(CleanPeopleFailure(failure)),
      (people) => emit(CleanPeopleLoaded(people)),
    );
  }

  Future<void> _onRefreshed(
    CleanPeopleRefreshed event,
    Emitter<CleanPeopleState> emit,
  ) async {
    final previous = state;
    emit(const CleanPeopleLoading(isRefreshing: true));
    final result = await getPeople();
    result.fold(
      (failure) => emit(CleanPeopleFailure(failure, previous: previous)),
      (people) => emit(CleanPeopleLoaded(people)),
    );
  }
}

