import 'package:flutter/material.dart';
import '../presentation/virtual_wardrobe_home_screen/virtual_wardrobe_home_screen.dart';

import '../presentation/app_navigation_screen/app_navigation_screen.dart';

class AppRoutes {
  static const String virtualWardrobeHomeScreen =
      '/virtual_wardrobe_home_screen';
  static const String virtualWardrobeHomeScreenInitialPage =
      '/virtual_wardrobe_home_screen_initial_page';

  static const String appNavigationScreen = '/app_navigation_screen';
  static const String initialRoute = '/';

  static Map<String, WidgetBuilder> get routes => {
        virtualWardrobeHomeScreen: (context) => VirtualWardrobeHomeScreen(),
        appNavigationScreen: (context) => AppNavigationScreen(),
        initialRoute: (context) => AppNavigationScreen()
      };
}
