import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:yuno/core/constants/app_color.dart';
import 'package:yuno/core/constants/app_icons.dart';
import 'package:yuno/core/routes/app_routes_const.dart';

class SelectBrandToReviewView extends StatelessWidget {
  const SelectBrandToReviewView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Search bar
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.center,
                spacing: 5,
                children: [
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
                  Text(
                    'Select a Brand to Review',
                    style: GoogleFonts.inter(
                      color: AppColor.primary,
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
              TextField(
                decoration: InputDecoration(
                  hintText: 'Search for a brand or venue...',
                  hintStyle: GoogleFonts.inter(
                    color: const Color(0xFF9E9E9E),
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                  ),
                  prefixIcon: const Icon(
                    Icons.search,
                    color: Color(0xFF9E9E9E),
                    size: 22,
                  ),
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 14,
                  ),
                ),
                style: GoogleFonts.inter(color: AppColor.primary, fontSize: 14),
              ),
              const SizedBox(height: 20),
              // Venue card - The Social Lounge
              _VenueReviewCard(
                venueName: 'The Social Lounge',
                rating: '4.8',
                reviewCount: 320,
                tags: const ['Romantic', 'Cozy', 'Lively', 'Relaxed Vibe'],
                description:
                    'A vibrant eatery inspired by European comfort food. Our space blends modern design with cozy corners perfect for intimate dinners or lively family gatherings.',
                category: 'Italian • Casual Dining • Family Friendly',
                distance: '1.2 km away',
                onAddReview: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Add review screen coming soon'),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _VenueReviewCard extends StatelessWidget {
  const _VenueReviewCard({
    required this.venueName,
    required this.rating,
    required this.reviewCount,
    required this.tags,
    required this.description,
    required this.category,
    required this.distance,
    required this.onAddReview,
  });

  final String venueName;
  final String rating;
  final int reviewCount;
  final List<String> tags;
  final String description;
  final String category;
  final String distance;
  final VoidCallback onAddReview;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.06),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Logo, name, rating row
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  color: const Color(0xFFE8E8E8),
                  borderRadius: BorderRadius.circular(28),
                ),
                child: const Icon(
                  Icons.restaurant,
                  color: Color(0xFF2C3342),
                  size: 28,
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            '$venueName 👋',
                            style: GoogleFonts.inter(
                              color: AppColor.primary,
                              fontSize: 18,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(
                              Icons.star,
                              color: Color(0xFFF5A623),
                              size: 18,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              '$rating ($reviewCount reviews)',
                              style: GoogleFonts.inter(
                                color: AppColor.primary,
                                fontSize: 13,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: tags
                          .map(
                            (tag) => Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 6,
                              ),
                              decoration: BoxDecoration(
                                color: const Color(0xFFF0F0F0),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Text(
                                tag,
                                style: GoogleFonts.inter(
                                  color: AppColor.primary,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                          )
                          .toList(),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            description,
            style: GoogleFonts.inter(
              color: AppColor.textSecondary,
              fontSize: 14,
              fontWeight: FontWeight.w400,
              height: 1.5,
            ),
          ),
          const SizedBox(height: 14),
          Row(
            spacing: 5,
            children: [
              Text(
                'Category',
                style: GoogleFonts.inter(
                  color: AppColor.primary,
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                category,
                style: GoogleFonts.inter(
                  color: AppColor.textSecondary,
                  fontSize: 10,

                  fontWeight: FontWeight.w400,
                ),
              ),
            ],
          ),

          const SizedBox(height: 10),
          Row(
            spacing: 5,
            children: [
              Text(
                'Distance',
                style: GoogleFonts.inter(
                  color: AppColor.primary,
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                distance,
                style: GoogleFonts.inter(
                  color: AppColor.textSecondary,
                  fontSize: 13,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ],
          ),

          const SizedBox(height: 20),
          GestureDetector(
            onTap: () => context.pushNamed(AppRoutesConst.survey),
            child: Container(
              width: 150,
              decoration: BoxDecoration(
                color: AppColor.primary,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Center(
                  child: Text(
                    'ADD REVIEW',
                    style: GoogleFonts.inter(
                      fontSize: 14,
                      color: AppColor.white,
                      fontWeight: FontWeight.w700,
                      // letterSpacing: 0.5,
                    ),
                  ),
                ),
              ),
            ),
          ),
          // SizedBox(
          //   width: double.infinity,
          //   child: ElevatedButton(
          //     onPressed: onAddReview,
          //     style: ElevatedButton.styleFrom(
          //       backgroundColor: AppColor.primary,
          //       foregroundColor: Colors.white,
          //       padding: const EdgeInsets.symmetric(vertical: 14),
          //       shape: RoundedRectangleBorder(
          //         borderRadius: BorderRadius.circular(12),
          //       ),
          //       elevation: 0,
          //     ),
          //     child: Text(
          //       'ADD REVIEW',
          //       style: GoogleFonts.inter(
          //         fontSize: 14,
          //         fontWeight: FontWeight.w700,
          //         letterSpacing: 0.5,
          //       ),
          //     ),
          //   ),
          // ),
        ],
      ),
    );
  }
}
