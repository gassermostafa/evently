import 'package:flutter/material.dart';
import 'package:testevent/utiles/App_Colors.dart';
import 'package:testevent/utiles/App_styles.dart';

class Datetime extends StatelessWidget {
  IconData Icondateortime;
  String eventdateottime;
  String choosedateortime;
  Color? iconcolor;
  VoidCallback choosedateortimeclick;
  Datetime({
    super.key,
    required this.iconcolor,
    required this.choosedateortimeclick,
    required this.choosedateortime,
    required this.Icondateortime,
    required this.eventdateottime,
  });
  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    return Row(
      children: [
        Icon(Icondateortime,color:iconcolor??AppColors.Blackcolor ),
        SizedBox(width: width*0.02,),
        Text(eventdateottime, style:Theme.of(context).textTheme.titleLarge),
        Spacer(),
        TextButton(
          onPressed: choosedateortimeclick,
          child: Text(choosedateortime, style: AppStyles.medium16Primary),
        ),
      ],
    );
  }
}
