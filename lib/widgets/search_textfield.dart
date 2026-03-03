import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:yuno/core/constants/app_icons.dart';
import 'package:yuno/core/constants/app_color.dart';

class SearchTextfield extends StatelessWidget {
  final String hintText;
  const SearchTextfield({super.key, required this.hintText});

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      cursorColor: AppColor.primary,
      decoration: InputDecoration(
        hintText: hintText,
        hintStyle: TextStyle(color: AppColor.primary, fontSize: 14),
        prefixIcon: Padding(
          padding: const EdgeInsets.all(15.0),
          child: SvgPicture.asset(AppIcons.search),
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide.none,
        ),
        filled: true,
        fillColor: AppColor.background,
      ),
    );
  }
}
