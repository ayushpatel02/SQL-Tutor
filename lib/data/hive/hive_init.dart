import 'package:hive_flutter/hive_flutter.dart';
import '../../core/constants/hive_constants.dart';

Future<void> initHive() async {
  await Hive.initFlutter();
  await Hive.openBox<Map>(kBoxProfile);
  await Hive.openBox<Map>(kBoxProgress);
  await Hive.openBox(kBoxSettings);
}
