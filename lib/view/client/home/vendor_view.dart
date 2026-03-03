import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:yuno/core/constants/app_icons.dart';
import 'package:yuno/core/constants/app_images.dart';
import 'package:yuno/core/constants/app_color.dart';
import 'package:yuno/widgets/appbar.dart';
import 'package:yuno/widgets/search_textfield.dart';

class VendorView extends StatelessWidget {
  const VendorView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.background,
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            // Header (app bar, search, filters) – all scroll together
            SliverToBoxAdapter(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Appbar(title: "Vendors"),
                  SearchTextfield(
                    hintText: "Search for venues, events, or people…",
                  ),
                  SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: 16.0),
                    child: Row(
                      spacing: 10,
                      children: [
                        Text(
                          'Alcohol Suppliers',
                          style: GoogleFonts.inter(
                            color: const Color(0xFF2C3342),
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                            letterSpacing: -0.30,
                          ),
                        ),
                        Text(
                          'Caterers',
                          style: GoogleFonts.inter(
                            color: const Color(0xFF2C3342),
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                            letterSpacing: -0.30,
                          ),
                        ),
                        Text(
                          'DJs',
                          style: GoogleFonts.inter(
                            color: const Color(0xFF2C3342),
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                            letterSpacing: -0.30,
                          ),
                        ),
                        Text(
                          'Decorators',
                          style: GoogleFonts.inter(
                            color: const Color(0xFF2C3342),
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                            letterSpacing: -0.30,
                          ),
                        ),
                        Text(
                          'Photographers',
                          style: GoogleFonts.inter(
                            color: const Color(0xFF2C3342),
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                            letterSpacing: -0.30,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            // Vendor list
            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              sliver: SliverList(
                delegate: SliverChildBuilderDelegate(
                  (context, index) => const Padding(
                    padding: EdgeInsets.all(8.0),
                    child: _VendorCard(),
                  ),
                  childCount: 10,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _VendorCard extends StatelessWidget {
  const _VendorCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 250,
      decoration: BoxDecoration(color: AppColor.background),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: double.infinity,
            height: 150,
            decoration: BoxDecoration(
              color: Colors.grey[300],
              borderRadius: const BorderRadius.all(Radius.circular(12)),
            ),
            child: Stack(
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.all(Radius.circular(12)),
                  child: Image.asset(
                    AppImages.post1,
                    width: double.infinity,
                    height: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
              ],
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
          Text(
            'It is a long established fact that a reader will be distracted',
            style: TextStyle(
              color: Colors.black,
              fontSize: 12,
              fontFamily: 'Inter',
              fontWeight: FontWeight.w400,
              height: 1.50,
              letterSpacing: -0.36,
            ),
          ),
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
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: Container(
                  width: double.infinity,
                  height: 32,
                  decoration: BoxDecoration(
                    color: Colors.grey[200],
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Center(
                    child: Text(
                      'Request Quote',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: const Color(0xFF2C3342),
                        fontSize: 12,
                        fontFamily: 'Inter',
                        fontWeight: FontWeight.w700,
                        letterSpacing: -0.24,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
