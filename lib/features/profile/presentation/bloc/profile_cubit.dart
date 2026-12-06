import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../../auth/domain/entities/auth_user.dart';
import '../../domain/usecases/update_profile.dart';

part 'profile_state.dart';

class ProfileCubit extends Cubit<ProfileState> {
  final UpdateProfile updateProfileUseCase;

  ProfileCubit({required this.updateProfileUseCase}) : super(ProfileInitial());

  Future<void> updateAddress(String address, {required void Function(AuthUser user) onSuccess}) async {
    emit(ProfileUpdating());
    final result = await updateProfileUseCase(address);
    result.fold(
      (failure) => emit(ProfileError(failure.message)),
      (user) {
        emit(ProfileUpdated(user));
        onSuccess(user);
      },
    );
  }
}
