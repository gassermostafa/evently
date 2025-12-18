import 'package:flutter/material.dart';
import 'App_Colors.dart';
import 'App_styles.dart';

class AppThems {
  static final ThemeData lightmode = ThemeData(
    primaryColor: AppColors.primarycolor,
    focusColor: AppColors.whitecolor,
    dividerColor: AppColors.Blackcolor,
      cardColor:  AppColors.greycolor,
      scaffoldBackgroundColor: AppColors.whitecolor,
    textTheme: TextTheme(
      headlineLarge: AppStyles.bold20B,
      headlineMedium: AppStyles.medium16W,
        headlineSmall: AppStyles.medium16Primary,
      titleLarge: AppStyles.medium16B,
        titleMedium: AppStyles.medium16grey

    ),
    bottomSheetTheme: BottomSheetThemeData(
      backgroundColor: AppColors.whitecolor,
    ),
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      backgroundColor: Colors.transparent,
      type: BottomNavigationBarType.fixed,
      elevation: 0,
      selectedItemColor: AppColors.whitecolor,
      unselectedItemColor: AppColors.whitecolor,
      showUnselectedLabels: true,
      selectedLabelStyle: AppStyles.bold12W,
      unselectedLabelStyle: AppStyles.bold12W,
    ),
    floatingActionButtonTheme: FloatingActionButtonThemeData(
      backgroundColor: AppColors.primarycolor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(30),
        side: BorderSide(color: AppColors.whitecolor, width: 4),
      ),
    ),
    appBarTheme: AppBarTheme(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(30),
          bottomRight: Radius.circular(30),
        ),
      ),
    )
  );
  static final ThemeData darktmode = ThemeData(
    primaryColor: AppColors.darkmodcolor,
      focusColor: AppColors.primarycolor,
      dividerColor: AppColors.whitecolor,
cardColor:  AppColors.primarycolor,
      scaffoldBackgroundColor: AppColors.darkmodcolor,
    textTheme: TextTheme(
      headlineLarge: AppStyles.bold20W,
      headlineMedium: AppStyles.medium16W,
      headlineSmall: AppStyles.medium16W,
      titleLarge: AppStyles.medium16W,
      titleMedium: AppStyles.medium16W

    ),
    bottomSheetTheme: BottomSheetThemeData(
      backgroundColor: AppColors.whitecolor,
    ),
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      backgroundColor: Colors.transparent,
      type: BottomNavigationBarType.fixed,
      elevation: 0,
      selectedItemColor: AppColors.whitecolor,
      unselectedItemColor: AppColors.whitecolor,
      showUnselectedLabels: true,
      selectedLabelStyle: AppStyles.bold12W,
      unselectedLabelStyle: AppStyles.bold12W,
    ),
    floatingActionButtonTheme: FloatingActionButtonThemeData(
      backgroundColor: AppColors.darkmodcolor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(30),
        side: BorderSide(color: AppColors.whitecolor, width: 4),
      ),
    ),
      appBarTheme: AppBarTheme(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
            bottomLeft: Radius.circular(30),
            bottomRight: Radius.circular(30),
          ),
        ),
      )
  );
}
