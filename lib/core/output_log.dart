import 'package:flutter/foundation.dart';

final ValueNotifier<List<String>> outputLog = ValueNotifier<List<String>>([]);

void emit(String line) {
  debugPrint(line);
  outputLog.value = [...outputLog.value, line];
}

void clearLog() => outputLog.value = [];