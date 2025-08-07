import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:blitz_trader/Networking/ApiParameters.dart';
import 'package:blitz_trader/Utility/DataBase/SavedData.dart';
import 'package:blitz_trader/app/AppController.dart';
import 'package:blitz_trader/app/routes/app_pages.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
 import 'package:get/get.dart';
 import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:shimmer/shimmer.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import "package:html/parser.dart" show parse;
import 'package:pin_code_fields/pin_code_fields.dart';
import 'package:http/http.dart' as http;

import '../Networking/Models/BannerDataModel.dart';
import 'ColorConstants.dart';
import 'Constants.dart';
import 'ImageConstants.dart';
import 'Utils.dart';

class UIKit {

  static TabBar commonTabBar({
    required TabController tabController,
    required List<Widget> tabs,
    ValueChanged<int>? onTap,
    ScrollPhysics? physics,
    Decoration? indicatorDecoration,
    TabBarIndicatorSize tabBarIndicatorSize = TabBarIndicatorSize.tab,
    TabAlignment tabAlignment = TabAlignment.fill,
    EdgeInsetsGeometry? indicatorPadding,
    EdgeInsetsGeometry? tabPadding,
    double? indicatorWeight,
    Color? indicatorColor,
    Color? selectedLabelColor,
    Color? unselectedLabelColor,
    TextStyle? selectedLabelStyle,
    TextStyle? unselectedLabelStyle,
    bool isScrollable = false,
  }) =>
      TabBar(
        physics: physics ?? const ScrollPhysics(),
        onTap: onTap,
        isScrollable: isScrollable,
        automaticIndicatorColorAdjustment: true,
        indicatorPadding: indicatorPadding ?? EdgeInsets.zero,
        padding: tabPadding ?? EdgeInsets.zero,
        indicatorWeight: indicatorWeight ?? 4.px,
        indicatorColor: indicatorColor,
        labelColor: selectedLabelColor,
        unselectedLabelColor: unselectedLabelColor,
        labelStyle:
        selectedLabelStyle ?? Theme.of(Get.context!).textTheme.bodySmall,
        unselectedLabelStyle:
        unselectedLabelStyle ?? Theme.of(Get.context!).textTheme.bodySmall,
        tabAlignment: tabAlignment,
        indicatorSize: tabBarIndicatorSize,
        indicator: indicatorDecoration,
        dividerColor: Colors.transparent,
        tabs: tabs,
        controller: tabController,
      );

