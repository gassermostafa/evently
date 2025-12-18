import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:testevent/home_page/tabs/profile/language/LanguageButtomSheet.dart';
import 'package:testevent/home_page/tabs/profile/theme/ThemeBottomSheet/ThemeBottomSheet.dart';
import 'package:testevent/home_page/tabs/widgets/customElevatedButton.dart';
import 'package:testevent/utiles/App_Assets.dart';
import 'package:testevent/utiles/App_Colors.dart';
import 'package:testevent/utiles/App_routs.dart';
import 'package:testevent/utiles/App_styles.dart';
import '../../../Providers/AppThemeProvider.dart';

class ProfileTabs extends StatefulWidget {
  const ProfileTabs({super.key});

  @override
  State<ProfileTabs> createState() => _ProfileTabsState();
}

class _ProfileTabsState extends State<ProfileTabs> {
  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    var themeprovider = Provider.of<Appthemeprovider>(context);

    return Scaffold(
      body: Column(
        children: [
          Expanded(
            flex: 3,
            child: Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: Theme.of(context).primaryColor,
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(50),
                ),
              ),
              padding: EdgeInsets.symmetric(horizontal: width * 0.04),
              child: Row(
                children: [
                  Image.asset(
                    AppAssets.rectangle,
                    height: height * 0.15,
                    width: height * 0.15,
                    fit: BoxFit.fill,
                  ),

                  SizedBox(width: width * 0.04),
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Text('Rout Academy', style: AppStyles.medium16W),
                        Text(
                          'RoutAcademy@gmail.com',
                          style: AppStyles.medium16W,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            flex: 7,
            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: width * 0.04,
                vertical: height * 0.04,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    'language'.tr(),
                    style: Theme.of(context).textTheme.headlineLarge,
                  ),

                  Container(
                    margin: EdgeInsets.symmetric(vertical: height * 0.02),
                    padding: EdgeInsets.symmetric(
                      horizontal: width * 0.02,
                      vertical: height * 0.01,
                    ),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: AppColors.primarycolor,
                        width: 2,
                      ),
                    ),
                    child: InkWell(
                      onTap: () => showLanguageBottomSheet(),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            context.locale.languageCode == 'ar'
                                ? 'arabic'.tr()
                                : 'english'.tr(),
                            style: AppStyles.bold20Primary,
                          ),
                          Icon(
                            Icons.arrow_drop_down_outlined,
                            size: 35,
                            color: AppColors.primarycolor,
                          ),
                        ],
                      ),
                    ),
                  ),

                  SizedBox(height: height * 0.02),
                  Text(
                    'theme'.tr(),
                    style: Theme.of(context).textTheme.headlineLarge,
                  ),

                  Container(
                    margin: EdgeInsets.symmetric(vertical: height * 0.02),
                    padding: EdgeInsets.symmetric(
                      horizontal: width * 0.02,
                      vertical: height * 0.01,
                    ),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: AppColors.primarycolor,
                        width: 2,
                      ),
                    ),
                    child: InkWell(
                      onTap: () => showThemeBottomSheet(),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            themeprovider.appTheme == ThemeMode.light
                                ? 'light'.tr()
                                : 'dark'.tr(),
                            style: AppStyles.bold20Primary,
                          ),
                          Icon(
                            Icons.arrow_drop_down_outlined,
                            size: 35,
                            color: AppColors.primarycolor,
                          ),
                        ],
                      ),
                    ),
                  ),

                  Spacer(),
                  Customelevatedbutton(
                    bgColor: AppColors.redcolor,
                    bordercolor: AppColors.redcolor,
                    icon: true,
                    iconImage: Padding(
                      padding:  EdgeInsets.symmetric(horizontal:width*0.03),
                      child: Icon(
                        Icons.logout,
                        size: 30,
                        color: AppColors.whitecolor,
                      ),
                    ),
                    textstyle: AppStyles.regular20W,
                    onpressed: () {
                      Navigator.pushReplacementNamed(
                        context,
                        AppRouts.loginScreenRout,
                      );
                    },
                    text: 'log out'.tr(),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  void showLanguageBottomSheet() {
    showModalBottomSheet(
      context: context,
      builder: (context) => Languagebuttomsheet(),
    );
  }

  void showThemeBottomSheet() {
    showModalBottomSheet(
      context: context,
      builder: (context) => Themebottomsheet(),
    );
  }
}

/*
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      padding: EdgeInsets.symmetric(
                        horizontal: width * 0.04,
                        vertical: height * 0.02,
                      ),
                      backgroundColor: AppColors.redcolor,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                    onPressed: () {},
                    child: Row(
                      children: [
                        Icon(Icons.logout,
                            color: AppColors.whitecolor, size: 30),
                        SizedBox(width: width * 0.03),
                        Text('log out'.tr(), style: AppStyles.regular20W),
                      ],
                    ),
                  )

 */
