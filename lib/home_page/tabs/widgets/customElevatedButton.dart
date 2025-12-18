import 'package:flutter/material.dart';
import 'package:testevent/utiles/App_Colors.dart';
import 'package:testevent/utiles/App_styles.dart';

class Customelevatedbutton extends StatelessWidget {
  VoidCallback onpressed;
  String text;
  Color? bgColor;
  TextStyle? textstyle;
  Color? bordercolor;
  bool icon;
  Widget? iconImage;
  MainAxisAlignment? mainaxisAlign;
  Customelevatedbutton({
    super.key,
    this.iconImage,
    this.icon=false,
    this.bordercolor,
    this.textstyle,
    this.bgColor=AppColors.primarycolor,
    required this.onpressed,
    required this.text,
    this.mainaxisAlign=MainAxisAlignment.start,

  });
  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor:bgColor,
        elevation: 0,
        side: BorderSide(color: bordercolor??AppColors.primarycolor),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        padding: EdgeInsets.symmetric(vertical: height * 0.02),
      ),

      onPressed: onpressed,
      child:
          icon?
              Row(
                mainAxisAlignment: mainaxisAlign!,
                children: [
               iconImage!,
                  SizedBox(width: width*0.02,),
                  Padding(
                    padding:  EdgeInsets.symmetric(horizontal: width*0.02),
                    child: Text(text, style:textstyle??AppStyles.medium20W),
                  ),
                ],
              )
          :
      Text(text, style:textstyle??AppStyles.medium20W),
    );
  }
}
