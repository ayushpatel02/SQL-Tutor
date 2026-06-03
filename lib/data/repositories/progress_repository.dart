import 'package:hive/hive.dart';
import '../../core/constants/hive_constants.dart';
import '../models/progress.dart';

class ProgressRepository {
  Box<Map> get _box => Hive.box<Map>(kBoxProgress);

  Map<String, Progress> readAll() {
    return {
      for (final key in _box.keys)
        key as String: Progress.fromJson(Map<String, dynamic>.from(_box.get(key)!)),
    };
  }

  Future<void> save(Progress progress) async {
    await _box.put(progress.topicId, progress.toJson());
  }

  Future<void> delete(String topicId) async {
    await _box.delete(topicId);
  }

  Future<void> deleteAll() async {
    await _box.clear();
  }
}
