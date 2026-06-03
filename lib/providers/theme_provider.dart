import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive/hive.dart';
import '../core/constants/hive_constants.dart';

final themeModeProvider = StateProvider<ThemeMode>((ref) {
  final box = Hive.box(kBoxSettings);
  final saved = box.get(kKeyThemeMode, defaultValue: 0) as int;
  return ThemeMode.values[saved.clamp(0, 2)];
});
