import 'dart:async';
import 'package:get/get.dart';

enum TimerState { start , stop , paused}

class StopwatchLogic extends GetxController {
  var second = 0.obs;
  Timer? timer;

  var state = TimerState.start.obs;

  void start(){
    state.value = TimerState.stop;
    startTimer();
  }

  void startTimer() {
    if(timer != null && timer!.isActive){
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

  void resume(){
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
}
