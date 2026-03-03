import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:yuno/core/constants/app_icons.dart';
import 'package:yuno/core/constants/app_color.dart';
import 'package:yuno/widgets/button.dart';

class ChangePasswordView extends StatelessWidget {
  const ChangePasswordView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            spacing: 10,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                spacing: 10,
                children: [
                  SvgPicture.asset(AppIcons.back, width: 24, height: 24),
                  Text(
                    'Change Password',
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 25,
                      fontFamily: 'Inter',
                      fontWeight: FontWeight.w600,
                      letterSpacing: -1.25,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 10),
              TextFormField(
                decoration: InputDecoration(
                  hintText: 'Current Password',
                  prefixIcon: Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: SvgPicture.asset(AppIcons.lock),
                  ),
                ),
              ),
              TextFormField(
                decoration: InputDecoration(
                  hintText: 'New Password',
                  prefixIcon: Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: SvgPicture.asset(AppIcons.lock),
                  ),
                ),
              ),
              TextFormField(
                decoration: InputDecoration(
                  hintText: 'Confirm New Password',
                  prefixIcon: Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: SvgPicture.asset(AppIcons.lock),
                  ),
                ),
              ),
              Spacer(),
              Button(label: "Update"),
            ],
          ),
        ),
      ),
    );
  }
}
