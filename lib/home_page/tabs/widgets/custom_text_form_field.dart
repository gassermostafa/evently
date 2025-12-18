import 'package:flutter/material.dart';
import 'package:testevent/utiles/App_Colors.dart';
import 'package:testevent/utiles/App_styles.dart';
typedef onvalidator=String? Function(String?)?;
class CustomTextFormField extends StatelessWidget {
  Color colorborderSide;
  String? hinttext;
  TextStyle? hintstyle;
  String? labletext;
  TextStyle? lablestyle;
  Widget? prefixicon;
  Widget? sufixicon;
  TextEditingController? controller;
  onvalidator validator;
  TextInputType keyboardtype;
  bool obsecurtext;
  String obscuringCharacter;
  int? maxlines;
  CustomTextFormField({
    super.key,
    this.obscuringCharacter='*',
    this.obsecurtext=false,
     this.keyboardtype=TextInputType.text,
    this.prefixicon,
    this.sufixicon,
    this.lablestyle,
    this.labletext,
    this.hintstyle,
    this.hinttext,
    this.validator,
  required  this.controller,
    this.colorborderSide = AppColors.greycolor,
    this.maxlines,
  });

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    return TextFormField(
      maxLength: maxlines?? 1,
      decoration: InputDecoration(
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: colorborderSide, width: 1),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: colorborderSide, width: 1),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: AppColors.redcolor, width: 1),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: AppColors.redcolor, width: 1),
        ),
        hintText: hinttext,
        hintStyle: hintstyle ?? AppStyles.medium16grey,
        labelText: labletext,
        labelStyle: lablestyle ?? AppStyles.medium16grey,
        prefixIcon: prefixicon,
        suffixIcon: sufixicon,
      ),
      validator: validator ,
      controller: controller,
      keyboardType: keyboardtype,
      obscureText: obsecurtext,
      obscuringCharacter: obscuringCharacter,
    );
  }
}
