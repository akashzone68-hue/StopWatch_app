import 'dart:async';

import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

enum TimerState { start, stop, paused }

class StopwatchLogic extends GetxController {
  var second = 0.obs;

  Timer? timer;

  var state = TimerState.start.obs;

  // --- Local storage (Save feature) ---
  final box = GetStorage();
  static const String _savedTimesKey = 'saved_times';

  // All saved times, e.g. ["00:01:25", "00:03:10"]
  var savedTimes = <String>[].obs;

  @override
  void onInit() {
    super.onInit();
    loadSavedTimes();
  }

  // Load saved times when the app starts
  void loadSavedTimes() {
    final stored = box.read<List>(_savedTimesKey);
    if (stored != null) {
      savedTimes.assignAll(stored.map((e) => e.toString()).toList());
    }
  }

  // Save the current stopwatch time to local storage
  void saveTime() {
    if (second.value == 0) {
      Get.snackbar('Stopwatch', 'Nothing to save yet');
      return;
    }
    final currentTime = formatTimer(second.value);
    savedTimes.add(currentTime);
    box.write(_savedTimesKey, savedTimes.toList());
    Get.snackbar('Saved', 'Time $currentTime saved');
  }

  // Delete one saved time
  void deleteSavedTime(int index) {
    savedTimes.removeAt(index);
    box.write(_savedTimesKey, savedTimes.toList());
  }

  // Delete all saved times
  void clearSavedTimes() {
    savedTimes.clear();
    box.remove(_savedTimesKey);
  }
  // --- End of Save feature ---

  void start() {
    state.value = TimerState.stop;
    startTimer();
  }

  void startTimer() {
    if (timer != null && timer!.isActive) {
      return;
    }
    timer = Timer.periodic(Duration(seconds: 1), (timer) {
      second++;
    });
  }

  void stopTimer() {
    state.value = TimerState.paused;
    timer?.cancel();
  }

  void resume() {
    state.value = TimerState.stop;
    startTimer();
  }

  void resetTimer() {
    state.value = TimerState.start;
    timer?.cancel();
    second.value = 0;
  }

  String formatTimer(int second) {
    int hours = second ~/ 3600;
    int minuts = (second % 3600) ~/ 60;
    int remainingSeconds = second % 60;

    String h = hours.toString().padLeft(2, '0');
    String m = minuts.toString().padLeft(2, '0');
    String s = remainingSeconds.toString().padLeft(2, '0');

    return '$h:$m:$s';
  }

  @override
  void onClose() {
    timer?.cancel();
    super.onClose();
  }
}
