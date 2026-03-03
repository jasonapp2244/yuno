import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:yuno/core/constants/app_icons.dart';
import 'package:yuno/core/constants/app_color.dart';
import 'package:yuno/core/routes/app_routes_const.dart';

class TermandconditionView extends StatelessWidget {
  const TermandconditionView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Column(
            spacing: 15,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                spacing: 10,
                children: [
                  GestureDetector(
                    onTap: () {
                      if (context.canPop()) {
                        context.pop();
                      } else {
                        context.go(AppRoutesConst.mainHome);
                      }
                    },
                    child: SvgPicture.asset(AppIcons.back, width: 24, height: 24)),
                  Text(
                    'Terms & Conditions',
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
              Text(
                'Lorem ipsum dolor sit amet consectetur. Non egestas ornare volutpat lectus scelerisque nulla risus. Tellus commodo odio mi convallis risus ipsum elementum dis. Egestas dictum nisl leo netus aliquet tincidunt. Turpis accumsan iaculis odio adipiscing nulla sollicitudin non.',
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 12,
                  fontFamily: 'Inter',
                  fontWeight: FontWeight.w400,
                  height: 1.67,
                  letterSpacing: -0.36,
                ),
              ),
              Text(
                'Lorem ipsum dolor sit amet consectetur. Non egestas ornare volutpat lectus scelerisque nulla risus. Tellus commodo odio mi convallis risus ipsum elementum dis. Egestas dictum nisl leo netus aliquet tincidunt. Turpis accumsan iaculis odio adipiscing nulla sollicitudin non.',
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 12,
                  fontFamily: 'Inter',
                  fontWeight: FontWeight.w400,
                  height: 1.67,
                  letterSpacing: -0.36,
                ),
              ),
              Text(
                'Lorem ipsum dolor sit amet consectetur. Non egestas ornare volutpat lectus scelerisque nulla risus. Tellus commodo odio mi convallis risus ipsum elementum dis. Egestas dictum nisl leo netus aliquet tincidunt. Turpis accumsan iaculis odio adipiscing nulla sollicitudin non.',
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 12,
                  fontFamily: 'Inter',
                  fontWeight: FontWeight.w400,
                  height: 1.67,
                  letterSpacing: -0.36,
                ),
              ),
              Text(
                'Lorem ipsum dolor sit amet consectetur. Non egestas ornare volutpat lectus scelerisque nulla risus. Tellus commodo odio mi convallis risus ipsum elementum dis. Egestas dictum nisl leo netus aliquet tincidunt. Turpis accumsan iaculis odio adipiscing nulla sollicitudin non.',
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 12,
                  fontFamily: 'Inter',
                  fontWeight: FontWeight.w400,
                  height: 1.67,
                  letterSpacing: -0.36,
                ),
              ),
              Text(
                'Lorem ipsum dolor sit amet consectetur. Non egestas ornare volutpat lectus scelerisque nulla risus. Tellus commodo odio mi convallis risus ipsum elementum dis. Egestas dictum nisl leo netus aliquet tincidunt. Turpis accumsan iaculis odio adipiscing nulla sollicitudin non.',
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 12,
                  fontFamily: 'Inter',
                  fontWeight: FontWeight.w400,
                  height: 1.67,
                  letterSpacing: -0.36,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
