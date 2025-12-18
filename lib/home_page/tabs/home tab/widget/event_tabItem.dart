import 'package:flutter/material.dart';
import 'package:testevent/utiles/App_Colors.dart';
import 'package:testevent/utiles/App_styles.dart';

class EventTabitem extends StatelessWidget {
  bool isSelected;
  String eventname;
  Color? bordercolor;
  Color? selectedColor;
  TextStyle selectedtextstyle;
  TextStyle unselectedtextstyle;
  EventTabitem({
    super.key,
    required this.isSelected,
    required this.eventname,
    this.bordercolor,
    required this.selectedColor,
    required this.selectedtextstyle,
    required this.unselectedtextstyle,
  });

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    return Container(
      margin: EdgeInsets.symmetric(horizontal: width * 0.01),
      padding: EdgeInsets.symmetric(
        horizontal: width * 0.02,
        vertical: height * 0.002,
      ),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(46),
        border: Border.all(
          color: bordercolor ?? Theme.of(context).focusColor,
          width: 2,
        ),
        color: isSelected ? selectedColor : Colors.transparent,
      ),
      child: Text(
        eventname,
        style: isSelected
            ? selectedtextstyle
            : unselectedtextstyle,
      ),
    );
  }
}
