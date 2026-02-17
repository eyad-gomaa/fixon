import 'package:fixon/core/navigation/app_router.dart';
import 'package:fixon/core/widgets/dialogs/custom_dialog.dart';

class ErrorHelper {
  static void showErrorDialog({String? title, String? message}) {
    final context = AppRouter.navigatorKey.currentContext;
    if (context == null) return;
    
    CustomDialog.showErrorDialog(
      context: context,
      title: title,
      message: message,
    );
  }
}
