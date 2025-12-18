import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:testevent/Model/event.dart';
import 'package:testevent/firebaseutiles.dart';
import 'package:testevent/home_page/tabs/home%20tab/widget/eventItem.dart';
import 'package:testevent/home_page/tabs/home%20tab/widget/event_tabItem.dart';
import 'package:testevent/utiles/App_Assets.dart';
import 'package:testevent/utiles/App_Colors.dart';
import 'package:testevent/utiles/App_styles.dart';

class HomeTab extends StatefulWidget {
  const HomeTab({super.key});

  @override
  State<HomeTab> createState() => _HomeTabState();
}

class _HomeTabState extends State<HomeTab> {
  int selectedindex = 0;

  @override
  Widget build(BuildContext context) {
    List<String> eventsNameList = [
      'All'.tr(),
      'Sport'.tr(),
      'Birthday'.tr(),
      'Meeting'.tr(),
      'Gaming'.tr(),
      'Workshop'.tr(),
      'Book club'.tr(),
      'Exhibition'.tr(),
      'Holiday'.tr(),
      'Eating'.tr(),
    ];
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
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).primaryColor,
        title: Row(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('welcome back'.tr(), style: AppStyles.regular14W),
                Text('Rout Academy'.tr(), style: AppStyles.bold24W),
              ],
            ),
            Spacer(),
            ImageIcon(color: AppColors.whitecolor, AssetImage(AppAssets.sun)),
            Container(
              margin: EdgeInsets.only(left: width * 0.02),
              padding: EdgeInsets.symmetric(
                horizontal: width * 0.02,
                vertical: height * 0.01,
              ),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                color: AppColors.whitecolor,
              ),
              child: Text('en', style: AppStyles.bold14Primary),
            ),
          ],
        ),
        bottom: AppBar(
          backgroundColor: Theme.of(context).primaryColor,
          toolbarHeight: height * 0.09,
          title: Column(
            children: [
              Row(
                children: [
                  Image.asset(AppAssets.location, color: AppColors.whitecolor),
                  SizedBox(width: width * 0.02),
                  Text('Cairo , Egypt', style: AppStyles.medium16W),
                ],
              ),
              SizedBox(height: height * 0.01),
              DefaultTabController(
                length: eventsNameList.length,
                child: TabBar(
                  isScrollable: true,
                  tabAlignment: TabAlignment.start,
                  labelPadding: EdgeInsets.zero,
                  indicatorColor: Colors.transparent,
                  dividerColor: Colors.transparent,
                  onTap: (index) {
                    selectedindex = index;
                    setState(() {});
                  },
                  tabs: eventsNameList.map((eventname) {
                    return EventTabitem(
                      selectedtextstyle: Theme.of(
                        context,
                      ).textTheme.headlineSmall!,
                      unselectedtextstyle: Theme.of(
                        context,
                      ).textTheme.headlineMedium!,
                      selectedColor: Theme.of(context).focusColor,
                      isSelected:
                      selectedindex == eventsNameList.indexOf(eventname)
                          ? true
                          : false,
                      eventname: eventname,
                    );
                  }).toList(),
                ),
              ),
            ],
          ),
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: StreamBuilder(
              stream: Firebaseutiles.getEventsCollection().snapshots(),
              builder: (context, asyncSnapshot) {
                if (asyncSnapshot.hasData) {
                  return ListView.separated(
                    padding: EdgeInsets.only(top: height * 0.02),
                    itemBuilder: (context, index) {
                      Event event = asyncSnapshot.data!.docs[index].data();

                      return Eventitem(event: event);
                    },
                    separatorBuilder: (context, index) =>
                        SizedBox(height: height * 0.01),
                    itemCount: asyncSnapshot.data!.docs.length,
                  );
                }
                return Center(
                  child: CircularProgressIndicator(
                    color: Theme.of(context).primaryColor,
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}