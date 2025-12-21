import 'dart:developer';

import 'package:flutter/material.dart';

class MyRouteObserver extends NavigatorObserver {
  String? currentRouteName;

  @override
  void didPush(Route route, Route? previousRoute) {
    currentRouteName = route.settings.name;
    log("didPush: $currentRouteName , previousRoute: ${previousRoute?.settings.name}");
    super.didPush(route, previousRoute);
  }

  @override
  void didPop(Route route, Route? previousRoute) {
    currentRouteName = previousRoute?.settings.name;
    log("didPop: $currentRouteName , previousRoute: ${previousRoute?.settings.name}");
    super.didPop(route, previousRoute);
  }
}
