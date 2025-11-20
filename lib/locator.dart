import 'package:get_it/get_it.dart';
import 'package:task_flow_mvvm_architecture/data/repositories/task_repository.dart';
import 'package:task_flow_mvvm_architecture/data/repositories/task_repository_impl.dart';
import 'package:task_flow_mvvm_architecture/data/services/task_service.dart';
import 'package:task_flow_mvvm_architecture/navigation/app_router_delegate.dart';
import 'package:task_flow_mvvm_architecture/navigation/app_state.dart';
import 'package:task_flow_mvvm_architecture/navigation/route_parser.dart';
import 'package:task_flow_mvvm_architecture/presentation/viewmodels/task_list_viewmodel.dart';

final locator = GetIt.instance;

void setupLocator() {
  //Repository
  locator.registerSingleton<TaskRepository>(TaskRepositoryImpl());

  //Service
  locator.registerSingleton<TaskService>(TaskService(locator()));

  //ViewModel
  locator.registerLazySingleton<TaskListViewModel>(
    () => TaskListViewModel(locator()),
  );

  locator.registerLazySingleton(() => AppState());
  locator.registerLazySingleton(() => AppRouterDelegate(locator()));
  locator.registerLazySingleton(() => AppRouteParser());
}
