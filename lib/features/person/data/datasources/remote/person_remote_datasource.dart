import 'package:dio/dio.dart';
import 'package:people_randomizer/features/person/data/models/person_response/person_response.dart';
import 'package:retrofit/retrofit.dart';

part 'person_remote_datasource.g.dart';

@RestApi()
abstract class PersonRemoteDatasource {
  factory PersonRemoteDatasource(Dio dio, {String baseUrl}) =
      _PersonRemoteDatasource;

  @GET('/')
  Future<PersonResponse> fetchRandomPerson();
}
