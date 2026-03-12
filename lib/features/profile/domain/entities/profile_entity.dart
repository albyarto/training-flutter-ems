import 'package:equatable/equatable.dart';

class ProfileEntity extends Equatable {
  final String name;
  final String email;
  final String phone;
  final DateTime updatedAt;

  const ProfileEntity({
    required this.name,
    required this.email,
    required this.phone,
    required this.updatedAt,
  });

  @override
  List<Object?> get props => [name, email, phone, updatedAt];
}

