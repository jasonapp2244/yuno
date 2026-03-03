import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:yuno/core/constants/app_color.dart';
import 'package:yuno/widgets/appbar.dart';
import 'package:yuno/widgets/search_textfield.dart';

class ResverRate extends StatelessWidget {
  const ResverRate({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.background,
      // appBar: AppAppBar(
      //   title: 'Reserve & Rate',
      //   actions: [
      //     IconButton(icon: const Icon(Icons.search), onPressed: () {}),
      //     IconButton(icon: const Icon(Icons.notifications), onPressed: () {}),
      //   ],
      // ),
      body: SafeArea(
        child: Column(
          children: [
            Appbar(title: "Reserve & Rate"),
            SearchTextfield(hintText: "Search for venues, events, or people…"),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Row(
                spacing: 10,
                children: [
                  Text(
                    'Romantic',
                    style: GoogleFonts.inter(
                      color: const Color(0xFF2C3342),
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      letterSpacing: -0.30,
                    ),
                  ),
                  Text(
                    'Live Music',
                    style: GoogleFonts.inter(
                      color: const Color(0xFF2C3342),
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      letterSpacing: -0.30,
                    ),
                  ),
                  Text(
                    'Party',
                    style: GoogleFonts.inter(
                      color: const Color(0xFF2C3342),
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      letterSpacing: -0.30,
                    ),
                  ),
                  Text(
                    'Chill',
                    style: GoogleFonts.inter(
                      color: const Color(0xFF2C3342),
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      letterSpacing: -0.30,
                    ),
                  ),
                  Text(
                    'Vegan',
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

            //
            Container(
              width: double.infinity,
              height: 50,
              color: Colors.grey[200],
            ),
          ],
        ),
      ),
    );
  }
}
