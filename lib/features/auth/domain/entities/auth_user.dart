import 'package:equatable/equatable.dart';

class AuthUser extends Equatable {
  final String id;
  final String name;
  final String email;
  final String phone;
  final String profileImage;
  final String address;
  final String token;

  const AuthUser({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.profileImage,
    required this.address,
    required this.token,
  });

  @override
  List<Object?> get props => [id, name, email, phone, profileImage, address, token];
}
