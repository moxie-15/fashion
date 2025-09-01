import 'package:flutter/material.dart';

import '../core/app_export.dart';
import './custom_image_view.dart';

/**
 * CustomBottomBar - A reusable bottom navigation bar component
 * 
 * This component provides a customizable bottom navigation bar with support for:
 * - Multiple navigation items with icons and labels
 * - Active/inactive states with different colors
 * - Navigation routing support
 * - Responsive design with SizeUtils
 * 
 * @param bottomBarItems List of navigation items to display
 * @param selectedIndex Currently selected item index
 * @param onChanged Callback function when item is tapped
 * @param backgroundColor Background color of the bottom bar
 * @param selectedItemColor Color for the active/selected item
 * @param unselectedItemColor Color for inactive items
 */
class CustomBottomBar extends StatelessWidget {
  CustomBottomBar({
    Key? key,
    required this.bottomBarItems,
    this.selectedIndex,
    this.onChanged,
    this.backgroundColor,
    this.selectedItemColor,
    this.unselectedItemColor,
  }) : super(key: key);

  /// List of bottom navigation bar items
  final List<CustomBottomBarItem> bottomBarItems;

  /// Currently selected item index
  final int? selectedIndex;

  /// Callback function triggered when item is tapped
  final Function(int)? onChanged;

  /// Background color of the bottom bar
  final Color? backgroundColor;

  /// Color for selected/active item
  final Color? selectedItemColor;

  /// Color for unselected/inactive items
  final Color? unselectedItemColor;

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      type: BottomNavigationBarType.fixed,
      currentIndex: selectedIndex ?? 0,
      onTap: onChanged,
      backgroundColor: backgroundColor ?? Color(0xFFFFFFFF),
      selectedItemColor: selectedItemColor ?? Color(0xFF8E4B38),
      unselectedItemColor: unselectedItemColor ?? Color(0xFF52423F),
      selectedFontSize: 12.fSize,
      unselectedFontSize: 12.fSize,
      iconSize: 24.h,
      items: bottomBarItems.map((item) {
        return BottomNavigationBarItem(
          icon: CustomImageView(
            imagePath: item.icon,
            height: 24.h,
            width: 24.h,
          ),
          activeIcon: item.activeIcon != null
              ? CustomImageView(
                  imagePath: item.activeIcon!,
                  height: 24.h,
                  width: 24.h,
                )
              : null,
          label: item.title,
        );
      }).toList(),
    );
  }
}

/**
 * CustomBottomBarItem - Data model for bottom navigation bar items
 * 
 * Represents individual navigation items with their properties:
 * - Icon paths for normal and active states
 * - Title text for the item
 * - Route name for navigation
 */
class CustomBottomBarItem {
  CustomBottomBarItem({
    required this.icon,
    required this.title,
    required this.routeName,
    this.activeIcon,
  });

  /// Path to the default icon (SVG/PNG)
  final String icon;

  /// Path to the active state icon (optional)
  final String? activeIcon;

  /// Title text displayed below the icon
  final String title;

  /// Route name for navigation purposes
  final String routeName;
}
