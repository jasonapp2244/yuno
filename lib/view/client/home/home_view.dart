import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:yuno/core/constants/app_icons.dart';
import 'package:yuno/core/constants/app_color.dart';
import 'package:yuno/core/routes/app_routes_const.dart';
import 'package:yuno/view/client/home/create_post_bottom_sheet.dart';
import 'package:yuno/view/client/home/main_wraper.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.background,
      body: Builder(
        builder: (context) {
          return SingleChildScrollView(
            child: SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  children: [
                    //app bar
                    Row(
                      children: [
                        Container(
                          width: 60,
                          height: 20,
                          // width: 10,
                          // height: 10,
                          decoration: BoxDecoration(
                            color: AppColor.primary,
                            borderRadius: BorderRadius.circular(16),
                            // shape: BoxShape.circle,
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              SvgPicture.asset("assets/icons/coins.svg"),
                              Text(
                                '720 YC',
                                style: TextStyle(
                                  color: AppColor.white,
                                  fontSize: 10,
                                  fontFamily: 'Inter',
                                  fontWeight: FontWeight.w600,
                                  letterSpacing: -0.50,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Spacer(),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Row(
                            spacing: 20,
                            children: [
                              GestureDetector(
                                onTap: () => context.pushNamed(
                                  AppRoutesConst.bookReservation,
                                ),
                                child: SvgPicture.asset(
                                  "assets/icons/calendar.svg",
                                  width: 25,
                                  height: 25,
                                ),
                              ),
                              SvgPicture.asset(
                                "assets/icons/gift.svg",
                                width: 25,
                                height: 25,
                              ),
                              GestureDetector(
                                onTap: () => MainDrawerScope.maybeOf(
                                  context,
                                )?.openDrawer(),
                                child: SvgPicture.asset(
                                  AppIcons.darwer,
                                  width: 25,
                                  height: 25,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    //search bar
                    Row(
                      children: [
                        Expanded(
                          child: TextFormField(
                            decoration: InputDecoration(
                              hintText: "Search for venues, events, or people…",
                              prefixIcon: Icon(Icons.search),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16),
                                borderSide: BorderSide.none,
                              ),
                              filled: true,
                              fillColor: AppColor.background,
                            ),
                          ),
                        ),
                        GestureDetector(
                          onTap: () => _showCreateBottomSheet(context),
                          child: Container(
                            width: 45,
                            height: 45,
                            margin: const EdgeInsets.only(left: 8),
                            decoration: BoxDecoration(
                              color: AppColor.primary,
                              shape: BoxShape.circle,
                            ),
                            child: Icon(Icons.add, color: AppColor.white, size: 28),
                          ),
                        ),
                      ],
                    ),
                    //categories
                    Row(
                      spacing: 30,
                      children: [
                        Text(
                          'Nearby',
                          style: TextStyle(
                            color: const Color(0xFF2C3342),
                            fontSize: 10,
                            fontFamily: 'Inter',
                            fontWeight: FontWeight.w700,
                            letterSpacing: -0.30,
                          ),
                        ),
                        Text(
                          'Trending',
                          style: TextStyle(
                            color: const Color(0xFF2C3342),
                            fontSize: 10,
                            fontFamily: 'Inter',
                            fontWeight: FontWeight.w700,
                            letterSpacing: -0.30,
                          ),
                        ),
                        Text(
                          'For You',
                          style: TextStyle(
                            color: const Color(0xFF2C3342),
                            fontSize: 10,
                            fontFamily: 'Inter',
                            fontWeight: FontWeight.w700,
                            letterSpacing: -0.30,
                          ),
                        ),
                        Text(
                          'Events',
                          style: TextStyle(
                            color: const Color(0xFF2C3342),
                            fontSize: 10,
                            fontFamily: 'Inter',
                            fontWeight: FontWeight.w700,
                            letterSpacing: -0.30,
                          ),
                        ),
                      ],
                    ),
                    Container(
                      width: double.infinity,
                      height: 200,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Image.asset(
                        "assets/images/ads.png",
                        // fit: BoxFit.cover,
                      ),
                    ),
                    ListView.builder(
                      itemBuilder: (context, index) {
                        return Container(
                          width: double.infinity,
                          height: 550,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(4.0),
                            child: Column(
                              children: [
                                Row(
                                  children: [
                                    Stack(
                                      children: [
                                        GestureDetector(
                                          onTap: () => context.pushNamed(
                                            AppRoutesConst.publicProfile,
                                          ),
                                          child: Image.asset(
                                            "assets/icons/public.png",
                                            width: 50,
                                            height: 50,
                                          ),
                                        ),
                                        Positioned(
                                          bottom: 10,
                                          right: 0,
                                          child: Image.asset(
                                            "assets/icons/add.png",
                                          ),
                                        ),
                                      ],
                                    ),
                                    SizedBox(width: 5),
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,

                                      children: [
                                        Text(
                                          'Phillip Siphron',
                                          style: TextStyle(
                                            color: Colors.black,
                                            fontSize: 12,
                                            fontFamily: 'DM Sans',
                                            fontWeight: FontWeight.w700,
                                            letterSpacing: -0.30,
                                          ),
                                        ),
                                        Text(
                                          '2d Ago',
                                          style: TextStyle(
                                            color: Colors.black,
                                            fontSize: 10,
                                            fontFamily: 'DM Sans',
                                            fontWeight: FontWeight.w400,
                                            height: 1.80,
                                            letterSpacing: -0.30,
                                          ),
                                        ),
                                      ],
                                    ),
                                    Spacer(),
                                    SvgPicture.asset(
                                      "assets/icons/threedot.svg",
                                    ),
                                  ],
                                ),

                                Text.rich(
                                  TextSpan(
                                    children: [
                                      TextSpan(
                                        text:
                                            'Lorem Ipsum is simply dummy text of the printing and typesetting industry... ',
                                        style: TextStyle(
                                          color: Colors.black,
                                          fontSize: 12,
                                          fontFamily: 'Inter',
                                          fontWeight: FontWeight.w400,
                                          height: 1.50,
                                          letterSpacing: -0.36,
                                        ),
                                      ),
                                      TextSpan(
                                        text: 'See more',
                                        style: TextStyle(
                                          color: Colors.black,
                                          fontSize: 12,
                                          fontFamily: 'Inter',
                                          fontWeight: FontWeight.w700,
                                          height: 1.50,
                                          letterSpacing: -0.36,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                Image.asset("assets/images/post1.png"),
                                Padding(
                                  padding: const EdgeInsets.all(4.0),
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Row(
                                        spacing: 5,
                                        children: [
                                          Image.asset(AppIcons.upvote),
                                          Text(
                                            'Upvote',
                                            style: TextStyle(
                                              color: const Color(0xFF6F6F6F),
                                              fontSize: 12,
                                              fontFamily: 'DM Sans',
                                              fontWeight: FontWeight.w400,
                                              letterSpacing: -0.30,
                                            ),
                                          ),
                                        ],
                                      ),
                                      Row(
                                        spacing: 5,
                                        children: [
                                          Image.asset(AppIcons.downvote),
                                          Text(
                                            'Downvote',
                                            style: TextStyle(
                                              color: const Color(0xFF6F6F6F),
                                              fontSize: 12,
                                              fontFamily: 'DM Sans',
                                              fontWeight: FontWeight.w400,
                                              letterSpacing: -0.30,
                                            ),
                                          ),
                                        ],
                                      ),
                                      Row(
                                        spacing: 5,
                                        children: [
                                          Image.asset(AppIcons.share),
                                          Text(
                                            'Share',
                                            style: TextStyle(
                                              color: const Color(0xFF6F6F6F),
                                              fontSize: 12,
                                              fontFamily: 'DM Sans',
                                              fontWeight: FontWeight.w400,
                                              letterSpacing: -0.30,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                      itemCount: 5,
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

void _showCreateBottomSheet(BuildContext context) {
  // Use root navigator so the sheet appears above the bottom nav bar
  final rootContext = Navigator.of(context, rootNavigator: true).overlay?.context;
  showModalBottomSheet(
    context: rootContext ?? context,
    backgroundColor: Colors.transparent,
    builder: (context) => Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      padding: const EdgeInsets.fromLTRB(24, 24, 24, 32),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          GestureDetector(
            onTap: () {
              final rootContext = Navigator.of(context, rootNavigator: true).overlay?.context;
              Navigator.of(context).pop();
              if (rootContext != null) _showCreatePostSheet(rootContext);
            },
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
                border: Border.all(color: const Color(0xFF2C3342).withValues(alpha: 0.2)),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.06),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: const Center(
                child: Text(
                  'Create a Post',
                  style: TextStyle(
                    color: Color(0xFF2C3342),
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 12),
          GestureDetector(
            onTap: () {
              final rootContext = Navigator.of(context, rootNavigator: true).overlay?.context;
              Navigator.of(context).pop();
              if (rootContext != null) {
                GoRouter.of(rootContext).pushNamed(AppRoutesConst.selectBrandToReview);
              }
            },
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
                border: Border.all(color: const Color(0xFF2C3342).withValues(alpha: 0.2)),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.06),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: const Center(
                child: Text(
                  'Write a Review',
                  style: TextStyle(
                    color: Color(0xFF2C3342),
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    ),
  );
}

void _showCreatePostSheet(BuildContext context) {
  showModalBottomSheet(
    context: context,
    backgroundColor: Colors.transparent,
    isScrollControlled: true,
    builder: (context) => const CreatePostBottomSheet(),
  );
}
