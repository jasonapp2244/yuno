import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:yuno/core/constants/app_icons.dart';
import 'package:yuno/core/routes/app_routes_const.dart';
import 'package:yuno/view/client/home/main_wraper.dart';

class Appbar extends StatelessWidget {
  final String title;
  const Appbar({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    final openDrawer = MainDrawerScope.maybeOf(context)?.openDrawer;
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Row(
        children: [
          Text(
            title,
            style: GoogleFonts.inter(
              color: Colors.black,
              fontSize: 25,
              fontWeight: FontWeight.w600,
              letterSpacing: -1.25,
            ),
          ),
          Spacer(),
          Row(
            spacing: 20,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              GestureDetector(child: SvgPicture.asset(AppIcons.gift)),
              GestureDetector(
                onTap: () => context.pushNamed(AppRoutesConst.bookReservation),
                child: SvgPicture.asset(AppIcons.calendar)),
              GestureDetector(
                onTap: openDrawer,
                child: SvgPicture.asset(AppIcons.darwer),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// import 'package:flutter/material.dart';

// class AppAppBar extends StatelessWidget implements PreferredSizeWidget {
//   final String title;
//   final List<Widget>? actions;
//   final Widget? leading;
//   final bool centerTitle;

//   const AppAppBar({
//     super.key,
//     required this.title,
//     this.actions,
//     this.leading,
//     this.centerTitle = false,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return AppBar(
//       title: Text(title),
//       centerTitle: centerTitle,
//       leading: leading,
//       actions: actions,
//       elevation: 0,
//     );
//   }

//   @override
//   Size get preferredSize => const Size.fromHeight(kToolbarHeight);
// }
