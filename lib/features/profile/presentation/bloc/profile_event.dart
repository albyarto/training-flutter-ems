part of 'profile_bloc.dart';

sealed class ProfileEvent extends Equatable {
  const ProfileEvent();

  @override
  List<Object?> get props => [];
}

final class ProfileStarted extends ProfileEvent {
  const ProfileStarted();
}

final class ProfileRefreshRequested extends ProfileEvent {
  const ProfileRefreshRequested();
}

final class ProfileSaveRequested extends ProfileEvent {
  final String name;
  final String email;
  final String phone;

  const ProfileSaveRequested({
    required this.name,
    required this.email,
    required this.phone,
  });

  @override
  List<Object?> get props => [name, email, phone];
}

final class ProfileClearRequested extends ProfileEvent {
  const ProfileClearRequested();
}

