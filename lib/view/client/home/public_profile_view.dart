import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:yuno/core/constants/app_icons.dart';
import 'package:yuno/core/constants/app_images.dart';
import 'package:yuno/core/constants/app_color.dart';
import 'package:yuno/core/routes/app_routes_const.dart';

class PublicProfileView extends StatelessWidget {
  const PublicProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        backgroundColor: AppColor.background,
        body: SafeArea(
          child: Column(
            children: [
              // Appbar(title: "Profile"),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  children: [
                    GestureDetector(
                      onTap: () {
                        if (context.canPop()) {
                          context.pop();
                        } else {
                          context.go(AppRoutesConst.mainHome);
                        }
                      },
                      child: SvgPicture.asset(
                        AppIcons.back,
                        width: 24,
                        height: 24,
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(child: _ProfileScrollBody()),
            ],
          ),
        ),
      ),
    );
  }
}

class _ProfileScrollBody extends StatefulWidget {
  @override
  State<_ProfileScrollBody> createState() => _ProfileScrollBodyState();
}

class _ProfileScrollBodyState extends State<_ProfileScrollBody> {
  TabController? _tabController;
  bool _listenerAdded = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_listenerAdded) return;
    _tabController = DefaultTabController.of(context);
    _tabController!.animation!.addListener(_onTabChanged);
    _listenerAdded = true;
  }

  void _onTabChanged() {
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    if (_listenerAdded && _tabController != null) {
      _tabController!.animation!.removeListener(_onTabChanged);
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final tabIndex = DefaultTabController.of(context).index;
    return SingleChildScrollView(
      physics: const ClampingScrollPhysics(),
      child: Column(
        children: [
          Stack(
            children: [
              CircleAvatar(
                radius: 50,
                backgroundImage: AssetImage("assets/icons/public.png"),
              ),
              // Positioned(
              //   bottom: 0,
              //   right: 0,
              //   child: Container(
              //     padding: EdgeInsets.all(4),
              //     decoration: BoxDecoration(
              //       color: AppColor.primary,
              //       shape: BoxShape.circle,
              //     ),
              //     child: SvgPicture.asset(AppIcons.camera),
              //   ),
              // ),
            ],
          ),
          Text(
            'Phillip Siphron',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.black,
              fontSize: 20,
              fontFamily: 'Rethink Sans',
              fontWeight: FontWeight.w700,
              letterSpacing: -0.60,
            ),
          ),
          Text(
            'Fashion Designer',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.black,
              fontSize: 10,
              fontFamily: 'Inter',
              fontWeight: FontWeight.w400,
              letterSpacing: -0.30,
            ),
          ),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Column(
                children: [
                  Text(
                    '122',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: const Color(0xFF1D1919),
                      fontSize: 27,
                      fontFamily: 'DM Sans',
                      fontWeight: FontWeight.w700,
                      letterSpacing: -0.30,
                    ),
                  ),
                  Text(
                    'Followers',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 10,
                      fontFamily: 'Inter',
                      fontWeight: FontWeight.w400,
                      letterSpacing: -0.30,
                    ),
                  ),
                ],
              ),
              Column(
                children: [
                  Text(
                    '67',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: const Color(0xFF1D1919),
                      fontSize: 27,
                      fontFamily: 'DM Sans',
                      fontWeight: FontWeight.w700,
                      letterSpacing: -0.30,
                    ),
                  ),
                  Text(
                    'Following',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 10,
                      fontFamily: 'Inter',
                      fontWeight: FontWeight.w400,
                      letterSpacing: -0.30,
                    ),
                  ),
                ],
              ),
              Column(
                children: [
                  Text(
                    '37k',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: const Color(0xFF1D1919),
                      fontSize: 27,
                      fontFamily: 'DM Sans',
                      fontWeight: FontWeight.w700,
                      letterSpacing: -0.30,
                    ),
                  ),
                  Text(
                    'Post',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 10,
                      fontFamily: 'Inter',
                      fontWeight: FontWeight.w400,
                      letterSpacing: -0.30,
                    ),
                  ),
                ],
              ),
            ],
          ),
          SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            spacing: 20,
            children: [
              SvgPicture.asset(AppIcons.comment),
              Container(
                decoration: BoxDecoration(
                  color: AppColor.primary,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16.0,
                    vertical: 8.0,
                  ),
                  child: Center(
                    child: Text(
                      'Follow',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        fontFamily: 'Inter',
                        fontWeight: FontWeight.w700,
                        letterSpacing: -0.20,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
          _TabSwitcher(),
          _buildTabContent(tabIndex),
        ],
      ),
    );
  }

  Widget _buildTabContent(int index) {
    switch (index) {
      case 0:
        return const ReservationTab(shrinkWrap: true);
      case 1:
        return const _VideoTab();
      case 2:
        return const ReviewsFeedTab(shrinkWrap: true);
      default:
        return const SizedBox.shrink();
    }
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
        indicator: BoxDecoration(
          shape: BoxShape.rectangle,
          color: AppColor.primary,
          borderRadius: BorderRadius.circular(20),
        ),
        labelColor: Colors.white,
        unselectedLabelColor: Colors.black,
        dividerColor: Colors.transparent,
        tabs: const [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 22.0),
            child: Tab(text: 'Feed'),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 22.0),
            child: Tab(text: 'Video'),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 22.0),
            child: Tab(text: 'Reviews'),
          ),
        ],
      ),
    );
  }
}

