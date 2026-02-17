import 'dart:async';

import 'package:fixon/core/manager/color_manager/color_manager.dart';
import 'package:flutter/material.dart';

class TimerWidget extends StatefulWidget {
  const TimerWidget({
    super.key,
    this.onTimerFinished,
    required this.controller,
  });
  final TimerController controller;

  final void Function(bool allowResend)? onTimerFinished;
  @override
  State<TimerWidget> createState() => _TimerWidgetState();
}

class _TimerWidgetState extends State<TimerWidget> {
  Timer? timer;
  late int timerSeconds;

  @override
  void initState() {
    super.initState();
    widget.controller.attach(startTimer, stopTimer, resetTimer);
    timerSeconds = widget.controller.initialSeconds;
    startTimer();
  }

  @override
  void dispose() {
    stopTimer();
    super.dispose();
  }

  void startTimer() {
    stopTimer();
    timer = Timer.periodic(Duration(seconds: 1), (t) {
      if (timerSeconds > 0) {
        setState(() {
          timerSeconds--;
        });
      } else {
        t.cancel();
        if (widget.onTimerFinished != null) {
          widget.onTimerFinished!(true);
        }
      }
    });
  }

  void stopTimer() {
    timer?.cancel();
    timer = null;
  }

  void resetTimer() {
    stopTimer();
    timerSeconds = widget.controller.initialSeconds;
    startTimer();
    if (widget.onTimerFinished != null) {
      widget.onTimerFinished!(false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final minutes = timerSeconds ~/ 60;
    final seconds = timerSeconds % 60;
    final formattedTime =
        "${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}";
    return Text(
      formattedTime,
      style: Theme.of(context).textTheme.titleMedium!.copyWith(
        fontSize: 20,
        color: ColorManager.subText,
      ),
    );
  }
}

class TimerController {
  void Function()? start;
  void Function()? stop;
  void Function()? reset;
  final int initialSeconds;
  TimerController({required this.initialSeconds});
  void attach(
    void Function() start,
    void Function() stop,
    void Function() reset,
  ) {
    this.start = start;
    this.stop = stop;
    this.reset = reset;
  }

  void startTimer() {
    start?.call();
  }

  void stopTimer() {
    stop?.call();
  }

  void resetTimer() {
    reset?.call();
  }
}
