import 'package:flutter/material.dart';
import 'package:yuno/core/constants/app_color.dart';

/// A highly configurable, reusable button that centralizes styling and behavior
/// for the app. Defaults mirror the legacy button style while allowing for
/// rich customization when needed.
class Button extends StatelessWidget {
  const Button({
    super.key,
    required this.label,
    this.onPressed,
    this.width = double.infinity,
    this.height = 50,
    this.padding,
    this.margin,
    this.borderRadius,
    this.backgroundColor,
    this.disabledBackgroundColor,
    this.textStyle,
    this.textColor,
    this.disabledTextColor,
    this.leading,
    this.trailing,
    this.gap = 8,
    this.isLoading = false,
    this.loadingIndicator,
    this.borderSide,
    this.gradient,
    this.boxShadow,
    this.elevation = 0,
    this.shadowColor,
    this.mainAxisAlignment = MainAxisAlignment.center,
    this.animationDuration = const Duration(milliseconds: 150),
    this.animationCurve = Curves.easeOut,
  });

  final String label;
  final VoidCallback? onPressed;
  final double width;
  final double height;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final BorderRadius? borderRadius;
  final Color? backgroundColor;
  final Color? disabledBackgroundColor;
  final TextStyle? textStyle;
  final Color? textColor;
  final Color? disabledTextColor;
  final Widget? leading;
  final Widget? trailing;
  final double gap;
  final bool isLoading;
  final Widget? loadingIndicator;
  final BorderSide? borderSide;
  final Gradient? gradient;
  final List<BoxShadow>? boxShadow;
  final double elevation;
  final Color? shadowColor;
  final MainAxisAlignment mainAxisAlignment;
  final Duration animationDuration;
  final Curve animationCurve;

  bool get _isEnabled => !isLoading && onPressed != null;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final BorderRadius radius = borderRadius ?? BorderRadius.circular(22);

    final Color activeBackgroundColor = backgroundColor ?? AppColor.primary;
    final Color effectiveBackgroundColor = _isEnabled
        ? activeBackgroundColor
        : (disabledBackgroundColor ??
              activeBackgroundColor.withValues(alpha: 0.6));

    final Color baseTextColor = textColor ?? AppColor.white;
    final Color effectiveTextColor = _isEnabled
        ? baseTextColor
        : (disabledTextColor ?? baseTextColor.withValues(alpha: 0.7));

    final TextStyle effectiveTextStyle =
        (textStyle ?? theme.textTheme.titleMedium)?.copyWith(
          color: effectiveTextColor,
          fontWeight: FontWeight.w600,
        ) ??
        TextStyle(color: effectiveTextColor, fontWeight: FontWeight.w600);

    final Widget effectiveLoader =
        loadingIndicator ??
        SizedBox.square(
          dimension: 20,
          child: CircularProgressIndicator(
            strokeWidth: 2,
            valueColor: AlwaysStoppedAnimation<Color>(effectiveTextColor),
          ),
        );

    final List<Widget> content = [];
    if (isLoading) {
      content.add(effectiveLoader);
      if (label.isNotEmpty) {
        content.add(SizedBox(width: gap));
        content.add(
          Flexible(
            child: Text(
              label,
              style: effectiveTextStyle,
              textAlign: TextAlign.center,
            ),
          ),
        );
      }
    } else {
      if (leading != null) {
        content.add(leading!);
      }
      if (leading != null && label.isNotEmpty) {
        content.add(SizedBox(width: gap));
      }
      if (label.isNotEmpty) {
        content.add(
          Flexible(
            child: Text(
              label,
              style: effectiveTextStyle,
              textAlign: TextAlign.center,
              overflow: TextOverflow.ellipsis,
              maxLines: 1,
            ),
          ),
        );
      }
      if (trailing != null) {
        if (label.isNotEmpty) {
          content.add(SizedBox(width: gap));
        }
        content.add(trailing!);
      }
    }

    final Widget buttonCore = AnimatedContainer(
      duration: animationDuration,
      curve: animationCurve,
      width: width,
      height: height,
      margin: margin,
      decoration: BoxDecoration(
        color: gradient == null ? effectiveBackgroundColor : null,
        gradient: _isEnabled ? gradient : null,
        borderRadius: radius,
        border: borderSide != null
            ? Border.all(
                color: borderSide!.color,
                width: borderSide!.width,
                style: borderSide!.style,
              )
            : null,
        boxShadow:
            boxShadow ??
            (elevation > 0
                ? [
                    BoxShadow(
                      color:
                          shadowColor ??
                          effectiveBackgroundColor.withValues(alpha: 0.3),
                      blurRadius: elevation,
                      offset: Offset(0, elevation / 2),
                    ),
                  ]
                : null),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: radius,
          onTap: _isEnabled ? onPressed : null,
          child: Padding(
            padding: padding ?? const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              mainAxisAlignment: mainAxisAlignment,
              mainAxisSize: MainAxisSize.max,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: content.isEmpty ? [const SizedBox.shrink()] : content,
            ),
          ),
        ),
      ),
    );

    return Material(color: Colors.transparent, child: buttonCore);
  }
}
