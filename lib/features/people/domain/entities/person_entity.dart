import 'package:equatable/equatable.dart';

class PersonEntity extends Equatable {
  final String id;
  final String name;
  final String email;
  final String avatarUrl;
  final DateTime createdAt;

  const PersonEntity({
    required this.id,
    required this.name,
    required this.email,
    required this.avatarUrl,
    required this.createdAt,
  });

  @override
  List<Object?> get props => [id, name, email, avatarUrl, createdAt];
}

