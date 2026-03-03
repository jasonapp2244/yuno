// import 'package:acl/utils/routes/routes_name.dart';
import 'package:flutter/material.dart';
import 'package:responsive_navigation_bar/responsive_navigation_bar.dart';
import 'package:yuno/core/constants/app_color.dart';

class CustomBottomNavigationBar extends StatefulWidget {
  final int currentIndex;
  final Function(int) onTabChanged;

  const CustomBottomNavigationBar({
    super.key,
    required this.currentIndex,
    required this.onTabChanged,
  });

  @override
  State<CustomBottomNavigationBar> createState() =>
      _CustomBottomNavigationBarState();
}

class _CustomBottomNavigationBarState extends State<CustomBottomNavigationBar> {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: MediaQuery.of(context).size.width,
      child: ResponsiveNavigationBar(
        backgroundColor: AppColor.primary,
        backgroundBlur: 0.5,
        activeIconColor: const Color(0xff111B19),
        showActiveButtonText: true,
        
        selectedIndex: widget.currentIndex,
        onTabChange: widget.onTabChanged,
        textStyle: TextStyle(
          color: Color(0xff111B19),
          fontWeight: FontWeight.bold,
          fontSize: 12,
        ),
        navigationBarButtons: const <NavigationBarButton>[
          NavigationBarButton(
            text: 'Home',
            textColor: AppColor.primary,
             imagePath: 'assets/app_icon/profile.png',
            backgroundGradient: LinearGradient(
              colors: [AppColor.white, AppColor.white],
            ),
          ),

          NavigationBarButton(
            text: 'Reserve & Rate',
            textColor: AppColor.primary,
             imagePath: 'assets/app_icon/rr.png',
            backgroundGradient: LinearGradient(
              colors: [AppColor.white, AppColor.white],
            ),
          ),

          NavigationBarButton(
            text: 'Vendors',
            textColor: AppColor.primary,
             imagePath: 'assets/app_icon/menu-board.png',
            backgroundGradient: LinearGradient(
              colors: [AppColor.white, AppColor.white],
            ),
          ),
          NavigationBarButton(
            text: 'Profile',
            textColor: AppColor.primary,
            imagePath: 'assets/app_icon/profile.png',
            backgroundGradient: LinearGradient(
              colors: [AppColor.white, AppColor.white],
            ),
          ),
        ],
      ),
    );
  }
}
