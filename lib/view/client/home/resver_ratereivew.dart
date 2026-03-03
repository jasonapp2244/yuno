import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:yuno/core/constants/app_icons.dart';
import 'package:yuno/core/constants/app_images.dart';
import 'package:yuno/core/constants/app_color.dart';
import 'package:yuno/core/routes/app_routes_const.dart';
import 'package:yuno/widgets/appbar.dart';
import 'package:yuno/widgets/search_textfield.dart';

class ReserveRateView extends StatefulWidget {
  const ReserveRateView({super.key});

  @override
  State<ReserveRateView> createState() => _ReserveRateViewState();
}

class _ReserveRateViewState extends State<ReserveRateView> {
  int _selectedTabIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.background,
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            // Header (app bar, search, filters, tabs) – all scroll together
            SliverToBoxAdapter(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Appbar(title: "Reserve & Rate"),
                  Row(
                    children: [
                      Expanded(
                        child: SearchTextfield(
                          hintText: "Search for venues, events, or people…",
                        ),
                      ),
                      // GestureDetector(
                      //   child: Padding(
                      //     padding: const EdgeInsets.all(4.0),
                      //     child: Image.asset("assets/icons/addreview.png"),
                      //   ),
                      // ),
                    ],
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0),
                    child: Row(
                      spacing: 10,
                      children: [
                        Text(
                          'Romantic',
                          style: GoogleFonts.inter(
                            color: AppColor.primary,
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                            letterSpacing: -0.30,
                          ),
                        ),
                        Text(
                          'Live Music',
                          style: GoogleFonts.inter(
                            color: AppColor.primary,
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                            letterSpacing: -0.30,
                          ),
                        ),
                        Text(
                          'Party',
                          style: GoogleFonts.inter(
                            color: AppColor.primary,
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                            letterSpacing: -0.30,
                          ),
                        ),
                        Text(
                          'Chill',
                          style: GoogleFonts.inter(
                            color: AppColor.primary,
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                            letterSpacing: -0.30,
                          ),
                        ),
                        Text(
                          'Vegan',
                          style: GoogleFonts.inter(
                            color: AppColor.primary,
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                            letterSpacing: -0.30,
                          ),
                        ),
                      ],
                    ),
                  ),
                  _TabSwitcher(
                    selectedIndex: _selectedTabIndex,
                    onTabChanged: (index) =>
                        setState(() => _selectedTabIndex = index),
                  ),
                ],
              ),
            ),
            // Tab content – list or reviews feed
            if (_selectedTabIndex == 0)
              SliverPadding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                sliver: SliverList(
                  delegate: SliverChildBuilderDelegate(
                    (context, index) => Padding(
                      padding: const EdgeInsets.all(4.0),
                      child: _ReservationCard(),
                    ),
                    childCount: 10,
                  ),
                ),
              )
            else
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.all(24.0),
                  child: Center(
                    child: Text(
                      'Reviews Feed',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _TabSwitcher extends StatelessWidget {
  const _TabSwitcher({required this.selectedIndex, required this.onTabChanged});

  final int selectedIndex;
  final ValueChanged<int> onTabChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: AppColor.background,
        borderRadius: BorderRadius.circular(30),
      ),
      child: Row(
        children: [
          Expanded(
            child: GestureDetector(
              onTap: () => onTabChanged(0),
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 12),
                decoration: BoxDecoration(
                  color: selectedIndex == 0
                      ? AppColor.primary
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Center(
                  child: Text(
                    'RESERVATION',
                    style: GoogleFonts.inter(
                      color: selectedIndex == 0 ? Colors.white : Colors.black,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ),
          ),
          Expanded(
            child: GestureDetector(
              onTap: () => onTabChanged(1),
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 12),
                decoration: BoxDecoration(
                  color: selectedIndex == 1
                      ? AppColor.primary
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Center(
                  child: Text(
                    'REVIEWS FEED',
                    style: GoogleFonts.inter(
                      color: selectedIndex == 1 ? Colors.white : Colors.black,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ReservationCard extends StatelessWidget {
  const _ReservationCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 260,
      decoration: BoxDecoration(color: AppColor.white),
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
                Positioned(
                  top: 8,
                  left: 8,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: AppColor.white.withValues(alpha: 0.3),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text.rich(
                      TextSpan(
                        children: [
                          TextSpan(
                            text: '15\n',
                            style: TextStyle(
                              color: AppColor.white,
                              fontSize: 16,
                              fontFamily: 'Rethink Sans',
                              fontWeight: FontWeight.w700,
                              letterSpacing: -0.30,
                            ),
                          ),
                          TextSpan(
                            text: 'AUG',
                            style: TextStyle(
                              color: AppColor.white,
                              fontSize: 10,
                              fontFamily: 'Rethink Sans',
                              fontWeight: FontWeight.w700,
                              letterSpacing: -0.30,
                            ),
                          ),
                        ],
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Text(
            'Havana Social Club',
            style: TextStyle(
              color: AppColor.black,
              fontSize: 14,
              fontFamily: 'Rethink Sans',
              fontWeight: FontWeight.w700,
              letterSpacing: -0.42,
            ),
          ),
          Text(
            'It is a long established fact that a reader will be distracted',
            style: TextStyle(
              color: AppColor.black,
              fontSize: 12,
              fontFamily: 'Inter',
              fontWeight: FontWeight.w400,
              height: 1.50,
              letterSpacing: -0.36,
            ),
          ),
          const SizedBox(height: 5),
          Row(
            spacing: 10,
            children: [
              SvgPicture.asset(AppIcons.location),
              Text(
                '3.2 km away – JLT Dubai',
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
          const SizedBox(height: 5),
          Row(
            children: [
              Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  color: AppColor.primary,
                  shape: BoxShape.circle,
                ),
                child: Padding(
                  padding: const EdgeInsets.all(2.0),
                  child: SvgPicture.asset(AppIcons.export),
                ),
              ),
              Expanded(
                child: GestureDetector(
                  onTap: () {
                    context.pushNamed(AppRoutesConst.bookReservation);
                  },
                  child: Container(
                    width: double.infinity,
                    height: 32,
                    decoration: BoxDecoration(
                      color: Colors.grey[200],
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Center(
                      child: Text(
                        'RESERVE',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: AppColor.primary,
                          fontSize: 14,
                          fontFamily: 'Inter',
                          fontWeight: FontWeight.w700,
                          letterSpacing: -0.24,
                        ),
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
