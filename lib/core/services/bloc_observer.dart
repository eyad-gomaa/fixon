import 'dart:developer';

import 'package:flutter_bloc/flutter_bloc.dart';

/// Global BlocObserver for observing all bloc/cubit events and state changes
///
/// This observer logs:
/// - State changes (onChange)
/// - Transitions (onTransition)
/// - Errors (onError)
/// - Event creation (onEvent)
/// - Bloc creation (onCreate)
/// - Bloc close (onClose)
class AppBlocObserver extends BlocObserver {
  @override
  void onCreate(BlocBase bloc) {
    super.onCreate(bloc);
    log('🟢 Bloc Created: ${bloc.runtimeType}');
  }

  @override
  void onEvent(Bloc bloc, Object? event) {
    super.onEvent(bloc, event);
    log('📥 Event: ${bloc.runtimeType} - ${event.runtimeType}');
  }

  @override
  void onChange(BlocBase bloc, Change change) {
    super.onChange(bloc, change);
    log(
      '🔄 State Changed: ${bloc.runtimeType}\n'
      '   Previous: ${change.currentState.runtimeType}\n'
      '   Current: ${change.nextState.runtimeType}',
    );
  }

  @override
  void onTransition(Bloc bloc, Transition transition) {
    super.onTransition(bloc, transition);
    log(
      '⚡ Transition: ${bloc.runtimeType}\n'
      '   Event: ${transition.event.runtimeType}\n'
      '   Current State: ${transition.currentState.runtimeType}\n'
      '   Next State: ${transition.nextState.runtimeType}',
    );
  }

  @override
  void onError(BlocBase bloc, Object error, StackTrace stackTrace) {
    super.onError(bloc, error, stackTrace);
    log(
      '❌ Error in ${bloc.runtimeType}:\n'
      '   Error: $error\n'
      '   StackTrace: $stackTrace',
      error: error,
      stackTrace: stackTrace,
    );
  }

  @override
  void onClose(BlocBase bloc) {
    super.onClose(bloc);
    log('🔴 Bloc Closed: ${bloc.runtimeType}');
  }
}
