import 'package:dio/dio.dart';
import 'package:people_randomizer/features/home/data/models/person_response/person_response.dart';
import 'package:retrofit/retrofit.dart';

part 'random_person_remote_datasource.g.dart';

@RestApi()
abstract class RandomPersonRemoteDatasource {
  factory RandomPersonRemoteDatasource(Dio dio, {String baseUrl}) =
      _RandomPersonRemoteDatasource;

  @GET('/')
  Future<PersonResponse> getRandomPerson();
}
