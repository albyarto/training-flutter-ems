part of 'clean_people_bloc.dart';

sealed class CleanPeopleEvent extends Equatable {
  const CleanPeopleEvent();

  @override
  List<Object?> get props => [];
}

final class CleanPeopleRequested extends CleanPeopleEvent {
  const CleanPeopleRequested();
}

final class CleanPeopleRefreshed extends CleanPeopleEvent {
  const CleanPeopleRefreshed();
}

