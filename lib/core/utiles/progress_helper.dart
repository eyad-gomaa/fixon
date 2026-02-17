import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:fixon/core/extensions/context_extension.dart';
import 'package:fixon/core/extensions/gap_extension.dart';
import 'package:fixon/core/manager/color_manager/color_manager.dart';
import 'package:fixon/core/navigation/app_router.dart';

class ProgressHelper {
  static void show({String? message}) {
    final context = AppRouter.navigatorKey.currentContext;
    if (context == null) return;

    showDialog(
      barrierDismissible: false,
      context: context,
      builder: (dialogContext) => Center(
        child: Container(
          padding: EdgeInsets.all(20),
          width: context.width * 0.4,
          height: context.width * 0.4,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              SpinKitDualRing(color: ColorManager.primary, size: 30),
              24.height,
              Text(
                message ?? 'Loading...',
                style: Theme.of(dialogContext).textTheme.titleMedium,
              ),
            ],
          ),
        ),
      ),
    );
  }

  static void hide() {
    final context = AppRouter.navigatorKey.currentContext;
    if (context == null) return;

    if (Navigator.of(context).canPop()) {
      Navigator.of(context).pop();
    }
  }
}
