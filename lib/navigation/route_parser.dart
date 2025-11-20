import 'package:flutter/material.dart';
import 'package:task_flow_mvvm_architecture/navigation/app_state.dart';

class AppRouteParser extends RouteInformationParser<AppState> {
  @override
  Future<AppState> parseRouteInformation(
    RouteInformation routeInformation,
  ) async {
    final uri = Uri.parse(routeInformation.uri.toString());
    final state = AppState();

    if (uri.pathSegments.isEmpty) {
      return state;
    }

    if (uri.pathSegments.length == 1 && uri.pathSegments[0] == 'task') {
      return state..createTask();
    }

    if (uri.pathSegments.length == 2 && uri.pathSegments[0] == 'task') {
      return state..selectTask(uri.pathSegments[1]);
    }

    return state;
  }

  @override
  RouteInformation? restoreRouteInformation(AppState state) {
    if (state.creatingTask) {
      return RouteInformation(uri: Uri.parse('/task'));
    }

    if (state.selectedTaskId != null) {
      return RouteInformation(uri: Uri.parse('/task/${state.selectedTaskId}'));
    }

    return RouteInformation(uri: Uri.parse('/'));
  }
}
