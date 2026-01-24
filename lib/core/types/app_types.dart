import 'package:multiple_result/multiple_result.dart';
import 'package:people_randomizer/core/errors/failures.dart';

typedef ResultFuture<T> = Future<Result<T, Failure>>;
