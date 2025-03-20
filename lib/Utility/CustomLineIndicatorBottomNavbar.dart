// ignore_for_file: constant_identifier_names

import 'package:blitz_trader/Utility/ColorConstants.dart';
import 'package:flutter/material.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../../main.dart';

enum IndicatorType { Top, Bottom }

class CustomLineIndicatorBottomNavbar extends StatelessWidget {
  final Color? backgroundColor;
  final List<CustomBottomBarItems> customBottomBarItems;
  final Color? selectedColor;
  final Color? unSelectedColor;
  final double unselectedFontSize;
  final Color? splashColor;
  final int currentIndex;
  final bool enableLineIndicator;
  final double lineIndicatorWidth;
  final IndicatorType indicatorType;
  final Function(int) onTap;
  final double selectedFontSize;
  final double selectedIconSize;
  final double unselectedIconSize;
  final LinearGradient? gradient;

  final bool paidSyllabus;

  const CustomLineIndicatorBottomNavbar({
    super.key,
    this.backgroundColor,
    this.selectedColor,
    required this.customBottomBarItems,
    this.unSelectedColor,
    this.unselectedFontSize = 11,
    this.selectedFontSize = 12,
    this.selectedIconSize = 20,
    this.unselectedIconSize = 15,
    this.splashColor,
    this.currentIndex = 0,
    required this.onTap,
    this.enableLineIndicator = true,
    this.lineIndicatorWidth = 3,
    this.indicatorType = IndicatorType.Top,
    this.gradient,
    this.paidSyllabus = false,
  });

  @override
  Widget build(BuildContext context) {
    final BottomNavigationBarThemeData bottomTheme = BottomNavigationBarTheme.of(context);

    // //print('customBottomBarItems.length:::::: ${customBottomBarItems.length}');


    return Container(
      width: double.infinity,
      // padding: EdgeInsets.symmetric(horizontal: 24.px),
      decoration: BoxDecoration(
        color: backgroundColor ?? bottomTheme.backgroundColor,
        gradient: gradient,
        boxShadow: [
          BoxShadow(
            color: ColorConstants.primary.withAlpha((0.10 * 255).toInt()), // Shadow color with opacity
            blurRadius: 20, // Softness of the shadow
            spreadRadius: 2, // How much the shadow spreads
            offset: Offset(0, -4), // Negative Y offset for top shadow only
          ),
        ],
        borderRadius: BorderRadius.only(
          topRight: Radius.circular(12.px),
          topLeft: Radius.circular(12.px),
        ),
      ),
      child: SingleChildScrollView(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            for (int i = 0; i < customBottomBarItems.length; i++) ...[
              Expanded(
                child: Container(
                  margin: EdgeInsets.zero,
                  child: CustomLineIndicatorBottomNavbarItems(
                    selectedColor: selectedColor,
                    unSelectedColor: unSelectedColor,
                    icon: customBottomBarItems[i].icon,
                    label: customBottomBarItems[i].label,
                    unSelectedFontSize: unselectedFontSize,
                    selectedFontSize: selectedFontSize,
                    unselectedIconSize: unselectedIconSize,
                    selectedIconSize: selectedIconSize,
                    splashColor: splashColor,
                    currentIndex: currentIndex,
                    enableLineIndicator: enableLineIndicator,
                    lineIndicatorWidth: lineIndicatorWidth,
                    indicatorType: indicatorType,
                    index: i,
                    onTap: onTap,
                  ),
                ),
              ),
            ]
          ],
        ),
      ),
    );
  }
}

class CustomBottomBarItems {
  final String icon;
  final String label;

  CustomBottomBarItems({
    required this.icon,
    required this.label,
  });
}

class CustomLineIndicatorBottomNavbarItems extends StatelessWidget {
  final String? icon;
  final String? label;
  final Color? selectedColor;
  final Color? unSelectedColor;
  final double unSelectedFontSize;
  final double selectedIconSize;
  final double unselectedIconSize;

  final double selectedFontSize;
  final Color? splashColor;
  final int? currentIndex;
  final int index;
  final Function(int) onTap;
  final bool enableLineIndicator;
  final double lineIndicatorWidth;
  final IndicatorType indicatorType;

  const CustomLineIndicatorBottomNavbarItems({
    super.key,
    this.icon,
    this.label,
    this.selectedColor,
    this.unSelectedColor,
    this.unSelectedFontSize = 10,
    this.selectedFontSize = 10,
    this.selectedIconSize = 12,
    this.unselectedIconSize = 12,
    this.splashColor,
    this.currentIndex,
    required this.onTap,
    required this.index,
    this.enableLineIndicator = true,
    this.lineIndicatorWidth = 3,
    this.indicatorType = IndicatorType.Top,
  });

  @override
  Widget build(BuildContext context) {
    final BottomNavigationBarThemeData bottomTheme = BottomNavigationBarTheme.of(context);
    return SafeArea(
      child: Padding(
        padding: EdgeInsets.only(right: 0.px),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            splashColor: splashColor ?? Theme.of(context).splashColor,
            onTap: () {
              onTap(index);
            },
            child: Container(
              padding:  EdgeInsets.only(bottom: 15.px),
              child: Column(
                children: [
                  if (enableLineIndicator)
                  Container(
                    alignment: Alignment.center,
                    width: 56.px,
                    height: 2.5.px,
                    decoration: BoxDecoration(
                     color: currentIndex == index
                         ? selectedColor ?? bottomTheme.selectedItemColor!
                         : Colors.transparent,
                     ),
                  ),
                  SizedBox(height: 10.px),
                  Image.asset(
                    icon ?? '',
                    height: currentIndex == index
                        ? selectedIconSize
                        : unselectedIconSize,
                    color:   currentIndex == index
                        ? selectedColor ?? bottomTheme.unselectedItemColor
                        :   unSelectedColor,
                  ),
                  SizedBox(height: 4.px),
                  Text(
                    '$label',
                    textAlign: TextAlign.center,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontFamily: "Outfit",
                      fontWeight: FontWeight.w500,
                      fontSize: currentIndex == index
                          ? selectedFontSize
                          : unSelectedFontSize,
                      color: currentIndex == index
                          ? selectedColor ?? bottomTheme.unselectedItemColor
                          : unSelectedColor,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
