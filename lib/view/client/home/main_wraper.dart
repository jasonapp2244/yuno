import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:yuno/core/constants/app_color.dart';
import 'package:yuno/core/constants/app_icons.dart';
import 'package:yuno/core/routes/app_routes_const.dart';
import 'package:yuno/widgets/bottom_nav_bar.dart';

/// Allows any descendant to open the main shell's drawer.
class MainDrawerScope extends InheritedWidget {
  const MainDrawerScope({
    super.key,
    required this.openDrawer,
    required super.child,
  });

  final VoidCallback openDrawer;

  static MainDrawerScope? maybeOf(BuildContext context) {
    return context.dependOnInheritedWidgetOfExactType<MainDrawerScope>();
  }

  static VoidCallback openDrawerOf(BuildContext context) {
    final scope = maybeOf(context);
    assert(scope != null, 'MainDrawerScope not found. Wrap shell content with MainDrawerScope.');
    return scope!.openDrawer;
  }

  @override
  bool updateShouldNotify(MainDrawerScope oldWidget) =>
      openDrawer != oldWidget.openDrawer;
}

class MainScreen extends StatefulWidget {
  const MainScreen({super.key, required this.navigationShell});

  final StatefulNavigationShell navigationShell;

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  void _openDrawer() => _scaffoldKey.currentState?.openDrawer();

  @override
  Widget build(BuildContext context) {
    return MainDrawerScope(
      openDrawer: _openDrawer,
      child: Scaffold(
        key: _scaffoldKey,
        body: Stack(
          children: [
            // Content fills the full screen (can extend under the bar)
            widget.navigationShell,
            // Bottom bar stacks on top of content
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              child: CustomBottomNavigationBar(
                currentIndex: widget.navigationShell.currentIndex,
                onTabChanged: (index) => widget.navigationShell.goBranch(index),
              ),
            ),
          ],
        ),
        drawer: _MainDrawer(
          onNavigate: () {
            if (mounted) Navigator.of(context).pop();
          },
        ),
      ),
    );
  }
}

class _MainDrawer extends StatelessWidget {
  const _MainDrawer({required this.onNavigate});

  final VoidCallback onNavigate;

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: AppColor.primary,
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const SizedBox(height: 40),
            ListTile(
              leading: SvgPicture.asset(AppIcons.home),
              title: Text(
                'Home',
                style: GoogleFonts.inter(
                  color: AppColor.white,
                  fontSize: 12,
                  fontWeight: FontWeight.w400,
                  letterSpacing: -0.36,
                ),
              ),
              onTap: () {
                context.go(AppRoutesConst.mainHome);
                onNavigate();
              },
            ),
            ListTile(
              leading: SvgPicture.asset(AppIcons.profile),
              title: Text(
                'Profile',
                style: GoogleFonts.inter(
                  color: AppColor.white,
                  fontSize: 12,
                  fontWeight: FontWeight.w400,
                  letterSpacing: -0.36,
                ),
              ),
              onTap: () {
                context.go(AppRoutesConst.mainProfile);
                onNavigate();
              },
            ),
            ListTile(
              leading: SvgPicture.asset(AppIcons.setting),
              title: Text(
                'Setting',
                style: GoogleFonts.inter(
                  color: AppColor.white,
                  fontSize: 12,
                  fontWeight: FontWeight.w400,
                  letterSpacing: -0.36,
                ),
              ),
              onTap: onNavigate,
            ),
            ListTile(
              leading: SvgPicture.asset(AppIcons.privacypolicy),
              title: Text(
                'Privacy policy',
                style: GoogleFonts.inter(
                  color: AppColor.white,
                  fontSize: 12,
                  fontWeight: FontWeight.w400,
                  letterSpacing: -0.36,
                ),
              ),
              onTap: () {
                context.go(AppRoutesConst.privacyPolicy);
                onNavigate();
              },
            ),
            ListTile(
              leading: SvgPicture.asset(AppIcons.termandcondition),
              title: Text(
                'Terms & condition',
                style: GoogleFonts.inter(
                  color: AppColor.white,
                  fontSize: 12,
                  fontWeight: FontWeight.w400,
                  letterSpacing: -0.36,
                ),
              ),
              onTap: () {
                context.go(AppRoutesConst.termsAndCondition);
                onNavigate();
              },
            ),
            ListTile(
              leading: SvgPicture.asset(AppIcons.logout),
              title: Text(
                'Logout',
                style: GoogleFonts.inter(
                  color: AppColor.white,
                  fontSize: 12,
                  fontWeight: FontWeight.w400,
                  letterSpacing: -0.36,
                ),
              ),
              onTap: () {
                context.go(AppRoutesConst.login);
                onNavigate();
              },
            ),
          ],
        ),
      ),
    );
  }
}
