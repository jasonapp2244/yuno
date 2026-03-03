import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// A reusable text form field that centralizes the most common
/// configuration knobs into a single widget.
class CustomTextField extends StatelessWidget {
  const CustomTextField({
    super.key,
    this.controller,
    this.labelText,
    this.hintText,
    this.obscureText = false,
    this.keyboardType,
    this.textInputAction,
    this.prefixIcon,
    this.suffixIcon,
    this.validator,
    this.onChanged,
    this.onTap,
    this.readOnly = false,
    this.enabled,
    this.maxLines = 1,
    this.minLines,
    this.expands = false,
    this.contentPadding,
    this.border,
    this.fillColor,
    this.filled = false,
    this.helperText,
    this.errorText,
    this.autovalidateMode,
    this.inputFormatters,
    this.counterText,
  });

  final TextEditingController? controller;
  final String? labelText;
  final String? hintText;
  final bool obscureText;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final FormFieldValidator<String>? validator;
  final ValueChanged<String>? onChanged;
  final VoidCallback? onTap;
  final bool readOnly;
  final bool? enabled;
  final int? maxLines;
  final int? minLines;
  final bool expands;
  final EdgeInsetsGeometry? contentPadding;
  final InputBorder? border;
  final Color? fillColor;
  final bool filled;
  final String? helperText;
  final String? errorText;
  final AutovalidateMode? autovalidateMode;
  final List<TextInputFormatter>? inputFormatters;
  final String? counterText;

  @override
  Widget build(BuildContext context) {
    final themeBorder = OutlineInputBorder(
      borderRadius: BorderRadius.circular(8),
    );

    return TextFormField(
      controller: controller,
      obscureText: obscureText,
      keyboardType: keyboardType,
      textInputAction: textInputAction,
      validator: validator,
      onChanged: onChanged,
      onTap: onTap,
      readOnly: readOnly,
      enabled: enabled,
      maxLines: obscureText ? 1 : maxLines,
      minLines: minLines,
      expands: expands,
      autovalidateMode: autovalidateMode,
      inputFormatters: inputFormatters,
      decoration: InputDecoration(
        labelText: labelText,
        hintText: hintText,
        prefixIcon: prefixIcon,
        suffixIcon: suffixIcon,
        helperText: helperText,
        errorText: errorText,
        counterText: counterText,
        filled: filled || fillColor != null,
        fillColor: fillColor,
        contentPadding:
            contentPadding ?? const EdgeInsets.symmetric(horizontal: 16),
        border: border ?? themeBorder,
        enabledBorder: border ?? themeBorder,
        focusedBorder: border ??
            themeBorder.copyWith(
              borderSide: BorderSide(
                color: Theme.of(context).colorScheme.primary,
              ),
            ),
      ),
    );
  }
}
