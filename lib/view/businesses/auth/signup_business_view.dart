import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:yuno/core/constants/app_color.dart';
import 'package:yuno/core/constants/app_images.dart';
import 'package:yuno/view/client/home/survey_view.dart';
import 'package:yuno/widgets/button.dart';
import 'package:yuno/widgets/textfeild.dart';

class LoginBusinessView extends StatelessWidget {
  const LoginBusinessView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.secondary,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              spacing: 5,
              crossAxisAlignment: CrossAxisAlignment.start,
              // mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SvgPicture.asset(AppImages.auth),
                const Text(
                  'Yuno for Businesses',
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 30,
                    fontFamily: 'Inter',
                    fontWeight: FontWeight.w600,
                    letterSpacing: -1.50,
                  ),
                ),
                const Text(
                  'Join Yuno and connect with people who match your vibe.',
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 12,
                    fontFamily: 'Inter',
                    fontWeight: FontWeight.w400,
                    letterSpacing: -0.36,
                  ),
                ),
                CustomTextField(
                  hintText: 'Business Email',
                  prefixIcon: const Icon(Icons.email),
                ),
                SizedBox(height: 5),
                CustomTextField(
                  hintText: 'Business Type',
                  prefixIcon: const Icon(Icons.email),
                ),
                SizedBox(height: 5),
                CustomTextField(
                  hintText: 'Password',
                  prefixIcon: const Icon(Icons.lock),
                ),
                SizedBox(height: 5),
                CustomTextField(
                  hintText: 'Confirm Password',
                  prefixIcon: const Icon(Icons.lock),
                  obscureText: true,
                ),

                Row(
                  children: [
                    Checkbox(value: false, onChanged: (value) {}),
                    const Text('Remember Me'),
                    const Spacer(),
                    const Text('Forgot Password?'),
                  ],
                ),
                Button(label: "SIGNUP", onPressed: () {}),
                Row(
                  children: [
                    Expanded(
                      child: const Divider(color: Colors.grey, thickness: 1),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Text(
                        'OR',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: const Color(0xFF6F6F6F),
                          fontSize: 12,
                          fontFamily: 'DM Sans',
                          fontWeight: FontWeight.w400,
                          letterSpacing: -0.30,
                        ),
                      ),
                    ),
                    Expanded(
                      child: const Divider(color: Colors.grey, thickness: 1),
                    ),
                  ],
                ),
                const Text('Don\'t have an account?'),
                TextButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => SurveyView()),
                    );
                  },
                  child: const Text('Sign up'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
