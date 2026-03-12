part of 'clean_people_bloc.dart';

sealed class CleanPeopleState extends Equatable {
  const CleanPeopleState();

  @override
  List<Object?> get props => [];
}

final class CleanPeopleInitial extends CleanPeopleState {
  const CleanPeopleInitial();
}

final class CleanPeopleLoading extends CleanPeopleState {
  final bool isRefreshing;

  const CleanPeopleLoading({this.isRefreshing = false});

  @override
  List<Object?> get props => [isRefreshing];
}

final class CleanPeopleLoaded extends CleanPeopleState {
  final List<PersonEntity> people;

  const CleanPeopleLoaded(this.people);

  @override
  List<Object?> get props => [people];
}

final class CleanPeopleFailure extends CleanPeopleState {
  final PeopleFailure failure;
  final CleanPeopleState? previous;

  const CleanPeopleFailure(this.failure, {this.previous});

  @override
  List<Object?> get props => [failure, previous];
}

