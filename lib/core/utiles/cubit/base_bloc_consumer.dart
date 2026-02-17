import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fixon/core/utiles/app_logger.dart';
import 'package:fixon/core/utiles/cubit/base_state.dart';
import 'package:fixon/core/utiles/error_helper.dart';
import 'package:fixon/core/utiles/progress_helper.dart';

class BaseBlocConsumer<T extends StateStreamable<S>, S extends BaseState>
    extends StatelessWidget {
  final Function(S state)? onError;
  final Function(S state)? onSuccess;
  final Function()? onLoading;
  final Widget Function(BuildContext context, S state) builder;
  final bool? showProgress;
  const BaseBlocConsumer({
    super.key,
    required this.builder,
    this.onError,
    this.onSuccess,
    this.onLoading,
    this.showProgress = true,
  });

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<T, S>(
      buildWhen: (previous, current) => previous.status != current.status,
      listenWhen: (previous, current) => previous.status != current.status,
      listener: (context, state) {
        if (state.isLoading) {
          if (showProgress == true) {
            ProgressHelper.show();
          }
          onLoading?.call();
        }
        if (state.isError) {
          if (showProgress == true) {
            ProgressHelper.hide();
          }
          onError?.call(state);
          ErrorHelper.showErrorDialog(message: state.message ?? '');
          AppLogger.logError(state.message ?? '');
        }
        if (state.isSuccess) {
          if (showProgress == true) {
            ProgressHelper.hide();
          }
          onSuccess?.call(state);
        }
      },
      builder: (context, state) {
        return builder(context, state);
      },
    );
  }
}
