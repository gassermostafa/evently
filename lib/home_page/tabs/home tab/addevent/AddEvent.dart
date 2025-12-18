import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:testevent/firebaseutiles.dart';
import 'package:testevent/home_page/tabs/home%20tab/addevent/widget/datetime.dart';
import 'package:testevent/home_page/tabs/home%20tab/widget/event_tabItem.dart';
import 'package:testevent/home_page/tabs/widgets/customElevatedButton.dart';
import 'package:testevent/home_page/tabs/widgets/custom_text_form_field.dart';
import 'package:testevent/utiles/App_Assets.dart';
import 'package:testevent/utiles/App_Colors.dart';
import 'package:testevent/utiles/App_styles.dart';

import '../../../../Model/event.dart';
import '../../../../Providers/AppThemeProvider.dart';

class Addevent extends StatefulWidget {
  const Addevent({super.key});
  @override
  State<Addevent> createState() => _AddeventState();
}

class _AddeventState extends State<Addevent> {
  List<String> eventsNameList = [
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

  int selectedindex = 0;
  DateTime? selectdate;
  String formateddate = '';
  TimeOfDay? selecttime;
  String formatedtime = '';

  TextEditingController titlecontroller = TextEditingController();
  TextEditingController discreptioncontroller = TextEditingController();
  var formkey = GlobalKey<FormState>();
  void addEvent() async {
    if (selectdate == null || selecttime == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Please select date and time'.tr()),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    if (formkey.currentState!.validate()) {
      print('1');
      Event event = Event(
        dateTime: selectdate!,
        description: discreptioncontroller.text,
        eventName: eventsNameList[selectedindex],
        image: imageList[selectedindex],
        time: formatedtime,
        title: titlecontroller.text,
      );
      print('2');

      try {
        await FirebaseUtiles.addEventToFireStore(event);
        print('3');
        Navigator.pop(context);
        print('4');
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Event Is Added Successfully'.tr()),
            backgroundColor: Colors.green,
          ),
        );
      } catch (e) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error Occurred'.tr()),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    var themeprovider = Provider.of<Appthemeprovider>(context);

    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        iconTheme: IconThemeData(color: AppColors.primarycolor),
        centerTitle: true,
        title: Text('Creat Event'.tr(), style: AppStyles.medium20primary),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: width * 0.04),
        child: SingleChildScrollView(
          child: Form(
            key: formkey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                ClipRRect(
                  borderRadius: BorderRadiusGeometry.circular(16),
                  child: Image.asset(
                    themeprovider.appTheme == ThemeMode.dark
                        ? imageDarkList[selectedindex]
                        : imageList[selectedindex],
                  ),
                ),
                SizedBox(height: height * 0.02),
                SizedBox(
                  height: height * 0.04,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemBuilder: (context, index) => InkWell(
                      onTap: () {
                        selectedindex = index;
                        setState(() {});
                      },
                      child: EventTabitem(
                        selectedtextstyle: Theme.of(
                          context,
                        ).textTheme.headlineMedium!,
                        unselectedtextstyle: Theme.of(
                          context,
                        ).textTheme.headlineSmall!,
                        selectedColor: AppColors.primarycolor,
                        bordercolor: AppColors.primarycolor,
                        isSelected: selectedindex == index,

                        eventname: eventsNameList[index],
                      ),
                    ),
                    separatorBuilder: (context, index) {
                      return SizedBox(width: width * 0.02);
                    },
                    itemCount: eventsNameList.length,
                  ),
                ),
                SizedBox(height: height * 0.02),
                Text(
                  "Title".tr(),
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                SizedBox(height: height * 0.02),
                CustomTextFormField(
                  validator: (p0) {
                    if (p0 == null || p0.isEmpty) {
                      return 'Title must not be empty'.tr();
                    }
                    return null;
                  },
                  hintstyle: Theme.of(context).textTheme.titleMedium,
                  colorborderSide: Theme.of(context).cardColor,
                  controller: titlecontroller,
                  prefixicon: Icon(
                    Icons.edit_note,
                    color: Theme.of(context).dividerColor,
                  ),
                  hinttext: 'event title'.tr(),
                ),
                SizedBox(height: height * 0.02),
                Text(
                  "Description".tr(),
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                SizedBox(height: height * 0.02),
                CustomTextFormField(
                  validator: (p0) {
                    if (p0 == null || p0.isEmpty) {
                      return 'Title must not be empty'.tr();
                    }
                    return null;
                  },
                  hintstyle: Theme.of(context).textTheme.titleMedium,
                  colorborderSide: Theme.of(context).cardColor,
                  controller: discreptioncontroller,
                  hinttext: 'Description'.tr(),
                  maxlines: 4,
                ),
                SizedBox(height: height * 0.02),
                Datetime(
                  choosedateortime: selectdate == null
                      ? 'choose date'.tr()
                      : formateddate,

                  // '${selectdate!.day}/${selectdate!.month}/${selectdate!.year}',
                  choosedateortimeclick: chooseDate,
                  eventdateottime: 'event date'.tr(),
                  Icondateortime: Icons.date_range,
                  iconcolor: Theme.of(context).dividerColor,
                ),
                Datetime(
                  choosedateortime: selecttime == null
                      ? 'choose time'.tr()
                      : formatedtime,
                  choosedateortimeclick: chooseTime,
                  eventdateottime: 'event time'.tr(),
                  Icondateortime: Icons.access_time_rounded,
                  iconcolor: Theme.of(context).dividerColor,
                ),
                SizedBox(height: height * 0.02),
                Text(
                  'Location'.tr(),
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                Container(
                  margin: EdgeInsets.symmetric(vertical: height * 0.01),
                  padding: EdgeInsets.symmetric(
                    vertical: height * 0.01,
                    horizontal: width * 0.02,
                  ),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: AppColors.primarycolor, width: 1),
                  ),
                  child: Row(
                    children: [
                      Container(
                        margin: EdgeInsets.symmetric(horizontal: width * 0.02),
                        padding: EdgeInsets.symmetric(
                          horizontal: width * 0.04,
                          vertical: height * 0.02,
                        ),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          color: AppColors.primarycolor,
                        ),
                        child: Icon(
                          Icons.my_location,
                          color: AppColors.whitecolor,
                        ),
                      ),
                      Text(
                        'Choose Event Location'.tr(),
                        style: AppStyles.medium16Primary,
                      ),
                      Spacer(),
                      Icon(
                        Icons.arrow_forward_ios_outlined,
                        color: AppColors.primarycolor,
                      ),
                    ],
                  ),
                ),
                SizedBox(height: height * 0.01),
                Customelevatedbutton(
                  onpressed: addEvent,
                  text: 'add event'.tr(),
                ),
                SizedBox(height: height * 0.02),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> chooseDate() async {
    var chooseDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(Duration(days: 365)),
    );
    if (chooseDate != null) {
      selectdate = chooseDate;
      formateddate = DateFormat('yMd').format(chooseDate);
      setState(() {});
    }
  }

  Future<void> chooseTime() async {
    var chooseTime = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );
    if (chooseTime != null) {
      selecttime = chooseTime;
      formatedtime = selecttime!.format(context);
      setState(() {});
    }
  }
}