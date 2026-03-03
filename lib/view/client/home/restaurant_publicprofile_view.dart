import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:yuno/core/constants/app_color.dart';
import 'package:yuno/core/constants/app_icons.dart';

class RestaurantPublicprofileView extends StatelessWidget {
  const RestaurantPublicprofileView({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 5,
      child: Scaffold(
        backgroundColor: AppColor.background,
        body: Column(
          children: [
            //Header
            Stack(
              clipBehavior: Clip.none,
              children: [
                SizedBox(
                  height: 250,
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
                Positioned(
                  left: 30,
                  top: 60,
                  child: GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: SvgPicture.asset(
                      AppIcons.back,
                      color: AppColor.white,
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
            SizedBox(height: 50), // 👈 ADD THIS

            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'The Social Lounge',
                        style: GoogleFonts.inter(
                          color: AppColor.black,
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          letterSpacing: -0.80,
                        ),
                      ),
                      Row(
                        spacing: 10,
                        children: [
                          SvgPicture.asset(AppIcons.goldStar),
                          Text(
                            '4.8 (320 reviews)',
                            textAlign: TextAlign.right,
                            style: GoogleFonts.inter(
                              color: AppColor.black,
                              fontSize: 10,
                              fontWeight: FontWeight.w400,
                              letterSpacing: -0.30,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),

            _TabSwitcher(),
            Expanded(child: _TabContent()),
          ],
        ),
      ),
    );
  }
}

class _TabSwitcher extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: AppColor.background,
        borderRadius: BorderRadius.circular(30),
      ),
      child: TabBar(
        isScrollable: true,
        physics: BouncingScrollPhysics(),
        // indicator:
        // BoxDecoration(
        //shape: BoxShape.rectangle,
        // color: AppColor.primary,
        // borderRadius: BorderRadius.circular(20),
        //),
        indicatorColor: AppColor.black,
        labelColor: AppColor.black,
        unselectedLabelColor: AppColor.black,
        dividerColor: Colors.transparent,
        tabs: const [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 0.0),
            child: Tab(text: 'About'),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 0.0),
            child: Tab(text: 'Menu'),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 0.0),
            child: Tab(text: 'Contact Info'),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 0.0),
            child: Tab(text: 'Events'),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 0.0),
            child: Tab(text: 'Vouchers'),
          ),
        ],
      ),
    );
  }
}

class _TabContent extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: TabBarView(
        physics: const BouncingScrollPhysics(),
        children: [
          ReservationTab(),
          ReviewsFeedTab(),
          ReservationTab(),
          ReservationTab(),
          ReviewsFeedTab(),
        ],
      ),
    );
  }
}

class ReviewsFeedTab extends StatelessWidget {
  const ReviewsFeedTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        'Reviews Feed',
        style: Theme.of(context).textTheme.titleLarge,
      ),
    );
  }
}

