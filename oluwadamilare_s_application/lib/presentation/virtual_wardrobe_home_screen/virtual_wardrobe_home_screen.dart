import 'package:flutter/material.dart';

import '../../core/app_export.dart';
import '../../widgets/custom_bottom_bar.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/custom_image_view.dart';

class VirtualWardrobeHomeScreen extends StatelessWidget {
  VirtualWardrobeHomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: appTheme.gray_50,
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.only(top: 16.h),
          child: Column(
            children: [
              // Header Section
              Container(
                margin: EdgeInsets.symmetric(horizontal: 18.h),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'TryIt',
                      style: TextStyleHelper.instance.headline24RegularRoboto,
                    ),
                    Spacer(),
                    GestureDetector(
                      onTap: () {
                        print('Notifications clicked');
                      },
                      child: CustomImageView(
                        imagePath: ImageConstant.imgSvg,
                        height: 24.h,
                        width: 24.h,
                      ),
                    ),
                    GestureDetector(
                      onTap: () {
                        print('Settings clicked');
                      },
                      child: CustomImageView(
                        imagePath: ImageConstant.imgSvgGray800,
                        height: 24.h,
                        width: 24.h,
                        margin: EdgeInsets.only(left: 16.h),
                      ),
                    ),
                  ],
                ),
              ),

              // Add Your Photo Section
              GestureDetector(
                onTap: () {
                  print('Add Your Photo clicked');
                  // TODO: Open image picker
                },
                child: Container(
                  margin: EdgeInsets.only(top: 40.h),
                  padding: EdgeInsets.all(44.h),
                  decoration: BoxDecoration(
                    color: appTheme.white_A700,
                    border: Border.all(color: appTheme.gray_400, width: 1.h),
                    borderRadius: BorderRadius.circular(74.h),
                  ),
                  child: Column(
                    spacing: 8.h,
                    children: [
                      CustomImageView(
                        imagePath: ImageConstant.imgSvgGray600,
                        height: 32.h,
                        width: 32.h,
                      ),
                      Text(
                        'Add Your Photo',
                        style: TextStyleHelper.instance.body14RegularRoboto,
                      ),
                    ],
                  ),
                ),
              ),

              // Update Photo Button
              GestureDetector(
                onTap: () {
                  print('Update Photo clicked');
                  // TODO: Update photo action
                },
                child: Container(
                  margin: EdgeInsets.only(top: 16.h),
                  child: CustomButton(
                    text: 'Update Photo',
                    backgroundColor: appTheme.red_100,
                    textColor: appTheme.gray_800_01,
                    borderRadius: 24.h,
                    padding:
                        EdgeInsets.symmetric(vertical: 14.h, horizontal: 22.h),
                  ),
                ),
              ),

              // My Clothes Section
              Container(
                margin: EdgeInsets.only(top: 26.h, left: 18.h),
                alignment: Alignment.centerLeft,
                child: Text(
                  'My Clothes',
                  style: TextStyleHelper.instance.title20RegularRoboto,
                ),
              ),

              // Clothes Row
              Container(
                margin: EdgeInsets.only(top: 14.h, left: 18.h),
                child: Row(
                  spacing: 16.h,
                  children: [
                    GestureDetector(
                      onTap: () {
                        print('Clothes item 1 clicked');
                      },
                      child: CustomImageView(
                        imagePath: ImageConstant.imgFrame,
                        height: 80.h,
                        width: 80.h,
                        radius: BorderRadius.circular(8.h),
                      ),
                    ),
                    GestureDetector(
                      onTap: () {
                        print('Clothes item 2 clicked');
                      },
                      child: CustomImageView(
                        imagePath: ImageConstant.imgFrame80x80,
                        height: 80.h,
                        width: 80.h,
                        radius: BorderRadius.circular(8.h),
                      ),
                    ),
                    GestureDetector(
                      onTap: () {
                        print('Clothes item 3 clicked');
                      },
                      child: CustomImageView(
                        imagePath: ImageConstant.imgFrame1,
                        height: 80.h,
                        width: 80.h,
                        radius: BorderRadius.circular(8.h),
                      ),
                    ),
                    GestureDetector(
                      onTap: () {
                        print('Add new clothes clicked');
                        // TODO: Open add clothes screen
                      },
                      child: Container(
                        padding: EdgeInsets.symmetric(
                            vertical: 18.h, horizontal: 28.h),
                        decoration: BoxDecoration(
                          color: appTheme.red_100,
                          borderRadius: BorderRadius.circular(8.h),
                        ),
                        child: Column(
                          spacing: 4.h,
                          children: [
                            CustomImageView(
                              imagePath: ImageConstant.imgSvgGray80001,
                              height: 24.h,
                              width: 24.h,
                            ),
                            Text(
                              'Add',
                              style:
                                  TextStyleHelper.instance.body12RegularRoboto,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              // Recently Tried Section
              Container(
                margin: EdgeInsets.only(top: 34.h, left: 18.h, right: 18.h),
                child: Column(
                  spacing: 14.h,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Recently Tried',
                      style: TextStyleHelper.instance.title20RegularRoboto,
                    ),
                    GestureDetector(
                      onTap: () {
                        print('Recently Tried clicked');
                        // TODO: Navigate to item details
                      },
                      child: Container(
                        padding: EdgeInsets.symmetric(vertical: 24.h),
                        decoration: BoxDecoration(
                          color: appTheme.white_A700,
                          borderRadius: BorderRadius.circular(12.h),
                        ),
                        child: Column(
                          children: [
                            CustomImageView(
                              imagePath: ImageConstant.imgFrame150x200,
                              height: 150.h,
                              width: 200.h,
                              radius: BorderRadius.circular(8.h),
                            ),
                            SizedBox(height: 16.h),
                            Text(
                              'No items tried on yet',
                              style: TextStyleHelper
                                  .instance.title16MediumRoboto
                                  .copyWith(color: appTheme.gray_900),
                            ),
                            SizedBox(height: 4.h),
                            Text(
                              'Add clothes to get started',
                              style:
                                  TextStyleHelper.instance.title16RegularRoboto,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              // Try On Now Button
              GestureDetector(
                onTap: () {
                  print('Try On Now clicked');
                  // TODO: Navigate to Try On screen
                },
                child: Container(
                  margin: EdgeInsets.only(
                      top: 84.h, left: 18.h, right: 18.h, bottom: 34.h),
                  child: CustomButton(
                    text: 'Try On Now',
                    backgroundColor: appTheme.lime_900,
                    textColor: appTheme.whiteCustom,
                    borderRadius: 28.h,
                    width: double.infinity,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: _buildBottomBar(),
    );
  }

  Widget _buildBottomBar() {
    return CustomBottomBar(
      bottomBarItems: [
        CustomBottomBarItem(
          icon: ImageConstant.imgNavHome,
          title: 'Home',
          routeName: '',
        ),
        CustomBottomBarItem(
          icon: ImageConstant.imgNavWardrobe,
          title: 'Wardrobe',
          routeName: '',
        ),
        CustomBottomBarItem(
          icon: ImageConstant.imgNavTryOn,
          title: 'Try On',
          routeName: '',
        ),
        CustomBottomBarItem(
          icon: ImageConstant.imgNavProfile,
          title: 'Profile',
          routeName: '',
        ),
      ],
      selectedIndex: 0,
      selectedItemColor: appTheme.lime_900,
      unselectedItemColor: appTheme.gray_800,
      backgroundColor: appTheme.white_A700,
      onChanged: (index) {
        switch (index) {
          case 0:
            print('Home tapped');
            break;
          case 1:
            print('Wardrobe tapped');
            break;
          case 2:
            print('Try On tapped');
            break;
          case 3:
            print('Profile tapped');
            break;
        }
      },
    );
  }
}
