import 'package:dartz/dartz.dart';
import '../../../../core/error/failure.dart';
import '../../../../core/usecases/usecase.dart';
import '../../../auth/domain/entities/auth_user.dart';
import '../repositories/profile_repository.dart';

class UpdateProfile implements UseCase<AuthUser, String> {
  final ProfileRepository repository;

  UpdateProfile(this.repository);

  @override
  Future<Either<Failure, AuthUser>> call(String address) async {
    return await repository.updateAddress(address);
  }
}
