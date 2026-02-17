import 'package:awesome_snackbar_content/awesome_snackbar_content.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:fixon/core/navigation/app_router.dart';
import 'package:flutter/material.dart';

class ToastHelper {
  static void showToast(
    String message, {
    ContentType contentType = ContentType.success,
  }) {
    final snackBar = SnackBar(
      elevation: 0,
      behavior: SnackBarBehavior.floating,
      backgroundColor: Colors.transparent,
      content: AwesomeSnackbarContent(
        title: _getTitle(contentType),
        message: message,
        contentType: contentType,
      ),
    );
    final context = AppRouter.navigatorKey.currentContext;
    if (context == null) return;

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(snackBar);
  }

  static String _getTitle(ContentType contentType) {
    switch (contentType) {
      case ContentType.failure:
        return 'error'.tr();
      case ContentType.success:
        return 'success'.tr();
      case ContentType.warning:
        return 'warning'.tr();
      case ContentType.help:
        return 'help'.tr();
    }
    return '';
  }
}
