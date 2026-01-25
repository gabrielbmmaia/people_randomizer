import 'package:people_randomizer/core/di/core_di.dart' show sl;
import 'package:people_randomizer/features/person/data/datasources/person_remote_datasource.dart';
import 'package:people_randomizer/features/person/data/repositories/person_repository_impl.dart';
import 'package:people_randomizer/features/person/domain/repositories/person_repository.dart';
import 'package:people_randomizer/features/person/presentation/cubits/home_cubit.dart';

import 'domain/usecases/fetch_new_person_usecase.dart';

class PersonDI {
  static void inject() {
    sl.registerLazySingleton(() => PersonRemoteDatasource(sl()));
    sl.registerLazySingleton<PersonRepository>(
      () => PersonRepositoryImpl(
        remoteDatasource: sl(),
        networkInfo: sl(),
        talker: sl(),
      ),
    );
    sl.registerLazySingleton(() => FetchNewPersonUseCase(repository: sl()));
    sl.registerFactory(() => HomeCubit(fetchNewPersonUseCase: sl()));
  }
}