class _VideoTab extends StatelessWidget {
  const _VideoTab();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text('Video', style: Theme.of(context).textTheme.titleLarge),
    );
  }
}

class ReviewsFeedTab extends StatelessWidget {
  const ReviewsFeedTab({super.key, this.shrinkWrap = false});
  final bool shrinkWrap;
  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      shrinkWrap: shrinkWrap,
      physics: shrinkWrap
          ? const NeverScrollableScrollPhysics()
          : const ClampingScrollPhysics(),
      padding: const EdgeInsets.symmetric(horizontal: 16),
      itemCount: 10,
      itemBuilder: (_, index) {
        return Padding(
          padding: const EdgeInsets.all(8.0),
          child: Container(
            width: double.infinity,
            height: 270,
            decoration: BoxDecoration(color: AppColor.white),
            child: Column(
              spacing: 2,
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
                      //Image.asset(AppImages.post1),
                      ClipRRect(
                        borderRadius: const BorderRadius.all(
                          Radius.circular(12),
                        ),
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
                            color: Colors.white.withValues(alpha: 0.3),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text.rich(
                            TextSpan(
                              children: [
                                TextSpan(
                                  text: '15\n',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 16,
                                    fontFamily: 'Rethink Sans',
                                    fontWeight: FontWeight.w700,
                                    letterSpacing: -0.30,
                                  ),
                                ),
                                TextSpan(
                                  text: 'AUG',
                                  style: TextStyle(
                                    color: Colors.white,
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
                    color: Colors.black,
                    fontSize: 14,
                    fontFamily: 'Rethink Sans',
                    fontWeight: FontWeight.w700,
                    letterSpacing: -0.42,
                  ),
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
                SizedBox(height: 10),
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
          ),
        );
      },
    );
  }
}

class ReservationTab extends StatelessWidget {
  const ReservationTab({super.key, this.shrinkWrap = false});

  final bool shrinkWrap;

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      physics: shrinkWrap
          ? const NeverScrollableScrollPhysics()
          : const ClampingScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        mainAxisSpacing: 8,
        crossAxisSpacing: 8,
        childAspectRatio: 0.75,
      ),
      shrinkWrap: shrinkWrap,
      itemCount: 10,
      itemBuilder: (context, index) {
        return SizedBox(
          // width: 25,
          // height: 25,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.asset('assets/images/feed.jpg', fit: BoxFit.cover),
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
      //                         color: Colors.white.withOpacity(0.3),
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
    );
  }
}
