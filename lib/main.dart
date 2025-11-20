import 'package:flutter/material.dart';
import 'package:task_flow_mvvm_architecture/locator.dart';
import 'package:task_flow_mvvm_architecture/navigation/app_router_delegate.dart';
import 'package:task_flow_mvvm_architecture/navigation/route_parser.dart';

void main() {
  setupLocator();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final routerDelegate = locator<AppRouterDelegate>();
    final routeParser = locator<AppRouteParser>();

    return MaterialApp.router(
      routerDelegate: routerDelegate,
      routeInformationParser: routeParser,
      debugShowCheckedModeBanner: false,
    );
  }
}
