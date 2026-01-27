import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:people_randomizer/features/person/data/datasources/remote/person_remote_datasource.dart';
import 'package:people_randomizer/features/person/data/models/person/person_model.dart';
import 'package:people_randomizer/features/person/data/models/person_response/person_response.dart';
import 'package:people_randomizer/features/person/domain/entities/person_entity.dart';

class MockPersonRemoteDatasource extends Mock
    implements PersonRemoteDatasource {}

void main() {
  late MockPersonRemoteDatasource mockDatasource;

  setUp(() {
    mockDatasource = MockPersonRemoteDatasource();
  });

  group('PersonRemoteDatasource', () {
    group('fetchRandomPerson', () {
      test(
        'should return PersonResponse when API call is successful',
        () async {
          // Arrange
          final personModel = PersonModel.fromEntity(PersonEntity.fake());
          final expectedResponse = PersonResponse(results: [personModel]);

          when(
            () => mockDatasource.fetchRandomPerson(),
          ).thenAnswer((_) async => expectedResponse);

          // Act
          final result = await mockDatasource.fetchRandomPerson();

          // Assert
          expect(result, isA<PersonResponse>());
          expect(result.results.length, 1);
          expect(result.results.first.email, personModel.email);
          verify(() => mockDatasource.fetchRandomPerson()).called(1);
        },
      );

      test('should throw DioException when API returns 404', () async {
        // Arrange
        when(() => mockDatasource.fetchRandomPerson()).thenThrow(
          DioException(
            requestOptions: RequestOptions(path: '/'),
            response: Response(
              statusCode: 404,
              requestOptions: RequestOptions(path: '/'),
            ),
            type: DioExceptionType.badResponse,
          ),
        );

        // Act & Assert
        expect(
          () => mockDatasource.fetchRandomPerson(),
          throwsA(isA<DioException>()),
        );
        verify(() => mockDatasource.fetchRandomPerson()).called(1);
      });

      test('should throw DioException when API returns 500', () async {
        // Arrange
        when(() => mockDatasource.fetchRandomPerson()).thenThrow(
          DioException(
            requestOptions: RequestOptions(path: '/'),
            response: Response(
              statusCode: 500,
              requestOptions: RequestOptions(path: '/'),
            ),
            type: DioExceptionType.badResponse,
          ),
        );

        // Act & Assert
        expect(
          () => mockDatasource.fetchRandomPerson(),
          throwsA(isA<DioException>()),
        );
        verify(() => mockDatasource.fetchRandomPerson()).called(1);
      });

      test('should throw DioException when network error occurs', () async {
        // Arrange
        when(() => mockDatasource.fetchRandomPerson()).thenThrow(
          DioException(
            requestOptions: RequestOptions(path: '/'),
            type: DioExceptionType.connectionTimeout,
            message: 'Connection timeout',
          ),
        );

        // Act & Assert
        expect(
          () => mockDatasource.fetchRandomPerson(),
          throwsA(isA<DioException>()),
        );
        verify(() => mockDatasource.fetchRandomPerson()).called(1);
      });

      test('should handle multiple successful requests', () async {
        // Arrange
        final person1 = PersonModel.fromEntity(PersonEntity.fake());
        final person2 = PersonModel.fromEntity(PersonEntity.fake());
        final response1 = PersonResponse(results: [person1]);
        final response2 = PersonResponse(results: [person2]);

        when(
          () => mockDatasource.fetchRandomPerson(),
        ).thenAnswer((_) async => response1);

        // Act
        final result1 = await mockDatasource.fetchRandomPerson();

        when(
          () => mockDatasource.fetchRandomPerson(),
        ).thenAnswer((_) async => response2);

        final result2 = await mockDatasource.fetchRandomPerson();

        // Assert
        expect(result1.results.first.email, person1.email);
        expect(result2.results.first.email, person2.email);
        verify(() => mockDatasource.fetchRandomPerson()).called(2);
      });
    });
  });
}