  static Future<void> commonIosAlertDialogBox(
      {required String title,
        String? content,
        String? leftButtonTitle,
        String? rightButtonTitle,
        TextStyle? leftTitleStyle,
        TextStyle? rightTitleStyle,
        TextStyle? titleStyle,
        TextStyle? contentStyle,
        VoidCallback? clickOnLeftButton,
        VoidCallback? clickOnRightButton,
        bool isDismiss = true,
        bool isBackOn = true}) async {
    await showDialog(
      context: Get.context!,
      builder: (context) {
        return WillPopScope(
          onWillPop: () async {
            return isBackOn;
          },
          child: CupertinoAlertDialog(
            title: Text(
              title,
              style: titleStyle ?? Theme.of(Get.context!).textTheme.titleMedium?.copyWith(fontSize: 18.px, fontWeight: FontWeight.bold),
            ),
            content: content != null
                ? Text(
              content,
              style: contentStyle ?? Theme.of(Get.context!).textTheme.titleMedium?.copyWith(fontSize: 14.px, fontWeight: FontWeight.bold),
            )
                : const SizedBox(),
            actions: [
              if (leftButtonTitle != null)
                CupertinoDialogAction(
                  isDefaultAction: true,
                  onPressed: clickOnLeftButton,
                  child: Text(
                    leftButtonTitle,
                    style: leftTitleStyle ?? Theme.of(Get.context!).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold, color: ColorConstants.primary,fontSize: 14.px),
                  ),
                ),
              if (rightButtonTitle != null)
                CupertinoDialogAction(
                  isDefaultAction: true,
                  onPressed: clickOnRightButton,
                  child: Text(
                    rightButtonTitle,
                    style: rightTitleStyle ?? Theme.of(Get.context!).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold, color: ColorConstants.primary,fontSize: 14.px),
                  ),
                ),
            ],
            insetAnimationDuration: const Duration(milliseconds: 500),
          ),
        );
      },
      useSafeArea: true,
      barrierDismissible: isDismiss,
    );
  }


  static Future<void> commonIosExitAppDialog(
      {required VoidCallback clickOnCancel,
        required VoidCallback clickOnExit,
        bool isDismiss = true}) async {

    await commonIosAlertDialogBox(
        title: Constants.textExitDialogTitle.tr,
        content: Constants.textExitDialogContent.tr,
        clickOnLeftButton: clickOnCancel,
        clickOnRightButton: clickOnExit,
        leftButtonTitle: Constants.textCancel.tr,
        rightButtonTitle: Constants.textExitDialogTitle.tr,
        isDismiss: isDismiss);
  }
  static Future<void> logoutDialog(
      {required VoidCallback clickOnLeftBtn,
        required VoidCallback clickOnRight,
        bool isDismiss = true}) async {

    await commonIosAlertDialogBox(
        title: "Logout".tr,
        content: "Are you sure you want to logout?",
        clickOnLeftButton: clickOnLeftBtn,
        clickOnRightButton: clickOnRight,
        leftButtonTitle: "No".tr,
        rightButtonTitle: "Yes".tr,
        isDismiss: isDismiss);
  }

  static Future<void> commonIosPermissionDialog(
      {required VoidCallback clickOnPermission,
        bool isDismiss = false,
        bool isBackOn = false}) async {
    await commonIosAlertDialogBox(
        title: Constants.textPermission,
        content: Constants.textPermissionDialogContent,
        clickOnRightButton: clickOnPermission,
        rightButtonTitle: Constants.textGivePermission,
        isDismiss: isDismiss,
        isBackOn: isBackOn);
  }

  static Future<void> commonIosPickImageDialog(
      {required VoidCallback clickOnCamera,
        required VoidCallback clickOnGallery,
        bool isDismiss = true}) async {
    await commonIosAlertDialogBox(
        title: Constants.textSelectImageTitle.tr,
        content: Constants.textImageDialogContent.tr,
        clickOnLeftButton: clickOnCamera,
        clickOnRightButton: clickOnGallery,
        leftButtonTitle: Constants.textCamera.tr,
        rightButtonTitle: Constants.textGallery.tr,
        isDismiss: isDismiss);
  }



  static Widget commonDivider({
    double? thickness,
    double? endIndent,
    double? indent,
    Color? color,
  }) {
    return Divider(
      color: color ?? ColorConstants.bolder,
      height: 0.px,
      thickness: thickness ?? .2.px,
      endIndent: endIndent ?? Constants.margin,
      indent: indent ?? Constants.margin,
    );
  }
  static PreferredSize commonAppBarView({
    required String title,
    bool isBack = false,
    bool isSearch = false,
    bool isShadow = true,
    bool isSearchReadOnly = false,
    Color? backgroundColor,
    CrossAxisAlignment? crossAxisAlignment,
    MainAxisAlignment? mainAxisAlignment,
    GestureTapCallback? onSearchTap,  // Tap event when TextField is readonly
    GestureTapCallback? onFilterTap,  // Tap event when TextField is readonly
    Function(String)? onChanged,
    Color? bellColor,
    bool isNotificationDot = true,
    bool isNotificationHigh = false,
  }) {
    return PreferredSize(
      preferredSize: Size(double.infinity, isSearch ? 140.px : 70.px),
      child: SafeArea(
        child: Column(
          crossAxisAlignment: crossAxisAlignment ?? CrossAxisAlignment.center,
          mainAxisAlignment: mainAxisAlignment ?? MainAxisAlignment.start,
          children: [
            Container(

              width: double.infinity,
              decoration: BoxDecoration(
                color: backgroundColor ?? Colors.transparent,
                boxShadow: [
                  if (isShadow)
                    BoxShadow(
                      color: ColorConstants.primary.withAlpha((0.05 * 255).toInt()),
                      blurRadius: 10,
                      spreadRadius: 2,
                      offset: Offset(0, 4),
                    ),
                ],
              ),
              child: Column(
                children: [
                  AppBar(
                    toolbarHeight: 60.px,
                    automaticallyImplyLeading: false,
                    backgroundColor: Colors.transparent,
                    scrolledUnderElevation: 0,
                    leadingWidth: isBack ? 40.px : 0.px,
                    titleSpacing: 8.px,
                    leading: isBack
                        ? Row( children: [
                        SizedBox(width: 4.px),
                        IconButton(
                          icon: const Icon(Icons.arrow_back_ios),
                          iconSize: 20.0,
                          onPressed: () => Get.back(),
                        ),
                      ],
                    )
                        : const SizedBox(),
                    title: Row(
                      children: [

                        if(!isBack) Padding(
                          padding:  EdgeInsets.only(right: 8.px),
                          child: Image.asset(ImageConstants.toolbarLogo,height: 50.px,),
                        ) else SizedBox(),
                        Text(
                          title,
                          style: Theme.of(Get.context!).textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.w700,
                            fontSize: 20.px,
                            color: ColorConstants.primaryText,
                          ),
                        ),
                      ],
                    ),
                    actions: [
                      Row(
                        children: [
                          GestureDetector(
                            onTap: () {
                              if (!isNotificationHigh) {
                                Get.toNamed(Routes.NOTIFICATION);
                              }
                            },
                            child: Stack(
                              alignment: Alignment.topRight,
                              children: [
                                SizedBox(
                                  width: 34.px,
                                  height: 34.px,
                                  child: Center(
                                    child: Image.asset(
                                      isNotificationHigh
                                          ? ImageConstants.icNotificationHigh
                                          : ImageConstants.icNotification,
                                      width: 20.px,
                                      height: 20.px,
                                    ),
                                  ),
                                ),
                                if (isNotificationDot)
                                  Container(
                                    height: 10.px,
                                    width: 10.px,
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: ColorConstants.primary,
                                    ),
                                  ),
                              ],
                            ),
                          ),
                          SizedBox(width: 15.px),
                          Container(
                            height: 24.px,
                            width: 24.px,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: Color(0xffbcd7e5),
                            ),
                            child: Center(
                              child: Text(
                                (SavedData.getString(key: ApiParameters.userName) ?? "").isNotEmpty
                                    ? SavedData.getString(key: ApiParameters.userName)![0].toUpperCase()
                                    : "",
                                style: Theme.of(Get.context!).textTheme.titleLarge?.copyWith(
                                  fontWeight: FontWeight.w500,
                                  fontSize: 14.px,
                                  color: ColorConstants.primaryText,
                                ),
                              ),

                            ),
                          ),
                          SizedBox(width: 25.px),
                        ],
                      )
                    ],
                  ),
                  if (isSearch)
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16.px, vertical: 10.px),
                      child: Column(
                        children: [
                          Row(
                            spacing: 12.px,
                            children: [
                              Expanded(
                                child: SizedBox(
                                  height: 35.px,
                                  child: GestureDetector(
                                    onTap: isSearchReadOnly
                                        ? onSearchTap // Calls onTap when readOnly
                                        : null,
                                    child: AbsorbPointer(
                                      absorbing: isSearchReadOnly, // Prevents editing
                                      child: TextField(
                                        onChanged: onChanged,
                                        readOnly: isSearchReadOnly,
                                        style: Theme.of(Get.context!)
                                            .textTheme
                                            .titleSmall
                                            ?.copyWith(fontWeight: FontWeight.w600),
                                        decoration: InputDecoration(
                                          filled: true,
                                          fillColor: ColorConstants.tfFillColor,
                                          hintText: "Search, add Instruments",
                                          hintStyle: Theme.of(Get.context!)
                                              .textTheme
                                              .titleSmall
                                              ?.copyWith(fontSize: 15.px, color: ColorConstants.subText),
                                          prefixIcon: Icon(
                                            Icons.search,
                                            size: 24.px,
                                            color: ColorConstants.subText,
                                          ),
                                          contentPadding:
                                          EdgeInsets.symmetric(vertical: 10.px, horizontal: 10.px),
                                          focusedBorder: OutlineInputBorder(
                                            borderRadius: BorderRadius.circular(4.px),
                                            borderSide: BorderSide(
                                                color: ColorConstants.primary.withOpacity(0.6), width: 1.px),
                                          ),
                                          enabledBorder: OutlineInputBorder(
                                            borderRadius: BorderRadius.circular(4.px),
                                            borderSide: BorderSide(color: ColorConstants.bolder, width: 1.px),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              GestureDetector(
                                onTap: onFilterTap,
                                child: Container(
                                  height: 35.px,
                                  width: 35.px,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                      color: ColorConstants.bolder, // Border color
                                      width: 1.0, // Border width
                                    ),
                                  ),
                                  child: Icon(Icons.filter_list, color: ColorConstants.subText, size: 24.px),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }



/*
  static PreferredSize commonAppBarView({
    required String title,
    bool isBack = true,
    bool isSearch = false,
    Color? backgroundColor,
    CrossAxisAlignment? crossAxisAlignment,
    MainAxisAlignment? mainAxisAlignment,
    GestureTapCallback? onTap,
  }) {
    return PreferredSize(

      preferredSize: Size(double.infinity, isSearch ? 130.px : 74.px),
      child: Column(
        // mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: crossAxisAlignment ?? CrossAxisAlignment.center,
        mainAxisAlignment: mainAxisAlignment ?? MainAxisAlignment.center,
        children: [
          Container(
            decoration: BoxDecoration(
              color: backgroundColor ?? Colors.transparent,
              // color: Colors.red,
              boxShadow: [
                BoxShadow(
                  color: ColorConstants.primary.withAlpha((0.05 * 255).toInt()), // Shadow color with opacity
                  blurRadius: 10, // Softness of the shadow
                  spreadRadius: 2, // How much the shadow spreads
                  offset: Offset(0, 4), // Positive Y offset for bottom shadow only
                ),
              ],
            ),
            child: Column(
               children: [
                AppBar(
                  automaticallyImplyLeading: false,
                  backgroundColor: Colors.transparent, // Keep AppBar background transparent
                  scrolledUnderElevation: 0,
                  title: Row(
                    children: [
                      Text(
                        title,
                        style: Theme.of(Get.context!).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.w700,
                          fontSize: 20.px,
                          color: ColorConstants.primaryText,
                        ),
                      ),
                    ],
                  ),
                  actions: [
                    Row(
                      children: [
                        Container(
                          height: 24.px,
                          width: 24.px,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Color(0xffbcd7e5),
                          ),
                          child: Center(
                            child: Text(
                              "L",
                              style: Theme.of(Get.context!).textTheme.titleLarge?.copyWith(
                                fontWeight: FontWeight.w500,
                                fontSize: 14.px,
                                color: ColorConstants.primaryText,
                              ),
                            ),
                          ),
                        ),
                        SizedBox(width: 15.px),
                        Stack(
                          alignment: Alignment.topRight,
                          children: [
                            SizedBox(
                              width: 34.px,
                              height: 34.px,
                              child: Center(
                                child: Image.asset(
                                  ImageConstants.icNotification,
                                  width: 20.px,
                                  height: 20.px,
                                ),
                              ),
                            ),
                            Container(
                              height: 10.px,
                              width: 10.px,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: ColorConstants.primary,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(width: 25.px),
                      ],
                    )
                  ],
                ),
                if(isSearch)
                  Padding(
                    padding:  EdgeInsets.symmetric( horizontal:  16.px,vertical: 10.px),
                    child: SizedBox(
                      height: 35.px,
                      child: Row(
                        children: [
                          TextField(
                            style: Theme.of(Get.context!)
                                .textTheme
                                .titleSmall
                                ?.copyWith(fontWeight: FontWeight.w600),

                            decoration: InputDecoration(
                              filled: true,
                              fillColor: ColorConstants.tfFillColor,
                              hintText: "Search, add Instruments",
                              hintStyle: Theme.of(Get.context!)
                                  .textTheme
                                  .titleSmall
                                  ?.copyWith(fontSize: 15.px, color: ColorConstants.subText),
                              prefixIcon: Icon(
                                Icons.search,
                                size: 24.px,
                                color: ColorConstants.subText,
                              )
                              ,
                              contentPadding: EdgeInsets.symmetric(vertical: 10.px, horizontal: 10.px),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(4.px),
                                borderSide: BorderSide(color: ColorConstants.primary.withOpacity(0.6), width: 1.px),
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(4.px),
                                borderSide: BorderSide(color: ColorConstants.bolder, width: 1.px),
                              ),

                            ),
                          ),
                        ],
                      ),
                    ),
                  )
              ],

            ),
          ),
        ],
      ),
    );
  }
*/



  static Widget commonBG(context, firstChild, secondChild) {
    var mqHeight = Utils.getDeviceSize();
    var mqWidth = MediaQuery.of(context).size.width;
    return Container(
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage(ImageConstants.appIcon),
          fit: BoxFit.cover,
        ),
      ),
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          systemOverlayStyle: const SystemUiOverlayStyle(statusBarColor: Colors.transparent),
          toolbarHeight: 0,
        ),
        extendBodyBehindAppBar: true,
        backgroundColor: Colors.transparent,
        resizeToAvoidBottomInset: false,
        body: SafeArea(
          bottom: false,
          child: Stack(
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16.px),
                      child: firstChild,
                    ),
                  ),
                  SizedBox(
                    height: mqHeight * 0.67,
                    child: UIKit.commonShadowContainer(
                      context,
                      child: Material(
                        borderRadius: BorderRadius.only(topRight: Radius.circular(50.px)),
                        color: ColorConstants.surface,
                        child: Padding(
                          padding: EdgeInsets.symmetric(horizontal: 16.px),
                          child: secondChild,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              Positioned(
                right: mqWidth * 0.12,
                top: mqHeight * 0.04,
                child: Image.asset(
                  ImageConstants.appIcon,
                  height: mqHeight * 0.34,
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  static Widget commonCard({
    required Widget child,
    double? radius,
    double? height,
    double? width,
    Color? bgColor,
    EdgeInsetsGeometry? margin,
  }) {
    return SizedBox(
      height: height,
      width: width,
      child: Card(
        color: bgColor,
        margin: margin ?? EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(radius ?? 24.px),
        ),
        elevation: 0,
        child: child,
      ),
    );
  }

  static Widget commonCheckBoxView({
    required bool changeValue,
    required ValueChanged<bool?>? onChanged,
    OutlinedBorder? shape,
    Color? activeFillColor,
    Color? checkColor,
    Color? borderColor,
    double? height,
    double? width,
    VisualDensity? visualDensity,
  }) => SizedBox(
            height: height ?? 24.px,
            width: width ?? 24.px,
            child: Checkbox(
              visualDensity: visualDensity ?? VisualDensity(horizontal: -4.px, vertical: -4.px),
              value: changeValue,
              onChanged: onChanged,
              activeColor: activeFillColor ?? Theme.of(Get.context!).colorScheme.primary,
              checkColor: checkColor ?? Theme.of(Get.context!).colorScheme.surface,
              splashRadius: 24.px,
              side: BorderSide(
                color: borderColor ?? Theme.of(Get.context!).colorScheme.onSurface,
                width: 1.px,
              ),
              shape: shape ?? RoundedRectangleBorder(borderRadius: BorderRadius.circular(4.px)),
            ),
          );

  static Widget commonShadowContainer(context, {
    required Widget child,
    EdgeInsetsGeometry? padding,
    EdgeInsetsGeometry? margin,
    Color? color,
    Color? shadowColor,
    double? width,
    double? height,
    double? borderRadius,
    double spreadRadius = -4,
    double blurRadius = 10,
    double opacity = 0.1,
    Offset? offset,
  }) {
    return Container(
      width: width,
      height: height,
      padding: padding,
      margin: margin,
      clipBehavior: Clip.none,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.only(
            topRight: Radius.circular(50.px), topLeft: Radius.circular(50.px)),
        // borderRadius: BorderRadius.only(topRight: Radius.circular(50.px)),
        color: color ?? Theme.of(context).colorScheme.primary,
        boxShadow: [
          BoxShadow(
            color: shadowColor ?? const Color(0xff121212).withOpacity(0.2),
            spreadRadius: spreadRadius,
            blurRadius: blurRadius,
            offset: offset ?? const Offset(8, -3),
          ),
        ],
      ),
      child: child,
    );
  }

  static Widget commonEB(context, {
    double? height,
    double? width,
    EdgeInsetsGeometry? buttonMargin,
    EdgeInsetsGeometry? contentPadding,
    double? borderRadius,
    Color? splashColor,
    bool wantContentSizeButton = false,
    Color? buttonColor,
    double? elevation,
    bool showProgressBar = false,
    required VoidCallback onPressed,
    double? buttonFontSize,
    required String text,
    Widget? child,
  }) {
    return SizedBox(
      height: wantContentSizeButton ? height : 46.px,
      width: wantContentSizeButton ? width : double.infinity,
      child: ElevatedButton(
        onPressed: onPressed,

        style: ElevatedButton.styleFrom(
          elevation: elevation ?? 0.px,
          padding: contentPadding,
          // minimumSize: Size(width ?? double.infinity, height ?? 46.px),
          // maximumSize: Size(width ?? double.infinity, height ?? 46.px),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.all(
              Radius.circular(borderRadius ?? 4.px),
            ),
          ),
          backgroundColor: buttonColor ?? ColorConstants.primary,
          foregroundColor: splashColor ?? ColorConstants.background,
          shadowColor: Colors.black,
        ),
        child: !showProgressBar
            ? child ?? Text(
                text,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: ColorConstants.surface,
                    fontWeight: FontWeight.w600,
                    fontSize: buttonFontSize ?? 14.px),
              )
            : SizedBox(
                height: 20.px,
                width: 20.px,
                child: CircularProgressIndicator(
                  color: ColorConstants.surface,
                  backgroundColor: ColorConstants.bolder,
                ),
              ),
      ),
    );
  }

  static Widget commonOutlineButton(context, {
    double? height,
    double? width,
    EdgeInsetsGeometry? buttonMargin,
    EdgeInsetsGeometry? contentPadding,
    double? borderRadius,
    Color? splashColor,
    bool wantContentSizeButton = false,
    Color? buttonColor,
    double? elevation,
    bool showProgressBar = false,
    double? buttonFontSize,
    required VoidCallback onPressed,
    required String text,
  }) {
    return OutlinedButton(
      onPressed: onPressed,
      style: OutlinedButton.styleFrom(
        elevation: elevation ?? 0.px,
        padding: contentPadding,
        side: BorderSide(
          color: ColorConstants.primary,
          width: 1.px
        ),
        shape: RoundedRectangleBorder(
          borderRadius:BorderRadius.all(Radius.circular(borderRadius ?? 6.px),
          ),
        ),
        minimumSize: Size(width ?? double.infinity, height ?? 46.px),
        shadowColor: Colors.black,
      ),
      child: !showProgressBar
          ? Text(
            text,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
              color: ColorConstants.primary,
              fontWeight: FontWeight.w600,
              fontSize: buttonFontSize
            ),
          )
          : SizedBox(
             height: 20.px,
             width: 20.px,
             child: CircularProgressIndicator(color: ColorConstants.primary),
      ),
    );
  }

  static Widget textButton(context , {
    double? fontSize ,
    required VoidCallback onPressed,
    required String text,
  }) => InkWell(
    highlightColor: Colors.transparent,
    splashColor: Colors.transparent,
    onTap: ()  {onPressed();},
    child: Text(
      text,
      style: Theme.of(context).textTheme.titleSmall?.copyWith(color: ColorConstants.primary, fontWeight: FontWeight.w500,fontSize: fontSize ?? 14.px),
    ),
  );

  static Widget myCommonTabBarView({
    required String tabBarValue,
    required String tab1ButtonText,
    required String tab2ButtonText,
    required VoidCallback tab1ButtonOnPressed,
    required VoidCallback tab2ButtonOnPressed,
    double? borderRadius,
  }) {
    return AnimatedContainer(
      height: 44.px,
      width: double.infinity,
      // padding: EdgeInsets.symmetric(horizontal: 6.px),
      // decoration: BoxDecoration(borderRadius: BorderRadius.circular(6.px)),
      duration: const Duration(milliseconds: 1500),
      child: Row(
        children: [
          tabBarValue != tab1ButtonText
           ? InkWell(
               onTap: tab1ButtonOnPressed,
               child: Text(
                 tab1ButtonText,
                 style: Theme.of(Get.context!).textTheme.titleMedium?.copyWith(fontSize: 14.px),
               ),
             )
           : SizedBox(
                  height: 34.px,
                  width: 148.px,
                  child: UIKit.commonEB(
                    Get.context,
                    onPressed: tab1ButtonOnPressed,
                    text: tab1ButtonText,
                    buttonFontSize: 14.px,
                    contentPadding: EdgeInsets.zero,
                  ),
                ),
          SizedBox(width: 14.px),
          tabBarValue != tab2ButtonText
            ? InkWell(
                onTap: tab2ButtonOnPressed,
                child: Text(
                  tab2ButtonText,
                  style: Theme.of(Get.context!).textTheme.titleMedium?.copyWith(fontSize: 14.px),
                ),
              )
            : SizedBox(
                  height: 34.px,
                  width: 148.px,
                  child: UIKit.commonEB(
                    Get.context,
                    onPressed: tab2ButtonOnPressed,
                    text: tab2ButtonText,
                    buttonFontSize: 14.px,
                    contentPadding: EdgeInsets.zero,
                  ),
                ),
        ],
      ),
    );
  }

  static Widget commonDisableEB(context, {
    double? height,
    double? width,
    EdgeInsetsGeometry? buttonMargin,
    EdgeInsetsGeometry? contentPadding,
    double? borderRadius,
    Color? splashColor,
    bool wantContentSizeButton = false,
    Color? buttonColor,
    double? elevation,
    bool showProgressBar = false,
    required String text,
  }) {
    return Container(
      height: wantContentSizeButton ? height : 46.px,
      width: wantContentSizeButton ? width : double.infinity,
      margin: buttonMargin,
      decoration: BoxDecoration(
        color: buttonColor ?? ColorConstants.primary.withOpacity(.5),
        borderRadius: BorderRadius.circular(borderRadius ?? 6.px),
      ),
      child: Center(
        child: Text(
          text,
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
             color: ColorConstants.surface,
             fontWeight: FontWeight.w600,
           ),
        ),
      ),
    );
  }



  static Widget textField(
      BuildContext context,
       {
         dynamic minHeight,
        String? heading,
        double? elevation,
        String? hintText,
        EdgeInsetsGeometry? contentPadding,
        TextEditingController? controller,
        int? maxLines = 1,
        double? cursorHeight,
        bool wantBorder = true,
        ValueChanged<String>? onChanged,
        FormFieldValidator<String>? validator,
        Color? fillColor,
        Color? initialBorderColor,
        double? initialBorderWidth,
        TextInputType? keyboardType,
        double? borderRadius,
        TextStyle? hintStyle,
        int? maxLength,
        Widget? suffixWidget,
        TextStyle? style,
        VoidCallback? onTap,
        TapRegionCallback? onTapOutside,
        VoidCallback? suffixOnTap,
        String prefixValue = "",
        String suffixValue = "",
        FocusNode? focusNode,
        List<TextInputFormatter>? inputFormatters,
        TextCapitalization textCapitalization = TextCapitalization.none,
        bool autofocus = false,
        bool readOnly = false,
        bool obscureText = false,
        bool filled = false,
        bool enabled = true,
        bool isOutlineInputBorder = true,
        InputBorder? disabledBorder,
        InputBorder? border,
        InputBorder? enabledBorder,
        InputBorder? focusedErrorBorder,
        InputBorder? errorBorder,
        Color? cursorColor,
        Color? errorTextColor,
      }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (heading != null)
          Padding(
            padding: EdgeInsets.only(bottom: 8.px),
            child: Text(
              heading,
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w700,
                  fontSize: 16.px,
                  color: ColorConstants.text),
            ),
          ),
        Container(
          constraints: BoxConstraints(minHeight: minHeight ?? 50.px), // Prevent shrinking
          child: TextFormField(
            enableSuggestions: true,
            controller: controller,
            focusNode: focusNode,
            onChanged: onChanged,
            validator: validator,
            maxLength: maxLength,
            maxLines: maxLines,
            buildCounter: (context, {required currentLength, required isFocused, maxLength}) => null,
            keyboardType: keyboardType ?? TextInputType.streetAddress,
            readOnly: readOnly,
            cursorColor: cursorColor ?? ColorConstants.text,
            obscureText: obscureText,
            autofocus: autofocus,
            inputFormatters: keyboardType == TextInputType.number
                ? <TextInputFormatter>[FilteringTextInputFormatter.digitsOnly]
                : inputFormatters,
            onTap: onTap,
            textCapitalization: textCapitalization,
            style: style ?? Theme.of(context).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600),
            decoration: InputDecoration(
              filled: true,
              fillColor: fillColor ?? ColorConstants.tfFillColor,
              errorStyle: Theme.of(context).textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.w400,
                color: errorTextColor ?? Theme.of(context).colorScheme.error,
                fontSize: 12.px,
              ),
              hintText: hintText,
              enabled: enabled,
              suffixIcon: suffixValue.isNotEmpty
                  ? Padding(
                padding: EdgeInsets.all(14.px),
                child: InkWell(
                  onTap: suffixOnTap,
                  highlightColor: Colors.transparent,
                  splashColor: Colors.transparent,
                  child: Image.asset(
                    suffixValue,
                    width : 20.px,
                    height : 20.px,
                    color: ColorConstants.subText,
                  ),
                ),
              )
                  : suffixWidget,
              prefixIcon: prefixValue.isNotEmpty
                  ? Padding(
                padding: EdgeInsets.all(14.px),
                child: Image.asset(
                  prefixValue,
                  width: 18.px,
                  height: 18.px,
                  color: wantBorder ? (filled ? ColorConstants.background : null) : null,
                ),
              )
                  : null,
              contentPadding: contentPadding ?? EdgeInsets.symmetric(vertical: 10.px, horizontal: 10.px),
              hintStyle: hintStyle ??
                  Theme.of(context).textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w500,
                    fontSize: 15.px,
                    color: ColorConstants.subText,
                  ),
              focusedBorder: isOutlineInputBorder
                  ? OutlineInputBorder(
                borderRadius: BorderRadius.circular(borderRadius ?? 4.px),
                borderSide: wantBorder
                    ? BorderSide(color: cursorColor ?? ColorConstants.primary.withOpacity(0.6), width: initialBorderWidth ?? 1.px)
                    : BorderSide.none,
              )
                  : UnderlineInputBorder(
                borderSide: wantBorder
                    ? BorderSide(color: cursorColor ?? ColorConstants.primary.withOpacity(0.6), width: initialBorderWidth ?? 1.px)
                    : BorderSide.none,
              ),
              disabledBorder: disabledBorder ??
                  (isOutlineInputBorder
                      ? OutlineInputBorder(
                    borderRadius: BorderRadius.circular(borderRadius ?? 4.px),
                    borderSide: wantBorder ? BorderSide(color: ColorConstants.bolder, width: 1.px) : BorderSide.none,
                  )
                      : UnderlineInputBorder(
                    borderSide: wantBorder ? BorderSide(color: ColorConstants.bolder, width: 1.px) : BorderSide.none,
                  )),
              border: border ??
                  (isOutlineInputBorder
                      ? OutlineInputBorder(
                    borderRadius: BorderRadius.circular(borderRadius ?? 4.px),
                    borderSide: wantBorder ? BorderSide(color: ColorConstants.bolder, width: 1.px) : BorderSide.none,
                  )
                      : UnderlineInputBorder(
                    borderSide: wantBorder ? BorderSide(color: ColorConstants.bolder, width: 1.px) : BorderSide.none,
                  )),
              enabledBorder: enabledBorder ??
                  (isOutlineInputBorder
                      ? OutlineInputBorder(
                    borderRadius: BorderRadius.circular(borderRadius ?? 4.px),
                    borderSide: wantBorder ? BorderSide(color: ColorConstants.bolder, width: initialBorderWidth ?? 1.px) : BorderSide.none,
                  )
                      : UnderlineInputBorder(
                    borderSide: wantBorder ? BorderSide(color: ColorConstants.bolder, width: initialBorderWidth ?? 1.px) : BorderSide.none,
                  )),
              focusedErrorBorder: focusedErrorBorder ??
                  (isOutlineInputBorder
                      ? OutlineInputBorder(
                    borderRadius: BorderRadius.circular(borderRadius ?? 4.px),
                    borderSide: wantBorder ? BorderSide(color: ColorConstants.error, width: 1.px) : BorderSide.none,
                  )
                      : UnderlineInputBorder(
                    borderSide: wantBorder ? BorderSide(color: ColorConstants.error, width: 1.px) : BorderSide.none,
                  )),
              errorBorder: errorBorder ??
                  (isOutlineInputBorder
                      ? OutlineInputBorder(
                    borderRadius: BorderRadius.circular(borderRadius ?? 4.px),
                    borderSide: wantBorder ? BorderSide(color: ColorConstants.error, width: 1.px) : BorderSide.none,
                  )
                      : UnderlineInputBorder(
                    borderSide: wantBorder ? BorderSide(color: ColorConstants.error, width: 1.px) : BorderSide.none,
                  )),
            ),
          ),
        ),
      ],
    );
  }


  ///flutter pub add carousel_slider :- For Banner
  static Widget commonBannerView({
    required List<Banners> imageList,
    EdgeInsetsGeometry? padding,
    // required Function(int index, CarouselPageChangedReason reason)?onPageChanged,
    // CarouselController? carouselController,
    double? height,
    double? borderRadius,
    bool autoPlay = true,
    bool isIndicator = true,
    double? indicatorHeight,
    double? indicatorWidth,
    double? indicatorBottomPadding,
    double? indicatorSpace,
    double? indicatorCornerRadius,
    Color? indicatorActiveColor,
    required PageController controller,
    Color? indicatorInactiveColor,
    int indicatorAnimationDuration = 100,
    GestureTapCallback? onTap,
    String? errorImage,
  }) => Column(
        children: [
          SizedBox(
            height: height,
            child: PageView.builder(
                controller: controller,
                itemCount: imageList.length,
                itemBuilder: (context, index) {
                  return imageList.isNotEmpty
                      ? Padding(
                          padding: padding ?? EdgeInsets.zero,
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(borderRadius ?? 12.px),
                            child: Material(
                               child: SizedBox(
                                child: UIKit.commonNetworkImageView(
                                  path: imageList[index].imageUrl ?? "",
                                  isAssetImage: false,
                                  fit: BoxFit.contain,
                                  width: double.infinity,
                                  height: height ?? 150.px,
                                  onTap: onTap,
                                  errorImage: errorImage
                                ),
                              ),
                            ),
                          ),
                        )
                      : UIKit.commonShimmerViewForImage(
                          context: Get.context!,
                          height: height,
                          backgroundColor: Colors.grey.withOpacity(.1),
                          radius: 12.px,
                        );
                }),
          ),
          /*CarouselSlider(
            items: imageList.isNotEmpty
                ? imageList.map((image) {
              return Padding(
                padding: padding ?? EdgeInsets.zero,
                child: ClipRRect(
                  borderRadius:
                  BorderRadius.circular(borderRadius ?? 12.px),
                  child: Material(
                    color: Colors.grey.withOpacity(.1),
                    child: SizedBox(child: UIKit.commonNetworkImageView(
                        path: image,
                        isAssetImage: false,
                        fit: BoxFit.cover,
                        width: double.infinity,
                        height: height ?? 145.px),),
                  ),
                ),
              );
            }).toList()
                : [
              UIKit.commonShimmerViewForImage(
                context: Get.context!,
                height: height,
                backgroundColor: Colors.grey.withOpacity(.1),
                radius: 12.px,)
            ],
            carouselController: carouselController,
            options: CarouselOptions(
              autoPlay: autoPlay,
              height: height ?? 145.px,
              viewportFraction: 1.px,
              autoPlayCurve: Curves.fastOutSlowIn,
              // enlargeCenterPage: true,
              // pageSnapping: true,
              onPageChanged: onPageChanged,
            ),
          ),*/
          if (isIndicator)
            SizedBox(
              height: 5.px,
            ),
          if (isIndicator)
            UIKit.commonBannerIndicatorView(
                pageController: controller,
                length: imageList.length,
                height: indicatorHeight,
                width: indicatorWidth,
                activeColor: indicatorActiveColor,
                inactiveColor: indicatorInactiveColor,
                bottomPadding: indicatorBottomPadding,
                animationDuration: indicatorAnimationDuration,
                cornerRadius: indicatorCornerRadius,
                space: indicatorSpace),
          /* BannerCarousel(
              pageController: controller,
              activeColor: ColorConstants.primary,
              viewportFraction: 1.px,
              onPageChanged: onPageChanged,
              height: height ?? 145.px,
              margin: EdgeInsets.zero,
              animation: true,
              customizedBanners: imageList.isNotEmpty
                  ? imageList.map((image) {
                      return Padding(
                        padding: padding ?? EdgeInsets.zero,
                        child: ClipRRect(
                          borderRadius:
                              BorderRadius.circular(borderRadius ?? 12.px),
                          child: Material(
                            color: Colors.grey.withOpacity(.1),
                            child: SizedBox(
                              child: UIKit.commonNetworkImageView(
                                  path: image,
                                  isAssetImage: false,
                                  fit: BoxFit.cover,
                                  width: double.infinity,
                                  height: height ?? 145.px),
                            ),
                          ),
                        ),
                      );
                    }).toList()
                  : [
                      UIKit.commonShimmerViewForImage(
                        context: Get.context!,
                        height: height,
                        backgroundColor: Colors.grey.withOpacity(.1),
                        radius: 12.px,
                      )
                    ]
          ),*/
        ],
      );

  ///flutter pub add carousel_indicator :- For Banner Indicator
  static Widget commonBannerIndicatorView({
    required int length,
    int animationDuration = 300,
    double? height,
    double? width,
    double? bottomPadding,
    double? space,
    double? cornerRadius,
    Color? activeColor,
    required PageController pageController,
    Color? inactiveColor,
  }) => Padding(
        padding: EdgeInsets.only(bottom: bottomPadding ?? 12.px),
        child: SmoothPageIndicator(
          controller: pageController,
          count: length > 0 ? length : 1,
          axisDirection: Axis.horizontal,
          effect: ExpandingDotsEffect(
            activeDotColor: ColorConstants.primary,
            dotColor: const Color(0xffD9D9D9),
            dotHeight: 4.px,
            dotWidth: 4.px,
            radius: 10.px,
            spacing: 4.px,
          ),
        ),
      );

  static Widget commonNetworkImageView({
    required String path,
    bool isAssetImage = false,
    double? height,
    double? width,
    double? radius,
    Color? color,
    BoxFit fit = BoxFit.cover,
    GestureTapCallback? onTap,
    ImageLoadingBuilder? loadingBuilder,
    Duration? shimmerDuration,
    Color? shimmerBackgroundColor,
    Color? shimmerMovementColor,
    String? errorImage,
  }) => InkWell(
           onTap: onTap,
           borderRadius: BorderRadius.circular(radius ?? 0.px),
           child: ClipRRect(
            borderRadius: BorderRadius.circular(radius ?? 0.px),
            child: isAssetImage
              ? Image.asset(
                  path,
                  height: height,
                  width: width,
                  color: color,
                  fit: fit,
                )
              : Image.network(
                  path,
                  height: height,
                  width: width,
                  color: color,
                  fit: fit,
                  errorBuilder: (context, error, stackTrace) => Image.asset(
                    errorImage ?? ImageConstants.appIcon,
                    height: height,
                    // cacheWidth: 536,
                    // Specify the desired width
                    // cacheHeight: 262,
                    width: width,
                    color: color,
                  ),
                  // loadingBuilder: loadingBuilder ?? (context, child, loadingProgress) {
                  //       if (loadingProgress == null) {
                  //         return UIKit.commonShimmerViewForImage(
                  //             context: context,
                  //             height: height,
                  //             width: width,
                  //             radius: radius,
                  //             backgroundColor: shimmerBackgroundColor,
                  //             duration: shimmerDuration,
                  //             movementColor: shimmerMovementColor);
                  //       }
                  //       return child;
                  //     },
                  loadingBuilder: (BuildContext context, Widget child, ImageChunkEvent? loadingProgress) {
                     if (loadingProgress == null) return child;
                     return UIKit.commonShimmerViewForImage(
                       context: Get.context!,
                       height: height,
                       backgroundColor: Colors.grey.withOpacity(.1),
                       radius: 12.px,
                     );
                   },
                ),
        ),
      );



  // static Widget commonNetworkImageView({
  //   required String path,
  //   bool isAssetImage = false,
  //   double? height,
  //   double? width,
  //   double? radius,
  //   Color? color,
  //   BoxFit fit = BoxFit.cover,
  //   GestureTapCallback? onTap,
  //   Duration? shimmerDuration,
  //   Color? shimmerBackgroundColor,
  //   Color? shimmerMovementColor,
  //   String? errorImage,
  // }) =>
  //     InkWell(
  //       onTap: onTap,
  //       borderRadius: BorderRadius.circular(radius ?? 0),
  //       child: ClipRRect(
  //         borderRadius: BorderRadius.circular(radius ?? 0),
  //         child: isAssetImage
  //             ? Image.asset(
  //           path,
  //           height: height,
  //           width: width,
  //           color: color,
  //           fit: fit,
  //         )
  //             : path.endsWith('.svg')
  //             ? SvgPicture.network(
  //           path,
  //           height: height,
  //           width: width,
  //           fit: fit,
  //           placeholderBuilder: (context) => UIKit.commonShimmerViewForImage(
  //             context: context,
  //             height: height,
  //             width: width,
  //             radius: radius,
  //             backgroundColor: shimmerBackgroundColor,
  //             duration: shimmerDuration,
  //             movementColor: shimmerMovementColor,
  //           ),
  //         )
  //             : CachedNetworkImage(
  //           imageUrl: path,
  //           height: height,
  //           width: width,
  //           fit: fit,
  //           color: color,
  //           placeholder: (context, url) => UIKit.commonShimmerViewForImage(
  //             context: context,
  //             height: height,
  //             width: width,
  //             radius: radius,
  //             backgroundColor: shimmerBackgroundColor,
  //             duration: shimmerDuration,
  //             movementColor: shimmerMovementColor,
  //           ),
  //           errorWidget: (context, url, error) => Image.asset(
  //             errorImage ?? 'assets/image/default_image.jpg',
  //             height: height,
  //             width: width,
  //             color: color,
  //             fit: BoxFit.cover,
  //           ),
  //         ),
  //       ),
  //     );

  static Widget commonShimmerViewForImage({
    double? width,
    double? height,
    double? radius,
    required BuildContext context,
    Duration? duration,
    Color? backgroundColor,
    Color? movementColor,
  }) {
    bool isDark = true;
    if (Theme.of(context).brightness == Brightness.light) isDark = false;
    return Shimmer.fromColors(
      period: duration ?? const Duration(milliseconds: 2000),
      baseColor: backgroundColor ?? (isDark ? Theme.of(context).colorScheme.primary.withOpacity(0.2) : Colors.grey.withOpacity(0.2)),
      highlightColor: movementColor ?? Theme.of(context).colorScheme.surface.withOpacity(0.02),
      enabled: true,
      child: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          color: isDark
              ? Theme.of(context).primaryColor
              : Theme.of(context).colorScheme.background, //without this color shimmer not work
          borderRadius: BorderRadius.circular(radius ?? 5.px),
        ),
      ),
    );
  }

  static Widget commonGridView({
    required int length,
    required Widget Function(int index) child,
    EdgeInsetsGeometry? externalPadding,
    ScrollController? scrollController,
  }) => SingleChildScrollView(
    padding: externalPadding ?? EdgeInsets.only(top: Constants.margin / 4, bottom: Constants.margin + Constants.margin),
    controller: scrollController,
    physics: const ScrollPhysics(),
    child: Wrap(
      children: List.generate(length, child),
    ),
  );

  static String cartCount = '0';





  static Widget commonBackButtonView() => GestureDetector(
    onTap: () => Get.back(),
    child: Container(
      height: 40.px,
      width: 40.px,
      margin: EdgeInsets.only(top: 10.px),
      decoration: BoxDecoration(
       color: ColorConstants.surface,
       shape: BoxShape.circle
      ),
      child: Center(
        child: Image.asset(
          'assets/icons/arrow_back.png',
          width: 16.px,
          height: 14.px,
        ),
      ),
    ),
  );



  static Future<bool> checkVideoUrl(String url) async {
    try {
      final response = await http.head(Uri.parse(url));
      //print('response.statusCode:::: ${response.statusCode}');
      if (response.statusCode == 200) {
        return true;
      }
      else if(response.statusCode == 404) {
        return false;
      }
      else{
        return false;
      }
    } catch (e) {
      //print('object');
      return false; // Handle any other errors, such as network issues
    }
  }

  static Widget ytLogoView({required Widget widget}) => Stack(
    alignment: Alignment.center,
    children: [
      widget,
      UIKit.commonNetworkImageView(
          path: 'assets/images/you_tube_img.png',
          isAssetImage: true,
          width: 74.px,
          height: 50.px,
          radius: 10.px,
          fit: BoxFit.contain
      ),
    ],
  );

  static String extractTextFromHtml({required String htmlString}) {
    final htmlDocument = parse(htmlString);
    return parse(htmlDocument.body!.text).documentElement!.text;
  }

  static Widget noDataFoundView({String? text}) {
    return Center(
      child: text == '1'
          ? SizedBox(
            height: 30.px,
            width: 30.px,
            child: CircularProgressIndicator(
              color: ColorConstants.primary,
              backgroundColor: ColorConstants.background,
              strokeWidth: 3.px,
            ),
          )
          : Text(
        text == '1'
            ? 'Wait for api response....'
            : text == '2'
             ? 'Something went wrong!'
             : text == '3'
              ? 'No network connection!'
              : text ?? 'No data found',
        style: TextStyle(fontSize: 20.px, color: ColorConstants.primary, fontWeight: FontWeight.bold),
        textAlign: TextAlign.center,
      ),
    );
  }

  static Widget otpView({
    MainAxisAlignment mainAxisAlignment = MainAxisAlignment.spaceBetween,
    PinCodeFieldShape shape = PinCodeFieldShape.box,
    TextInputType keyboardType = TextInputType.number,
    List<TextInputFormatter>? inputFormatters,
    TextEditingController? controller,
    ValueChanged<String>? onChanged,
    ValueChanged<String>? onCompleted,
    String? hintCharacter,
    int length = 6,
    double? height,
    double? width,
    double? borderRadius,
    double? borderWidth,
    bool readOnly = false,
    bool autoFocus = false,
    bool enableActiveFill = true,
    bool enablePinAutofill = true,
    bool autoDismissKeyboard = false,
    TextStyle? textStyle,
    Color? cursorColor,
    Color? inactiveColor,
    Color? inactiveFillColor,
    Color? activeColor,
    Color? activeFillColor,
    Color? selectedColor,
    Color? selectedFillColor,
    FormFieldValidator<String>? validator,
  }) {
    return PinCodeTextField(
      length: length,
      mainAxisAlignment: mainAxisAlignment,
      textInputAction: TextInputAction.go,
      appContext: Get.context!,
      cursorHeight: 20.px,
      cursorColor: cursorColor ?? Theme.of(Get.context!).colorScheme.primary,
      autoFocus: autoFocus,
      keyboardType: keyboardType,
      inputFormatters: inputFormatters ?? <TextInputFormatter>[FilteringTextInputFormatter.digitsOnly],
      readOnly: readOnly,
      textStyle: textStyle ??
          Theme.of(Get.context!).textTheme.titleMedium?.copyWith(
            color: Theme.of(Get.context!).colorScheme.onSurface,
            fontWeight: FontWeight.w500,
            fontSize: 16.px,
          ),
      autoDisposeControllers: false,
      enabled: true,
      animationType: AnimationType.fade,
      hintCharacter: hintCharacter ?? "0",
      hintStyle: textStyle ??
          Theme.of(Get.context!).textTheme.titleMedium?.copyWith(
            color: ColorConstants.subText,
            fontSize: 16.px,
          ),
      scrollPadding: EdgeInsets.zero,
      validator: validator,
      errorTextMargin: EdgeInsets.only(top: 55.px),
      pinTheme: PinTheme(
        fieldOuterPadding: EdgeInsets.symmetric(horizontal: 8.px), // Adjust space between PIN blocks
        inactiveBorderWidth: 1.px,
        errorBorderColor: Colors.red,
        errorBorderWidth: 1.px,
        inactiveColor: inactiveColor ?? ColorConstants.bolder,
        inactiveFillColor: inactiveFillColor ?? ColorConstants.tfFillColor,
        selectedColor: selectedColor ?? Theme.of(Get.context!).colorScheme.primary,
        selectedFillColor: selectedFillColor ?? ColorConstants.tfFillColor,
        activeColor: activeColor ?? Theme.of(Get.context!).colorScheme.primary,
        activeFillColor: activeFillColor ?? ColorConstants.tfFillColor,
        shape: shape,
        disabledBorderWidth: 1.px,
        disabledColor: ColorConstants.bolder,
        fieldWidth: width ?? 35.px,
        fieldHeight: height ?? 35.px,
        borderWidth: borderWidth ?? 1.px,
        selectedBorderWidth: 1.px,
        activeBorderWidth: 1.px,
        borderRadius: BorderRadius.circular(borderRadius ?? 10.px),
      ),
      enableActiveFill: shape == PinCodeFieldShape.box || shape == PinCodeFieldShape.circle,
      onTap: () {
        FocusScope.of(Get.context!).requestFocus();
      },
      controller: controller,
      onChanged: onChanged,
      enablePinAutofill: enablePinAutofill,
      onCompleted: onCompleted,
      autoDismissKeyboard: autoDismissKeyboard,
      beforeTextPaste: (text) {
        return true;
      },
    );
  }

}

class MySeparator extends StatelessWidget {
  const MySeparator({super.key, this.height = 1, this.color = Colors.black});

  final double height;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        final boxWidth = constraints.constrainWidth();
        const dashWidth = 4.0;
        final dashHeight = height;
        final dashCount = (boxWidth / (2 * dashWidth)).floor();
        return Flex(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          direction: Axis.horizontal,
          children: List.generate(dashCount, (_) {
            return SizedBox(
              width: dashWidth,
              height: dashHeight,
              child: DecoratedBox(
                decoration: BoxDecoration(color: color),
              ),
            );
          }),
        );
      },
    );
  }
}

class MyVerticalSeparator extends StatelessWidget {
  const MyVerticalSeparator(
      {super.key, this.width = 1, this.color = Colors.black});

  final double width;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        final boxHeight = constraints.constrainHeight();
        const dashHeight = 2.0;
        final dashWidth = width;
        final dashCount = (boxHeight / (2 * dashHeight)).floor();
        return Flex(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          direction: Axis.vertical,
          children: List.generate(dashCount, (_) {
            return SizedBox(
              width: dashWidth,
              height: dashHeight,
              child: DecoratedBox(
                decoration: BoxDecoration(color: color),
              ),
            );
          }),
        );
      },
    );
  }
}
