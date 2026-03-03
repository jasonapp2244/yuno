import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class Heading extends StatelessWidget {
  final String text;
  const Heading({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: GoogleFonts.inter(
        color: Colors.black,
        fontSize: 25,
        fontWeight: FontWeight.w600,
        letterSpacing: -1.25,
      ),
    );
  }
}
