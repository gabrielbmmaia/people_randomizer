import 'package:people_randomizer/core/di/core_di.dart' show sl;
import 'package:people_randomizer/features/person/data/datasources/local/person_local_datasource.dart';
import 'package:people_randomizer/features/person/data/datasources/remote/person_remote_datasource.dart';
import 'package:people_randomizer/features/person/data/repositories/person_repository_impl.dart';
import 'package:people_randomizer/features/person/domain/repositories/person_repository.dart';
import 'package:people_randomizer/features/person/domain/usecases/get_all_persistent_people_usecase.dart';
import 'package:people_randomizer/features/person/presentation/cubits/home_cubit.dart';

import 'domain/usecases/fetch_and_save_new_person_usecase.dart';

class PersonDI {
  static void inject() {
    sl.registerLazySingleton<PersonLocalDatasource>(
      () => PersonLocalDatasourceImpl(isar: sl()),
    );
    sl.registerLazySingleton(() => PersonRemoteDatasource(sl()));
    sl.registerLazySingleton<PersonLocalDatasource>(
      () => PersonLocalDatasourceImpl(isar: sl()),
    );
    sl.registerLazySingleton<PersonRepository>(
      () => PersonRepositoryImpl(
        remoteDatasource: sl(),
        localDatasource: sl(),
        networkInfo: sl(),
        talker: sl(),
      ),
    );
    sl.registerFactory(() => FetchAndSaveNewPersonUseCase(repository: sl()));
    sl.registerFactory(() => GetAllPersistentPeopleUsecase(repository: sl()));
    sl.registerFactory(() => HomeCubit(fetchNewPersonUseCase: sl()));
  }
}
