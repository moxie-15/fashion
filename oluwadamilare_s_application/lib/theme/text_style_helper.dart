import 'package:flutter/material.dart';
import '../core/app_export.dart';

/// A helper class for managing text styles in the application
class TextStyleHelper {
  static TextStyleHelper? _instance;

  TextStyleHelper._();

  static TextStyleHelper get instance {
    _instance ??= TextStyleHelper._();
    return _instance!;
  }

  // Headline Styles
  // Medium-large text styles for section headers

  TextStyle get headline24RegularRoboto => TextStyle(
        fontSize: 24.fSize,
        fontWeight: FontWeight.w400,
        fontFamily: 'Roboto',
        color: appTheme.gray_900,
      );

  // Title Styles
  // Medium text styles for titles and subtitles

  TextStyle get title20RegularRoboto => TextStyle(
        fontSize: 20.fSize,
        fontWeight: FontWeight.w400,
        fontFamily: 'Roboto',
        color: appTheme.gray_900,
      );

  TextStyle get title16MediumRoboto => TextStyle(
        fontSize: 16.fSize,
        fontWeight: FontWeight.w500,
        fontFamily: 'Roboto',
      );

  TextStyle get title16RegularRoboto => TextStyle(
        fontSize: 16.fSize,
        fontWeight: FontWeight.w400,
        fontFamily: 'Roboto',
        color: appTheme.gray_800,
      );

  // Body Styles
  // Standard text styles for body content

  TextStyle get body14RegularRoboto => TextStyle(
        fontSize: 14.fSize,
        fontWeight: FontWeight.w400,
        fontFamily: 'Roboto',
        color: appTheme.gray_800,
      );

  TextStyle get body12RegularRoboto => TextStyle(
        fontSize: 12.fSize,
        fontWeight: FontWeight.w400,
        fontFamily: 'Roboto',
        color: appTheme.gray_800_01,
      );
}
