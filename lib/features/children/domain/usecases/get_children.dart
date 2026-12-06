import 'package:dartz/dartz.dart';
import '../../../../core/error/failure.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/child.dart';
import '../repositories/child_repository.dart';

class GetChildren implements UseCase<List<Child>, NoParams> {
  final ChildRepository repository;

  GetChildren(this.repository);

  @override
  Future<Either<Failure, List<Child>>> call(NoParams params) async {
    return await repository.getChildren();
  }
}
