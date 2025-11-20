import 'package:flutter/material.dart';

import '../presentation/views/task_list_screen.dart';
import '../presentation/views/task_detail_screen.dart';
import '../presentation/views/task_create_screen.dart';
import 'app_state.dart';

class AppRouterDelegate extends RouterDelegate<AppState>
    with ChangeNotifier, PopNavigatorRouterDelegateMixin<AppState> {
  final AppState appState;

  AppRouterDelegate(this.appState) {
    appState.addListener(notifyListeners);
  }

  @override
  void dispose() {
    appState.removeListener(notifyListeners);
    super.dispose();
  }

  @override
  GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

  @override
  AppState get currentConfiguration => appState;

  @override
  Widget build(BuildContext context) {
    final pages = <Page>[
      MaterialPage(
        key: const ValueKey('TaskListPage'),
        child: TaskListScreen(),
      ),
    ];

    if (appState.creatingTask) {
      pages.add(
        MaterialPage(
          key: const ValueKey('CreateTaskPage'),
          child: TaskCreateScreen(),
        ),
      );
    }

    if (appState.selectedTaskId != null) {
      pages.add(
        MaterialPage(
          key: ValueKey('TaskDetailPage-${appState.selectedTaskId}'),
          child: TaskDetailScreen(taskId: appState.selectedTaskId!),
        ),
      );
    }

    return Navigator(
      key: navigatorKey,
      pages: pages,
      //onDidRemovePage: (page) {},
      onPopPage: (route, result) {
        if (!route.didPop(result)) return false;
        appState.goHome();
        return true;
      },
    );
  }

  @override
  Future<void> setNewRoutePath(AppState configuration) async {
    appState.selectedTaskId = configuration.selectedTaskId;
    appState.creatingTask = configuration.creatingTask;
  }
}
