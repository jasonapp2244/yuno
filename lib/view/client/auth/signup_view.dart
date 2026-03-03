import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:yuno/core/constants/app_color.dart';
import 'package:yuno/core/routes/app_routes_const.dart';
import 'package:yuno/view/client/auth/login_view.dart';
import 'package:yuno/view/client/auth/otp_screen.dart';
import 'package:yuno/widgets/button.dart';
import 'package:yuno/widgets/textfeild.dart';

class SignupView extends StatelessWidget {
  const SignupView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.secondary,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              spacing:5,
              // mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SvgPicture.asset("assets/images/auth.svg"),
                const Text(
                  'Create Your Account',
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 30,
                    fontFamily: 'Inter',
                    fontWeight: FontWeight.w600,
                    letterSpacing: -1.50,
                  ),
                ),
                const Text(
                  'Get started with personalized venue recommendations.',
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 12,
                    fontFamily: 'Inter',
                    fontWeight: FontWeight.w400,
                    letterSpacing: -0.36,
                  ),
                ),
                CustomTextField(
                  hintText: 'Contact Number',
                  prefixIcon: const Icon(Icons.phone),
                ),
                SizedBox(height: 5),
                CustomTextField(
                  hintText: 'Email',
                  prefixIcon: const Icon(Icons.email),
                ),
                SizedBox(height: 5),
                CustomTextField(
                  hintText: 'Password',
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
                Button(
                  label: "Sign Up",
                  onPressed: () {
                    // Navigator.pushReplacement(
                    //   context,
                    //   MaterialPageRoute(builder: (_) => OtpScreen()),
                    // );
                    context.pushReplacement(AppRoutesConst.otp);
                  },
                ),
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
                const Text('Already have an account?'),
                TextButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => LoginView()),
                    );
                  },
                  child: const Text('Sign in'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
