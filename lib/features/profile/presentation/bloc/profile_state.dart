part of 'profile_bloc.dart';

sealed class ProfileState extends Equatable {
  const ProfileState();

  ProfileEntity? get maybeProfile => switch (this) {
        ProfileLoaded(:final profile) => profile,
        ProfileSaving(:final previous) => previous,
        ProfileActionSuccess(:final profile) => profile,
        ProfileFailureState(:final previous) => previous?.maybeProfile,
        _ => null,
      };

  @override
  List<Object?> get props => [];
}

final class ProfileInitial extends ProfileState {
  const ProfileInitial();
}

final class ProfileLoading extends ProfileState {
  const ProfileLoading();
}

final class ProfileLoaded extends ProfileState {
  final ProfileEntity profile;

  const ProfileLoaded(this.profile);

  @override
  List<Object?> get props => [profile];
}

final class ProfileSaving extends ProfileState {
  final ProfileEntity? previous;

  const ProfileSaving({required this.previous});

  @override
  List<Object?> get props => [previous];
}

final class ProfileActionSuccess extends ProfileState {
  final String message;
  final ProfileEntity? profile;

  const ProfileActionSuccess({required this.message, this.profile});

  @override
  List<Object?> get props => [message, profile];
}

final class ProfileFailureState extends ProfileState {
  final ProfileFailure failure;
  final ProfileState? previous;

  const ProfileFailureState(this.failure, {this.previous});

  @override
  List<Object?> get props => [failure.message, previous];
}

