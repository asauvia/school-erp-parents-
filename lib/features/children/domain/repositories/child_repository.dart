import 'package:dartz/dartz.dart';
import '../../../../core/error/failure.dart';
import '../entities/child.dart';

abstract class ChildRepository {
  Future<Either<Failure, List<Child>>> getChildren();
}
