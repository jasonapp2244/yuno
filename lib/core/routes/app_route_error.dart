import 'package:flutter/material.dart';
import 'package:yuno/core/constants/app_color.dart';

class AppRouteErrorView extends StatelessWidget {
  const AppRouteErrorView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.primary,
      body: Center(
        child: Text(
          "An error occurred while navigating to this page.",
          style: TextStyle(color: AppColor.secondary, fontSize: 18),
        ),
      ),
    );
  }
}
