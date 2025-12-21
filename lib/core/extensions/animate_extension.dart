import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:fixon/core/extensions/context_extension.dart';

extension AnimateExtension on Widget {
  Animate animateMoveX({
    double delay = 100,
    double duration = 300,
    double? begin,
    required BuildContext context,
  }) => animate().moveX(
    delay: delay.ms,
    duration: duration.ms,
    begin: begin ?? -context.width,
  );

  Animate animateScaleXY({double delay = 100, double duration = 300}) =>
      animate().scaleXY(delay: delay.ms, duration: duration.ms);
}
