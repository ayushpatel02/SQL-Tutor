import 'package:hive/hive.dart';
import '../../core/constants/hive_constants.dart';
import '../models/user_profile.dart';

class ProfileRepository {
  Box<Map> get _box => Hive.box<Map>(kBoxProfile);

  UserProfile? read() {
    final raw = _box.get(kKeyUser);
    if (raw == null) return null;
    return UserProfile.fromJson(Map<String, dynamic>.from(raw));
  }

  Future<void> save(UserProfile profile) async {
    await _box.put(kKeyUser, profile.toJson());
  }

  Future<void> delete() async {
    await _box.delete(kKeyUser);
  }
}
