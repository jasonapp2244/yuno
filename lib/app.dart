import 'package:flutter/material.dart';
import 'package:yuno/core/constants/app_color.dart';
import 'package:yuno/core/routes/app_routes_config.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Flutter MVVM App',
      debugShowCheckedModeBanner: false,

      // routeInformationParser: AppRoutesConfig().router.routeInformationParser,
      // routerDelegate: AppRoutesConfig().router.routerDelegate,
      routerConfig: AppRoutesConfig.router,
      theme: ThemeData(useMaterial3: true, primaryColor: AppColor.primary),
      // home: LoginBusinessView(),
      // initialRoute: AppRoutes.login,
      // routes: AppRoutes.routes,
    );
  }
}
