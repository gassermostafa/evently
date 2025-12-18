import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:testevent/utiles/App_Colors.dart';
import 'package:testevent/utiles/App_styles.dart';

class Languagebuttomsheet extends StatelessWidget {
  const Languagebuttomsheet({super.key});

  Widget SelectedLanguageItem({required String textlanguage}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(textlanguage, style: AppStyles.bold20Primary),
        Icon(Icons.check, color: AppColors.primarycolor, size: 35),
      ],
    );
  }

  Widget UnselectedLanguageItem({required String textlanguage}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(textlanguage, style: AppStyles.bold20B),
        Icon(Icons.check, color: Colors.transparent, size: 35),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    var currentLang = context.locale.languageCode;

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
              context.setLocale(const Locale('en'));
            },
            child: currentLang == 'en'
                ? SelectedLanguageItem(textlanguage: 'english'.tr())
                : UnselectedLanguageItem(textlanguage: 'english'.tr()),
          ),

          SizedBox(height: height * 0.02),

          InkWell(
            onTap: () {
              context.setLocale(const Locale('ar'));
            },
            child: currentLang == 'ar'
                ? SelectedLanguageItem(textlanguage: 'arabic'.tr())
                : UnselectedLanguageItem(textlanguage: 'arabic'.tr()),
          ),
        ],
      ),
    );
  }
}
