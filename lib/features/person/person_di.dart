import 'package:people_randomizer/core/di/core_di.dart' show sl;
import 'package:people_randomizer/features/person/data/datasources/local/person_local_datasource.dart';
import 'package:people_randomizer/features/person/data/datasources/remote/person_remote_datasource.dart';
import 'package:people_randomizer/features/person/data/repositories/person_repository_impl.dart';
import 'package:people_randomizer/features/person/domain/repositories/person_repository.dart';
import 'package:people_randomizer/features/person/domain/usecases/delete_all_people_usecase.dart';
import 'package:people_randomizer/features/person/domain/usecases/delete_persistent_person_usecase.dart';
import 'package:people_randomizer/features/person/domain/usecases/save_person_usecase.dart';
import 'package:people_randomizer/features/person/domain/usecases/watch_persistent_people_usecase.dart';
import 'package:people_randomizer/features/person/domain/usecases/watch_person_exists_usecase.dart';
import 'package:people_randomizer/features/person/presentation/cubits/details/details_cubit.dart';
import 'package:people_randomizer/features/person/presentation/cubits/home/home_cubit.dart';
import 'package:people_randomizer/features/person/presentation/cubits/persistent/persistent_cubit.dart';

import 'domain/usecases/fetch_and_save_new_person_usecase.dart';

class PersonDI {
  static void inject() {
    sl.registerLazySingleton<PersonLocalDatasource>(
      () => PersonLocalDatasourceImpl(isar: sl()),
    );
    sl.registerLazySingleton(() => PersonRemoteDatasource(sl()));
    sl.registerLazySingleton<PersonRepository>(
      () => PersonRepositoryImpl(
        remoteDatasource: sl(),
        localDatasource: sl(),
        networkInfo: sl(),
        talker: sl(),
      ),
    );
    // UseCases
    sl.registerFactory(() => FetchAndSaveNewPersonUseCase(repository: sl()));
    sl.registerFactory(() => WatchPersistentPeopleUseCase(repository: sl()));
    sl.registerFactory(() => WatchPersonExistsUseCase(repository: sl()));
    sl.registerFactory(() => DeletePersistentPersonUseCase(repository: sl()));
    sl.registerFactory(() => DeleteAllPeopleUseCase(repository: sl()));
    sl.registerFactory(() => SavePersonUseCase(repository: sl()));

    // Cubits
    sl.registerFactory(
      () => HomeCubit(
        fetchAndSaveNewPersonUseCase: sl(),
        watchPersistentPeopleUseCase: sl(),
      ),
    );
    sl.registerFactory(
      () => PersistentCubit(
        watchUseCase: sl(),
        deleteUseCase: sl(),
        deleteAllUseCase: sl(),
      ),
    );
    sl.registerFactory(
      () => DetailsCubit(
        deleteUseCase: sl(),
        watchPersonExistsUseCase: sl(),
        savePersonUseCase: sl(),
      ),
    );
  }
}
