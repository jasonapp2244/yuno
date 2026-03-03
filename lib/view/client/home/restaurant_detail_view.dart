import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:yuno/core/constants/app_icons.dart';
import 'package:yuno/core/constants/app_color.dart';

class RestaurantDetailView extends StatelessWidget {
  const RestaurantDetailView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.background,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Stack(
                clipBehavior: Clip.none, // IMPORTANT
                children: [
                  // Background Image
                  SizedBox(
                    height: 220,
                    width: double.infinity,
                    child: ClipRRect(
                      borderRadius: const BorderRadius.only(
                        bottomLeft: Radius.circular(12),
                        bottomRight: Radius.circular(12),
                      ),
                      child: Image.asset(
                        "assets/images/Rectangle 24.png",
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  // Circular Overlay
                  Positioned(
                    left: 20,
                    bottom: -40,
                    child: Container(
                      height: 80,
                      width: 80,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.15),
                            blurRadius: 8,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(4),
                        child: Image.asset(
                          "assets/images/Ellipse 6 (2).png",
                          fit: BoxFit.contain,
                        ),
                      ),
                    ),
                  ),
                ],
              ),

              // Space for overlap
              const SizedBox(height: 50),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'The Social Lounge 👋',
                      style: GoogleFonts.inter(
                        color: Colors.black,
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        letterSpacing: -0.80,
                      ),
                    ),
                    Text(
                      'Restaurant',
                      style: GoogleFonts.inter(
                        color: Colors.black,
                        fontSize: 12,
                        fontWeight: FontWeight.w400,
                        letterSpacing: -0.36,
                      ),
                    ),

                    GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            mainAxisSpacing: 8,
                            crossAxisSpacing: 8,
                            childAspectRatio: 1.0,
                          ),
                      itemCount: 9,
                      itemBuilder: (context, index) {
                        return GestureDetector(
                          onTap: () => bottomSheet(context),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              Expanded(
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(8),
                                  child: Image.asset(
                                    "assets/images/Frame.png",
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                'Truffle Mushroom Pizza',
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 14,
                                  fontFamily: 'Rethink Sans',
                                  fontWeight: FontWeight.w700,
                                  letterSpacing: -0.42,
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

void bottomSheet(BuildContext context) {
  showModalBottomSheet(
    context: context,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
    ),
    builder: (context) {
      return Flexible(
        child: Container(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              //title
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'View Event Details',
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 20,
                      fontFamily: 'Inter',
                      fontWeight: FontWeight.w600,
                      letterSpacing: -1,
                    ),
                  ),
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: SvgPicture.asset(AppIcons.cancle),
                  ),
                ],
              ),
              //Image
              ClipRRect(
                borderRadius: BorderRadiusGeometry.circular(5),
                child: Image.asset('assets/images/menu.png'),
              ),
              const SizedBox(height: 16),
              //location and Review
              Row(
                mainAxisAlignment: .spaceBetween,
                children: [
                  Text(
                    'Elite Mixers UAE',
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 14,
                      fontFamily: 'Rethink Sans',
                      fontWeight: FontWeight.w700,
                      letterSpacing: -0.42,
                    ),
                  ),
                  Row(
                    spacing: 5,
                    children: [
                      Text(
                        '4.7',
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 12,
                          fontFamily: 'Inter',
                          fontWeight: FontWeight.w400,
                          height: 1.50,
                          letterSpacing: -0.36,
                        ),
                      ),
                      SvgPicture.asset(AppIcons.star),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 4),
              //details
              Text(
                'It is a long established fact that a reader will be distracted by the readable content of a page when looking at its layout. The point of using Lorem Ipsum.',
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 12,
                  fontFamily: 'Inter',
                  fontWeight: FontWeight.w400,
                  height: 1.50,
                  letterSpacing: -0.36,
                ),
              ),
              const SizedBox(height: 4),
              Row(
                spacing: 5,
                children: [
                  SvgPicture.asset(AppIcons.location),
                  Text(
                    'Serves: Marina, JLT, Downtown',
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 12,
                      fontFamily: 'Inter',
                      fontWeight: FontWeight.w400,
                      height: 1.50,
                      letterSpacing: -0.36,
                    ),
                  ),
                ],
              ),

              SizedBox(height: 6),
              Row(
                spacing: 10,
                children: [
                  CircleAvatar(
                    child: Image.asset("assets/images/Ellipse 6 (2).png"),
                  ),
                  Column(
                    mainAxisAlignment: .start,
                    crossAxisAlignment: .start,
                    spacing: 5,
                    children: [
                      Text(
                        'Cafe Aroma',
                        style: GoogleFonts.inder(
                          color: Colors.black,
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          letterSpacing: -0.70,
                        ),
                      ),
                      Text(
                        'Restaurant',
                        style: GoogleFonts.inder(
                          color: Colors.black,
                          fontSize: 12,
                          fontWeight: FontWeight.w400,
                          letterSpacing: -0.36,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              SizedBox(height: 6),
              GestureDetector(
                onTap: () => Navigator.pop(context),
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    color: AppColor.primary,
                  ),
                  width: double.infinity,
                  child: Center(
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Text(
                        'REQUEST QUOTE',
                        textAlign: TextAlign.center,
                        style: GoogleFonts.inter(
                          color: AppColor.background,
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          letterSpacing: -0.24,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              // ListTile(
              //   leading: Icon(Icons.share),
              //   title: Text("Share"),
              //   onTap: () {},
              // ),
              // ListTile(
              //   leading: Icon(Icons.edit),
              //   title: Text("Edit"),
              //   onTap: () {},
              // ),
            ],
          ),
        ),
      );
    },
  );
}