class ReservationTab extends StatelessWidget {
  const ReservationTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          spacing: 10,
          mainAxisAlignment: .spaceBetween,
          children: [
            Column(
              spacing: 10,
              children: [
                Text(
                  '122',
                  textAlign: TextAlign.center,
                  style: GoogleFonts.inter(
                    color: AppColor.black,
                    fontSize: 27,
                    fontWeight: FontWeight.w700,
                    letterSpacing: -0.30,
                  ),
                ),
                Text(
                  'Followers',
                  textAlign: TextAlign.center,
                  style: GoogleFonts.inter(
                    color: AppColor.black,
                    fontSize: 10,
                    fontWeight: FontWeight.w400,
                    letterSpacing: -0.30,
                  ),
                ),
              ],
            ),
            Column(
              spacing: 10,
              children: [
                Text(
                  '37k',
                  textAlign: TextAlign.center,
                  style: GoogleFonts.inter(
                    color: AppColor.black,
                    fontSize: 27,
                    fontWeight: FontWeight.w700,
                    letterSpacing: -0.30,
                  ),
                ),
                Text(
                  'Follwer',
                  textAlign: TextAlign.center,
                  style: GoogleFonts.inter(
                    color: AppColor.black,
                    fontSize: 10,
                    fontWeight: FontWeight.w400,
                    letterSpacing: -0.30,
                  ),
                ),
              ],
            ),
            Column(
              spacing: 10,
              children: [
                Text(
                  '98',
                  textAlign: TextAlign.center,
                  style: GoogleFonts.inter(
                    color: AppColor.black,
                    fontSize: 27,
                    fontWeight: FontWeight.w700,
                    letterSpacing: -0.30,
                  ),
                ),
                Text(
                  'Posts',
                  textAlign: TextAlign.center,
                  style: GoogleFonts.inter(
                    color: AppColor.black,
                    fontSize: 10,
                    fontWeight: FontWeight.w400,
                    letterSpacing: -0.30,
                  ),
                ),
              ],
            ),
            Container(
              decoration: BoxDecoration(
                color: AppColor.primary,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  vertical: 8.0,
                  horizontal: 32,
                ),
                child: Center(
                  child: Text(
                    'FOLLOW',
                    textAlign: TextAlign.center,
                    style: GoogleFonts.inter(
                      color: AppColor.white,
                      fontSize: 10,
                      fontWeight: FontWeight.w700,
                      letterSpacing: -0.20,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
        SizedBox(height: 10),
        Row(
          spacing: 20,
          children: [
            Text(
              'Romantic',
              style: GoogleFonts.inter(
                color: AppColor.textPrimary,
                fontSize: 10,
                fontWeight: FontWeight.w700,
                letterSpacing: -0.30,
              ),
            ),
            Text(
              'Cozy',
              style: GoogleFonts.inter(
                color: AppColor.textPrimary,
                fontSize: 10,
                fontWeight: FontWeight.w700,
                letterSpacing: -0.30,
              ),
            ),
            Text(
              'Lively',
              style: GoogleFonts.inter(
                color: AppColor.textPrimary,
                fontSize: 10,
                fontWeight: FontWeight.w700,
                letterSpacing: -0.30,
              ),
            ),
            Text(
              'Relaxed Vibe',
              style: GoogleFonts.inter(
                color: AppColor.textPrimary,
                fontSize: 10,
                fontWeight: FontWeight.w700,
                letterSpacing: -0.30,
              ),
            ),
          ],
        ),
        SizedBox(height: 10),
        Text(
          'A vibrant eatery inspired by European comfort food. Our space blends modern design with cozy corners perfect for intimate dinners or lively family gatherings.',
          style: GoogleFonts.inter(
            color: AppColor.black,
            fontSize: 12,
            fontWeight: FontWeight.w400,
            height: 1.50,
            letterSpacing: -0.36,
          ),
        ),
        SizedBox(height: 10),
        Row(
          spacing: 20,
          children: [
            Text(
              'Category',
              style: GoogleFonts.inter(
                color: AppColor.black,
                fontSize: 12,
                fontWeight: FontWeight.w700,
                letterSpacing: -0.36,
              ),
            ),
            Text(
              'Italian • Casual Dining • Family Friendly',
              style: GoogleFonts.inter(
                color: AppColor.black,
                fontSize: 12,
                fontWeight: FontWeight.w400,
                letterSpacing: -0.36,
              ),
            ),
          ],
        ),
        SizedBox(height: 10),
        Row(
          spacing: 20,
          children: [
            Text(
              'Distance',
              style: GoogleFonts.inter(
                color: AppColor.black,
                fontSize: 12,
                fontWeight: FontWeight.w700,
                letterSpacing: -0.36,
              ),
            ),
            Text(
              '1.2 km away',
              style: GoogleFonts.inter(
                color: AppColor.black,
                fontSize: 12,
                fontWeight: FontWeight.w400,
                letterSpacing: -0.36,
              ),
            ),
          ],
        ),
        Expanded(
          child:
              // ListView.builder(
              //   padding: const EdgeInsets.symmetric(horizontal: 16),
              //   itemCount: 10,
              //   itemBuilder: (_, index) {
              //     return Padding(
              //       padding: const EdgeInsets.all(8.0),
              //       child: Container(
              //         width: double.infinity,
              //         height: 250,
              //         decoration: BoxDecoration(color: AppColor.primary),
              //         child: Column(
              //           crossAxisAlignment: CrossAxisAlignment.start,
              //           children: [
              //             Container(
              //               width: double.infinity,
              //               height: 150,
              //               decoration: BoxDecoration(
              //                 color: Colors.grey[300],
              //                 borderRadius: const BorderRadius.all(
              //                   Radius.circular(12),
              //                 ),
              //               ),
              //               child: Stack(
              //                 children: [
              //                   //Image.asset(AppImages.post1),
              //                   ClipRRect(
              //                     borderRadius: const BorderRadius.all(
              //                       Radius.circular(12),
              //                     ),
              //                     child: Image.asset(
              //                       AppImages.post1,
              //                       width: double.infinity,
              //                       height: double.infinity,
              //                       fit: BoxFit.cover,
              //                     ),
              //                   ),
              //                   Positioned(
              //                     top: 8,
              //                     left: 8,
              //                     child: Container(
              //                       padding: const EdgeInsets.symmetric(
              //                         horizontal: 8,
              //                         vertical: 4,
              //                       ),
              //                       decoration: BoxDecoration(
              //                         color: Colors.white.withValues(alpha: 0.3),
              //                         borderRadius: BorderRadius.circular(12),
              //                       ),
              //                       child: Text.rich(
              //                         TextSpan(
              //                           children: [
              //                             TextSpan(
              //                               text: '15\n',
              //                               style: TextStyle(
              //                                 color: Colors.white,
              //                                 fontSize: 16,
              //                                 fontFamily: 'Rethink Sans',
              //                                 fontWeight: FontWeight.w700,
              //                                 letterSpacing: -0.30,
              //                               ),
              //                             ),
              //                             TextSpan(
              //                               text: 'AUG',
              //                               style: TextStyle(
              //                                 color: Colors.white,
              //                                 fontSize: 10,
              //                                 fontFamily: 'Rethink Sans',
              //                                 fontWeight: FontWeight.w700,
              //                                 letterSpacing: -0.30,
              //                               ),
              //                             ),
              //                           ],
              //                         ),
              //                         textAlign: TextAlign.center,
              //                       ),
              //                     ),
              //                   ),
              //                 ],
              //               ),
              //             ),
              //             Text(
              //               'Havana Social Club',
              //               style: TextStyle(
              //                 color: Colors.black,
              //                 fontSize: 14,
              //                 fontFamily: 'Rethink Sans',
              //                 fontWeight: FontWeight.w700,
              //                 letterSpacing: -0.42,
              //               ),
              //             ),
              //             Text(
              //               'It is a long established fact that a reader will be distracted',
              //               style: TextStyle(
              //                 color: Colors.black,
              //                 fontSize: 12,
              //                 fontFamily: 'Inter',
              //                 fontWeight: FontWeight.w400,
              //                 height: 1.50,
              //                 letterSpacing: -0.36,
              //               ),
              //             ),
              //             Row(
              //               children: [
              //                 SvgPicture.asset(AppIcons.location),
              //                 Text(
              //                   '3.2 km away – JLT Dubai',
              //                   style: TextStyle(
              //                     color: Colors.black,
              //                     fontSize: 12,
              //                     fontFamily: 'Inter',
              //                     fontWeight: FontWeight.w400,
              //                     height: 1.50,
              //                     letterSpacing: -0.36,
              //                   ),
              //                 ),
              //               ],
              //             ),
              //             SizedBox(height: 10),
              //             Row(
              //               children: [
              //                 Container(
              //                   width: 32,
              //                   height: 32,
              //                   decoration: BoxDecoration(
              //                     color: AppColor.primary,
              //                     shape: BoxShape.circle,
              //                   ),
              //                   child: Padding(
              //                     padding: const EdgeInsets.all(2.0),
              //                     child: SvgPicture.asset(AppIcons.export),
              //                   ),
              //                 ),
              //                 Expanded(
              //                   child: Container(
              //                     width: double.infinity,
              //                     height: 32,
              //                     decoration: BoxDecoration(
              //                       color: Colors.grey[200],
              //                       borderRadius: BorderRadius.circular(16),
              //                     ),
              //                     child: Center(
              //                       child: Text(
              //                         'RESERVE',
              //                         textAlign: TextAlign.center,
              //                         style: TextStyle(
              //                           color: const Color(0xFF2C3342),
              //                           fontSize: 12,
              //                           fontFamily: 'Inter',
              //                           fontWeight: FontWeight.w700,
              //                           letterSpacing: -0.24,
              //                         ),
              //                       ),
              //                     ),
              //                   ),
              //                 ),
              //               ],
              //             ),
              //           ],
              //         ),
              //       ),
              //     );
              //   },
              // ),
              GridView.builder(
                // physics: shrinkWrap
                //     ? const NeverScrollableScrollPhysics()
                //     : const ClampingScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  mainAxisSpacing: 8,
                  crossAxisSpacing: 8,
                  childAspectRatio: 1.0,
                ),
                // shrinkWrap: shrinkWrap,
                itemCount: 10,
                itemBuilder: (context, index) {
                  return SizedBox(
                    // width: 25,
                    // height: 25,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Image.asset(
                        'assets/images/feed.jpg',
                        fit: BoxFit.cover,
                      ),
                    ),
                  );
                },
                // ListView.builder(
                //   shrinkWrap: shrinkWrap,
                //   physics: shrinkWrap
                //       ? const NeverScrollableScrollPhysics()
                //       : const ClampingScrollPhysics(),
                //   padding: const EdgeInsets.symmetric(horizontal: 16),
                //   itemCount: 10,
                //   itemBuilder: (_, index) {
                //     return Padding(
                //       padding: const EdgeInsets.all(8.0),
                //       child: Container(
                //         width: double.infinity,
                //         height: 250,
                //         decoration: BoxDecoration(color: AppColor.primary),
                //         child: Column(
                //           crossAxisAlignment: CrossAxisAlignment.start,
                //           children: [
                //             Container(
                //               width: double.infinity,
                //               height: 150,
                //               decoration: BoxDecoration(
                //                 color: Colors.grey[300],
                //                 borderRadius: const BorderRadius.all(Radius.circular(12)),
                //               ),
                //               child: Stack(
                //                 children: [
                //                   //Image.asset(AppImages.post1),
                //                   ClipRRect(
                //                     borderRadius: const BorderRadius.all(
                //                       Radius.circular(12),
                //                     ),
                //                     child: Image.asset(
                //                       AppImages.post1,
                //                       width: double.infinity,
                //                       height: double.infinity,
                //                       fit: BoxFit.cover,
                //                     ),
                //                   ),
                //                   Positioned(
                //                     top: 8,
                //                     left: 8,
                //                     child: Container(
                //                       padding: const EdgeInsets.symmetric(
                //                         horizontal: 8,
                //                         vertical: 4,
                //                       ),
                //                       decoration: BoxDecoration(
                //                         color: Colors.white.withValues(alpha:  0.3),
                //                         borderRadius: BorderRadius.circular(12),
                //                       ),
                //                       child: Text.rich(
                //                         TextSpan(
                //                           children: [
                //                             TextSpan(
                //                               text: '15\n',
                //                               style: TextStyle(
                //                                 color: Colors.white,
                //                                 fontSize: 16,
                //                                 fontFamily: 'Rethink Sans',
                //                                 fontWeight: FontWeight.w700,
                //                                 letterSpacing: -0.30,
                //                               ),
                //                             ),
                //                             TextSpan(
                //                               text: 'AUG',
                //                               style: TextStyle(
                //                                 color: Colors.white,
                //                                 fontSize: 10,
                //                                 fontFamily: 'Rethink Sans',
                //                                 fontWeight: FontWeight.w700,
                //                                 letterSpacing: -0.30,
                //                               ),
                //                             ),
                //                           ],
                //                         ),
                //                         textAlign: TextAlign.center,
                //                       ),
                //                     ),
                //                   ),
                //                 ],
                //               ),
                //             ),
                //             Text(
                //               'Havana Social Club',
                //               style: TextStyle(
                //                 color: Colors.black,
                //                 fontSize: 14,
                //                 fontFamily: 'Rethink Sans',
                //                 fontWeight: FontWeight.w700,
                //                 letterSpacing: -0.42,
                //               ),
                //             ),
                //             Text(
                //               'It is a long established fact that a reader will be distracted',
                //               style: TextStyle(
                //                 color: Colors.black,
                //                 fontSize: 12,
                //                 fontFamily: 'Inter',
                //                 fontWeight: FontWeight.w400,
                //                 height: 1.50,
                //                 letterSpacing: -0.36,
                //               ),
                //             ),
                //             Row(
                //               children: [
                //                 SvgPicture.asset(AppIcons.location),
                //                 Text(
                //                   '3.2 km away – JLT Dubai',
                //                   style: TextStyle(
                //                     color: Colors.black,
                //                     fontSize: 12,
                //                     fontFamily: 'Inter',
                //                     fontWeight: FontWeight.w400,
                //                     height: 1.50,
                //                     letterSpacing: -0.36,
                //                   ),
                //                 ),
                //               ],
                //             ),
                //             SizedBox(height: 10),
                //             Row(
                //               children: [
                //                 Container(
                //                   width: 32,
                //                   height: 32,
                //                   decoration: BoxDecoration(
                //                     color: AppColor.primary,
                //                     shape: BoxShape.circle,
                //                   ),
                //                   child: Padding(
                //                     padding: const EdgeInsets.all(2.0),
                //                     child: SvgPicture.asset(AppIcons.export),
                //                   ),
                //                 ),
                //                 Expanded(
                //                   child: Container(
                //                     width: double.infinity,
                //                     height: 32,
                //                     decoration: BoxDecoration(
                //                       color: Colors.grey[200],
                //                       borderRadius: BorderRadius.circular(16),
                //                     ),
                //                     child: Center(
                //                       child: Text(
                //                         'RESERVE',
                //                         textAlign: TextAlign.center,
                //                         style: TextStyle(
                //                           color: const Color(0xFF2C3342),
                //                           fontSize: 12,
                //                           fontFamily: 'Inter',
                //                           fontWeight: FontWeight.w700,
                //                           letterSpacing: -0.24,
                //                         ),
                //                       ),
                //                     ),
                //                   ),
                //                 ),
                //               ],
                //             ),
                //           ],
                //         ),
                //       ),
                //     );
                //   },
                // );
              ),
        ),
      ],
    );
  }
}
