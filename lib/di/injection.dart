import 'package:flutter/foundation.dart';
import 'package:faker/faker.dart';
import 'package:get_it/get_it.dart';
import 'package:hive/hive.dart';
import 'package:path_provider/path_provider.dart';

import '../features/people/data/datasources/people_local_data_source.dart';
import '../features/people/data/repositories/people_repository_impl.dart';
import '../features/people/domain/repositories/people_repository.dart';
import '../features/people/domain/usecases/get_people_use_case.dart';
import '../features/people/presentation/bloc/clean_people_bloc.dart';
import '../features/profile/data/datasources/profile_local_data_source.dart';
import '../features/profile/data/datasources/profile_remote_data_source.dart';
import '../features/profile/data/models/profile_hive.dart';
import '../features/profile/data/models/profile_model.dart';
import '../features/profile/data/models/profile_model_hive_adapter.dart';
import '../features/profile/data/repositories/profile_repository_impl.dart';
import '../features/profile/domain/repositories/profile_repository.dart';
import '../features/profile/domain/usecases/clear_profile_use_case.dart';
import '../features/profile/domain/usecases/get_profile_use_case.dart';
import '../features/profile/domain/usecases/save_profile_use_case.dart';
import '../features/profile/presentation/bloc/profile_bloc.dart';

final getIt = GetIt.instance;

Future<void> configureDependencies() async {
  if (getIt.isRegistered<Faker>()) return;

  if (kIsWeb) {
    Hive.init('hive');
  } else {
    final dir = await getApplicationDocumentsDirectory();
    Hive.init(dir.path);
  }

  if (!Hive.isAdapterRegistered(ProfileModelAdapter.adapterTypeId)) {
    Hive.registerAdapter(ProfileModelAdapter());
  }
  final profileBox = await Hive.openBox<ProfileModel>(ProfileHive.boxName);

  getIt.registerLazySingleton<Faker>(Faker.new);
  getIt.registerSingleton<Box<ProfileModel>>(profileBox);

  getIt.registerLazySingleton<PeopleLocalDataSource>(
    () => PeopleLocalDataSource(faker: getIt<Faker>()),
  );

  getIt.registerLazySingleton<PeopleRepository>(
    () => PeopleRepositoryImpl(localDataSource: getIt<PeopleLocalDataSource>()),
  );

  getIt.registerLazySingleton<GetPeopleUseCase>(
    () => GetPeopleUseCase(repository: getIt<PeopleRepository>()),
  );

  getIt.registerFactory<CleanPeopleBloc>(
    () => CleanPeopleBloc(getPeople: getIt<GetPeopleUseCase>()),
  );

  getIt.registerLazySingleton<ProfileLocalDataSource>(
    () => ProfileLocalDataSource(box: getIt<Box<ProfileModel>>()),
  );
  getIt.registerLazySingleton<ProfileRemoteDataSource>(
    () => ProfileRemoteDataSource(faker: getIt<Faker>()),
  );
  getIt.registerLazySingleton<ProfileRepository>(
    () => ProfileRepositoryImpl(
      localDataSource: getIt<ProfileLocalDataSource>(),
      remoteDataSource: getIt<ProfileRemoteDataSource>(),
    ),
  );
  getIt.registerLazySingleton<GetProfileUseCase>(
    () => GetProfileUseCase(repository: getIt<ProfileRepository>()),
  );
  getIt.registerLazySingleton<SaveProfileUseCase>(
    () => SaveProfileUseCase(repository: getIt<ProfileRepository>()),
  );
  getIt.registerLazySingleton<ClearProfileUseCase>(
    () => ClearProfileUseCase(repository: getIt<ProfileRepository>()),
  );
  getIt.registerFactory<ProfileBloc>(
    () => ProfileBloc(
      getProfile: getIt<GetProfileUseCase>(),
      saveProfile: getIt<SaveProfileUseCase>(),
      clearProfile: getIt<ClearProfileUseCase>(),
    ),
  );
}
