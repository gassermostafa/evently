import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:testevent/home_page/tabs/widgets/custom_text_form_field.dart';
import 'package:testevent/utiles/App_Colors.dart';
import 'package:testevent/utiles/App_styles.dart';

import '../home tab/widget/eventItem.dart';

class Favorite extends StatelessWidget {
  Favorite({super.key});
  TextEditingController searchController=TextEditingController();
  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    return SafeArea(
      child: Column(
        children: [
          SizedBox(height: height*0.02,),
          Padding(
            padding:  EdgeInsets.symmetric(horizontal: width*0.04),
            child: CustomTextFormField(
              colorborderSide: AppColors.primarycolor,
              hinttext: 'Search for event'.tr(),
              hintstyle: AppStyles.bold14Primary,
              prefixicon: Icon(
                Icons.search,
                color: AppColors.primarycolor,
                size: 35,
              ),
              controller: searchController,
            ),
          ),
          Expanded(
            child: ListView.separated(
              padding: EdgeInsets.only(top: height * 0.02),
              itemBuilder: (context, index) => Eventitem(),
              separatorBuilder: (context, index) =>
                  SizedBox(height: height * 0.01),
              itemCount: 20,
            ),
          ),
        ],
      ),
    );
  }
}
