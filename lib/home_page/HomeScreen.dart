import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:testevent/home_page/tabs/favorite/favorite.dart';
import 'package:testevent/home_page/tabs/home%20tab/home_tab.dart';
import 'package:testevent/home_page/tabs/map%20tab/map_tab.dart';
import 'package:testevent/home_page/tabs/profile/profile_tabs.dart';
import 'package:testevent/utiles/App_Assets.dart';
import 'package:testevent/utiles/App_routs.dart';
import '../utiles/App_Colors.dart';

class Homescreen extends StatefulWidget {
  Homescreen({super.key});

  @override
  State<Homescreen> createState() => _HomescreenState();
}
int selectedindex = 0;
List<Widget>tabs=[
  HomeTab(),MapTab(),Favorite(),ProfileTabs()
];
class _HomescreenState extends State<Homescreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar: BottomAppBar(
        color: Theme.of(context).primaryColor,
        shape: CircularNotchedRectangle(),
        notchMargin: 8,
        child: BottomNavigationBar(
          currentIndex: selectedindex,
          onTap: (index) {
            selectedindex = index;
            setState(() {});
          },
          items: [
            builtBottomNavigationBarItem(
              unselectediconName: AppAssets.home,
              selectediconName: AppAssets.home_selected,
              label: 'home'.tr(),
              index: 0
            ),
            builtBottomNavigationBarItem(
              unselectediconName: AppAssets.map_pin,
              selectediconName: AppAssets.map_selected,
              label: 'map'.tr(),
              index: 1
            ),
            builtBottomNavigationBarItem(
              selectediconName: AppAssets.favorite_selected,
              unselectediconName: AppAssets.favorite,
              label: 'favorite'.tr(),
              index: 2
            ),
            builtBottomNavigationBarItem(
              selectediconName: AppAssets.profile_selected,
              unselectediconName: AppAssets.profile,
              label: 'profile tab'.tr(),
              index: 3
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: (){
Navigator.pushNamed(context, AppRouts.addEventRout);
      },
      child:
        Icon(Icons.add,color: AppColors.whitecolor,size: 35,)
        ,),
    body: tabs[selectedindex],
    );
  }
}

BottomNavigationBarItem builtBottomNavigationBarItem({
  required String selectediconName,
  required String unselectediconName,
  required String label,
  required int index,
}) {
  return BottomNavigationBarItem(
    icon: ImageIcon(
      AssetImage(
        selectedindex == index ? selectediconName : unselectediconName,
      ),
    ),
    label: label,
  );
}
