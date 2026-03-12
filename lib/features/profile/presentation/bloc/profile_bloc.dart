import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import '../../domain/entities/profile_entity.dart';
import '../../domain/usecases/clear_profile_use_case.dart';
import '../../domain/usecases/get_profile_use_case.dart';
import '../../domain/usecases/save_profile_use_case.dart';
import '../../domain/value_objects/profile_failure.dart';

part 'profile_event.dart';
part 'profile_state.dart';

class ProfileBloc extends Bloc<ProfileEvent, ProfileState> {
  final GetProfileUseCase getProfile;
  final SaveProfileUseCase saveProfile;
  final ClearProfileUseCase clearProfile;

  ProfileBloc({
    required this.getProfile,
    required this.saveProfile,
    required this.clearProfile,
  }) : super(const ProfileInitial()) {
    on<ProfileStarted>(_onStarted);
    on<ProfileRefreshRequested>(_onRefresh);
    on<ProfileSaveRequested>(_onSave);
    on<ProfileClearRequested>(_onClear);
  }

  Future<void> _onStarted(ProfileStarted event, Emitter<ProfileState> emit) async {
    emit(const ProfileLoading());
    final result = await getProfile(forceRefresh: false);
    result.fold(
      (failure) => emit(ProfileFailureState(failure)),
      (profile) => emit(ProfileLoaded(profile)),
    );
  }

  Future<void> _onRefresh(
    ProfileRefreshRequested event,
    Emitter<ProfileState> emit,
  ) async {
    emit(const ProfileLoading());
    final result = await getProfile(forceRefresh: true);
    result.fold(
      (failure) => emit(ProfileFailureState(failure)),
      (profile) => emit(ProfileLoaded(profile)),
    );
  }

  Future<void> _onSave(ProfileSaveRequested event, Emitter<ProfileState> emit) async {
    final now = DateTime.now();
    final entity = ProfileEntity(
      name: event.name,
      email: event.email,
      phone: event.phone,
      updatedAt: now,
    );

    emit(ProfileSaving(previous: state.maybeProfile));
    final result = await saveProfile(entity);
    result.fold(
      (failure) => emit(ProfileFailureState(failure, previous: state)),
      (profile) async {
        emit(ProfileActionSuccess(message: 'Profile saved', profile: profile));
        emit(ProfileLoaded(profile));
      },
    );
  }

  Future<void> _onClear(ProfileClearRequested event, Emitter<ProfileState> emit) async {
    emit(ProfileSaving(previous: state.maybeProfile));
    final result = await clearProfile();
    result.fold(
      (failure) => emit(ProfileFailureState(failure, previous: state)),
      (_) async {
        emit(const ProfileActionSuccess(message: 'Profile cleared'));
        emit(const ProfileInitial());
      },
    );
  }
}
