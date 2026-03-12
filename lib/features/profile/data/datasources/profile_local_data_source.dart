import 'package:hive/hive.dart';

import '../models/profile_hive.dart';
import '../models/profile_model.dart';

class ProfileLocalDataSource {
  final Box<ProfileModel> box;

  const ProfileLocalDataSource({required this.box});

  ProfileModel? getProfile() {
    return box.get(ProfileHive.profileKey);
  }

  Future<ProfileModel> saveProfile(ProfileModel profile) async {
    await box.put(ProfileHive.profileKey, profile);
    return profile;
  }

  Future<void> clearProfile() async {
    await box.delete(ProfileHive.profileKey);
  }
}

