import 'package:easy_localization/easy_localization.dart';
import 'package:fixon/core/manager/color_manager/color_manager.dart';
import 'package:flutter/material.dart';

class ChatDateHeader extends StatelessWidget {
  const ChatDateHeader({super.key, required this.time});

  final DateTime time;

  @override
  Widget build(BuildContext context) {
    final isAr = context.locale.languageCode == 'ar';
    final dayName = _getDayName(time.weekday, isAr);
    final timeStr = _formatTime(time, isAr);

    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Center(
        child: Text(
          '$dayName $timeStr',
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
            color: ColorManager.subText,
            fontSize: 12,
          ),
        ),
      ),
    );
  }

  String _getDayName(int weekday, bool isAr) {
    const ar = {
      1: 'الاثنين',
      2: 'الثلاثاء',
      3: 'الأربعاء',
      4: 'الخميس',
      5: 'الجمعة',
      6: 'السبت',
      7: 'الأحد',
    };
    const en = {
      1: 'Monday',
      2: 'Tuesday',
      3: 'Wednesday',
      4: 'Thursday',
      5: 'Friday',
      6: 'Saturday',
      7: 'Sunday',
    };
    return isAr ? (ar[weekday] ?? '') : (en[weekday] ?? '');
  }

  String _formatTime(DateTime time, bool isAr) {
    final hour = time.hour;
    final minute = time.minute.toString().padLeft(2, '0');
    final isAm = hour < 12;
    final hour12 = hour == 0 ? 12 : (hour > 12 ? hour - 12 : hour);
    final amPm = isAm ? (isAr ? 'ص' : 'AM') : (isAr ? 'م' : 'PM');
    return '$hour12:$minute $amPm';
  }
}
