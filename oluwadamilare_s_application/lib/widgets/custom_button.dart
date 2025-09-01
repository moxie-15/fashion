import 'package:flutter/material.dart';

import '../core/app_export.dart';

/**
 * CustomButton - A reusable button component with flexible styling options
 * 
 * Supports different background colors, text colors, border radius, padding,
 * and width behaviors. Uses ElevatedButton as the base component for better
 * accessibility and material design compliance.
 * 
 * @param text - The text to display on the button
 * @param onPressed - Callback function when button is pressed
 * @param backgroundColor - Background color of the button
 * @param textColor - Color of the button text
 * @param borderRadius - Border radius for rounded corners
 * @param padding - Internal padding of the button
 * @param width - Width of the button (null for auto width)
 * @param margin - External margin around the button
 * @param isEnabled - Whether the button is enabled or disabled
 */
class CustomButton extends StatelessWidget {
  const CustomButton({
    Key? key,
    required this.text,
    this.onPressed,
    this.backgroundColor,
    this.textColor,
    this.borderRadius,
    this.padding,
    this.width,
    this.margin,
    this.isEnabled = true,
  }) : super(key: key);

  /// The text to display on the button
  final String text;

  /// Callback function triggered when button is pressed
  final VoidCallback? onPressed;

  /// Background color of the button
  final Color? backgroundColor;

  /// Color of the button text
  final Color? textColor;

  /// Border radius for rounded corners
  final double? borderRadius;

  /// Internal padding of the button
  final EdgeInsetsGeometry? padding;

  /// Width of the button (null for auto width, double.infinity for full width)
  final double? width;

  /// External margin around the button
  final EdgeInsetsGeometry? margin;

  /// Whether the button is enabled or disabled
  final bool isEnabled;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      margin: margin ?? EdgeInsets.zero,
      child: ElevatedButton(
        onPressed: isEnabled ? onPressed : null,
        style: ElevatedButton.styleFrom(
          backgroundColor: backgroundColor ?? Color(0xFF8E4B38),
          foregroundColor: textColor ?? appTheme.whiteCustom,
          padding: padding ??
              EdgeInsets.symmetric(
                vertical: 16.h,
                horizontal: 30.h,
              ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(borderRadius ?? 28.h),
          ),
          elevation: 0,
          shadowColor: appTheme.transparentCustom,
        ),
        child: Text(
          text,
          style: TextStyleHelper.instance.title16MediumRoboto
              .copyWith(color: textColor ?? appTheme.whiteCustom),
        ),
      ),
    );
  }
}
