import 'package:fixon/core/extensions/context_extension.dart';
import 'package:fixon/core/manager/color_manager/color_manager.dart';
import 'package:flutter/material.dart';
import 'package:wheel_picker/wheel_picker.dart';

/// A time picker built with [WheelPicker] that reports the selected time
/// via [onTimeSelected].
class TimePickerWheel extends StatefulWidget {
  const TimePickerWheel({super.key, this.initialTime, this.onTimeSelected});

  /// Initial time to display. Defaults to [TimeOfDay.now] if null.
  final TimeOfDay? initialTime;

  /// Called whenever the selected time changes (hour, minute, or AM/PM).
  final ValueChanged<TimeOfDay>? onTimeSelected;

  @override
  State<TimePickerWheel> createState() => _TimePickerWheelState();
}

class _TimePickerWheelState extends State<TimePickerWheel> {
  late final TimeOfDay _initial;
  late final WheelPickerController _hoursWheel;
  late final WheelPickerController _minutesWheel;
  late final WheelPickerController _periodWheel;

  @override
  void initState() {
    super.initState();
    _initial = widget.initialTime ?? TimeOfDay.now();
    final hour12Index = _initial.hour % 12; // 0-11 (0 means 12 o'clock)
    final periodIndex = _initial.period == DayPeriod.am ? 0 : 1;

    _hoursWheel = WheelPickerController(
      itemCount: 12,
      initialIndex: hour12Index,
    );
    _minutesWheel = WheelPickerController(
      itemCount: 60,
      initialIndex: _initial.minute,
      mounts: [_hoursWheel],
    );
    _periodWheel = WheelPickerController(
      itemCount: 2,
      initialIndex: periodIndex,
    );

    WidgetsBinding.instance.addPostFrameCallback((_) => _notifyTime());
  }

  void _notifyTime() {
    if (!mounted) return;
    widget.onTimeSelected?.call(_currentTime());
  }

  TimeOfDay _currentTime() {
    final hour12 = _hoursWheel.selected;
    final minute = _minutesWheel.selected;
    final isPm = _periodWheel.selected == 1;
    final hour24 = isPm
        ? (hour12 == 0 ? 12 : hour12 + 12)
        : (hour12 == 0 ? 0 : hour12);
    return TimeOfDay(hour: hour24, minute: minute);
  }

  @override
  void dispose() {
    _hoursWheel.dispose();
    _minutesWheel.dispose();
    _periodWheel.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final textStyle = Theme.of(context).textTheme.titleLarge!;
    final wheelStyle = WheelPickerStyle(
      itemExtent: textStyle.fontSize! * textStyle.height!,
      squeeze: 0.3,
      diameterRatio: .4,
      surroundingOpacity: .15,
      magnification: 1,
    );

    Widget itemBuilder(BuildContext context, int index) {
      return Text('$index'.padLeft(2, '0'), style: textStyle);
    }

    final timeWheels = <Widget>[
      Expanded(
        child: WheelPicker(
          builder: itemBuilder,
          controller: _hoursWheel,
          looping: true,
          style: wheelStyle,
          selectedIndexColor: ColorManager.primary,
          onIndexChanged: (_, __) {
            setState(() {});
            _notifyTime();
          },
        ),
      ),
      Text(':', style: textStyle.copyWith(color: ColorManager.primary)),
      Expanded(
        child: WheelPicker(
          builder: itemBuilder,
          controller: _minutesWheel,
          looping: true,
          style: wheelStyle,
          selectedIndexColor: ColorManager.primary,
          onIndexChanged: (_, __) {
            setState(() {});
            _notifyTime();
          },
        ),
      ),
    ];

    final amPmWheel = Expanded(
      child: WheelPicker(
        controller: _periodWheel,
        builder: (context, index) {
          return Text(['AM', 'PM'][index], style: textStyle);
        },
        looping: false,
        style: wheelStyle.copyWith(
          shiftAnimationStyle: const WheelShiftAnimationStyle(
            duration: Duration(seconds: 1),
            curve: Curves.bounceOut,
          ),
        ),
        selectedIndexColor: ColorManager.primary,
        onIndexChanged: (_, __) {
          setState(() {});
          _notifyTime();
        },
      ),
    );

    return SizedBox(
      width: context.width / 2,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          _centerBar(context),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10.0),
            child: Row(
              textDirection: TextDirection.ltr,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [...timeWheels, const SizedBox(width: 6.0), amPmWheel],
            ),
          ),
        ],
      ),
    );
  }

  Widget _centerBar(BuildContext context) {
    return Center(
      child: Container(
        height: 40,
        decoration: BoxDecoration(
          border: Border.symmetric(
            horizontal: BorderSide(color: ColorManager.border),
          ),
        ),
      ),
    );
  }
}
