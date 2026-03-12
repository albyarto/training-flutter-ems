import 'package:hive/hive.dart';

import 'profile_model.dart';

class ProfileModelAdapter extends TypeAdapter<ProfileModel> {
  static const int adapterTypeId = 30;

  @override
  int get typeId => adapterTypeId;

  @override
  ProfileModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (var i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };

    return ProfileModel(
      name: fields[0] as String,
      email: fields[1] as String,
      phone: fields[2] as String,
      updatedAt: DateTime.fromMillisecondsSinceEpoch(fields[3] as int),
    );
  }

  @override
  void write(BinaryWriter writer, ProfileModel obj) {
    writer
      ..writeByte(4)
      ..writeByte(0)
      ..write(obj.name)
      ..writeByte(1)
      ..write(obj.email)
      ..writeByte(2)
      ..write(obj.phone)
      ..writeByte(3)
      ..write(obj.updatedAt.millisecondsSinceEpoch);
  }
}

