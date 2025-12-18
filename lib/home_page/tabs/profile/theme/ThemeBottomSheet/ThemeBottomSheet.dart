import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:testevent/utiles/App_Colors.dart';
import 'package:testevent/utiles/App_styles.dart';

import '../../../../../Providers/AppThemeProvider.dart';

class Themebottomsheet extends StatelessWidget {
  const Themebottomsheet({super.key});

  Widget selectedThemeItem({required String textTheme}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(textTheme, style: AppStyles.bold20Primary),
        Icon(Icons.check, color: AppColors.primarycolor, size: 35),
      ],
    );
  }

  Widget unselectedThemeItem({required String textTheme}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(textTheme, style: AppStyles.bold20B),
        Icon(Icons.check, color: Colors.transparent, size: 35),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    var themeprovider=Provider.of<Appthemeprovider>(context);
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: width * 0.04,
        vertical: height * 0.04,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          InkWell(
            onTap: () {
themeprovider.changeTheme(ThemeMode.dark);
            },
            child: themeprovider.appTheme ==ThemeMode.dark
                ? selectedThemeItem(textTheme: 'dark'.tr())
                : unselectedThemeItem(textTheme: 'dark'.tr(),),
          ),

          SizedBox(height: height * 0.02),

          InkWell(
            onTap: () {
              themeprovider.changeTheme(ThemeMode.light);
            },
            child: themeprovider.appTheme==ThemeMode.light
                ? selectedThemeItem(textTheme: 'light'.tr())
                : unselectedThemeItem(textTheme: 'light'.tr()),
          ),
        ],
      ),
    );
  }
}
