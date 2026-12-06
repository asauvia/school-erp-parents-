import 'dart:convert';
import 'package:dartz/dartz.dart';
import '../../../../core/error/failure.dart';
import '../../../../core/error/error_mapper.dart';
import '../../../../core/constants/storage_keys.dart';
import '../../../../core/storage/local_storage.dart';
import '../../../auth/domain/entities/auth_user.dart';
import '../../../auth/data/models/auth_user_model.dart';
import '../../domain/repositories/profile_repository.dart';

class ProfileRepositoryImpl implements ProfileRepository {
  final LocalStorage localStorage;

  ProfileRepositoryImpl({required this.localStorage});

  @override
  Future<Either<Failure, AuthUser>> updateAddress(String address) async {
    try {
      final userJson = localStorage.getString(StorageKeys.currentUser);
      if (userJson != null) {
        final currentMap = Map<String, dynamic>.from(json.decode(userJson) as Map);
        currentMap['address'] = address;
        final updatedModel = AuthUserModel.fromJson(currentMap);
        await localStorage.setString(StorageKeys.currentUser, json.encode(updatedModel.toJson()));
        return Right(updatedModel);
      }
      return const Left(CacheFailure('No user cached'));
    } catch (error) {
      return Left(ErrorMapper.mapToFailure(error));
    }
  }
}
