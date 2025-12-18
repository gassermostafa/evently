import 'package:flutter/material.dart';
import 'package:testevent/Model/event.dart';
import 'package:testevent/utiles/App_Assets.dart';
import 'package:testevent/utiles/App_Colors.dart';
import 'package:testevent/utiles/App_styles.dart';
import 'package:provider/provider.dart';
import '../../../../Providers/AppThemeProvider.dart';
import '../../../HomeScreen.dart';

class Eventitem extends StatelessWidget {
  const Eventitem({super.key, this.event});
  final Event? event;
  @override
  Widget build(BuildContext context) {
    var themeprovider = Provider.of<Appthemeprovider>(context);
    List<String> imageList = [
      AppAssets.sportclub,
      AppAssets.birthday,
      AppAssets.meeting,
      AppAssets.gaming,
      AppAssets.workshop,
      AppAssets.bookclub,
      AppAssets.exhibition,
      AppAssets.holiday,
      AppAssets.eating,
    ];
    List<String> imageDarkList = [
      AppAssets.sportclub_light,
      AppAssets.birthday_light,
      AppAssets.meeting_light,
      AppAssets.gaming_light,
      AppAssets.workshop_light,
      AppAssets.bookclub_light,
      AppAssets.exhibition_light,
      AppAssets.holiday_light,
      AppAssets.eating_light,
    ];
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    return Container(
      margin: EdgeInsets.symmetric(horizontal: width * 0.04),
      height: height * 0.31,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.primarycolor),
        image: DecorationImage(
          image: AssetImage(
            themeprovider.appTheme == ThemeMode.dark
                ? imageDarkList[selectedindex]
                : imageList[selectedindex],
          ),
          fit: BoxFit.fill,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Container(
            margin: EdgeInsets.symmetric(
              horizontal: width * 0.02,
              vertical: height * 0.02,
            ),
            padding: EdgeInsets.symmetric(
              horizontal: width * 0.02,
              vertical: height * 0.001,
            ),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              color: AppColors.whitecolor,
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('22', style: AppStyles.bold20Primary),
                Text('Nov', style: AppStyles.bold14Primary),
              ],
            ),
          ),
          Container(
            alignment: Alignment.bottomCenter,
            margin: EdgeInsets.symmetric(
              horizontal: width * 0.02,
              vertical: height * 0.01,
            ),
            padding: EdgeInsets.symmetric(
              horizontal: width * 0.02,
              vertical: height * 0.01,
            ),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              color: AppColors.whitecolor,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    event?.title ?? 'No Title',
                    style: AppStyles.bold14B,
                  ),
                ),
                InkWell(
                  onTap: () {},
                  child: Image.asset(
                    AppAssets.favorite,
                    color: AppColors.primarycolor,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}