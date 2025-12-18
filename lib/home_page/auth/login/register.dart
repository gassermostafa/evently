import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:testevent/home_page/tabs/widgets/customElevatedButton.dart';
import 'package:testevent/home_page/tabs/widgets/custom_text_form_field.dart';
import 'package:testevent/utiles/App_Assets.dart';
import 'package:testevent/utiles/App_Colors.dart';
import 'package:testevent/utiles/App_routs.dart';
import 'package:testevent/utiles/App_styles.dart';

class Register extends StatelessWidget {
  Register({super.key});
  var formkey = GlobalKey<FormState>();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController nameController = TextEditingController();
  TextEditingController rePasswordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    void register() {
      if (formkey.currentState?.validate() == true) {
        Navigator.of(context).pushReplacementNamed(AppRouts.homeRout);
      }
      ;
    }

    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        centerTitle: true,
        title: Text('Register'.tr(), style: AppStyles.bold16b),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding:  EdgeInsets.symmetric(horizontal: width*0.04),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Image.asset(AppAssets.logo, height: height * 0.20),
              SizedBox(height: height * 0.02),
              Form(
                key: formkey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    CustomTextFormField(
                      hinttext: 'Name'.tr(),
                      controller: nameController,
                      validator: (text) {
                        if (text == null || text.trim().isEmpty) {
                          return 'please enter name'.tr();
                        }
                        return null;
                      },
                    ),
                    SizedBox(height: height * 0.02),
                    CustomTextFormField(
                      hinttext: 'email'.tr(),
                      prefixicon: Icon(Icons.email),
                      controller: emailController,
                      keyboardtype: TextInputType.emailAddress,
                      validator: (text) {
                        if (text == null || text.trim().isEmpty) {
                          return 'please enter email'.tr();
                        }
                        final bool emailValid = RegExp(
                          r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+",
                        ).hasMatch(text);
                        if (!emailValid) {
                          return 'please enter valid email'.tr();
                        }
                        return null;
                      },
                    ),
                    SizedBox(height: height * 0.02),
                    CustomTextFormField(
                      hinttext: 'password'.tr(),
                      prefixicon: Icon(Icons.lock),
                      controller: passwordController,
                      keyboardtype: TextInputType.number,
                      obsecurtext: true,
                      obscuringCharacter: '*',
                      validator: (text) {
                        if (text == null || text.trim().isEmpty) {
                          return 'please enter password'.tr();
                        }
                        if (text.length < 8) {
                          return 'pleas enter valid password'.tr();
                        }
                        return null;
                      },
                      sufixicon: InkWell(
                        onTap: () {},
                        child: Icon(Icons.remove_red_eye_outlined),
                      ),
                    ),
                    SizedBox(height: height * 0.02),
                    CustomTextFormField(
                      hinttext: 'RE password'.tr(),
                      prefixicon: Icon(Icons.lock),
                      controller: rePasswordController,
                      keyboardtype: TextInputType.number,
                      obsecurtext: true,
                      obscuringCharacter: '*',
                      validator: (text) {
                        if (text == null || text.trim().isEmpty) {
                          return 'please enter password'.tr();
                        }
                        if (text.length < 8) {
                          return 'pleas enter valid password'.tr();
                        }
                        if (passwordController.text !=
                            rePasswordController.text) {
                          return 'password is incorrect'.tr();
                        }
                        return null;
                      },
                      sufixicon: InkWell(
                        onTap: () {},
                        child: Icon(Icons.remove_red_eye_outlined),
                      ),
                    ),
                    SizedBox(height: height * 0.02),
                    Customelevatedbutton(
                      onpressed: () {
                        register();
                      },
                      text: 'Creat account'.tr(),
                    ),
                    SizedBox(height: height * 0.01),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "already have account ?".tr(),
                          style: AppStyles.bold16b,
                        ),
                        TextButton(
                          onPressed: () {
                            Navigator.pop(context);
                          },
                          child: Text(
                            'login'.tr(),
                            style: AppStyles.bold16Primary.copyWith(
                              decoration: TextDecoration.underline,
                              decorationColor: AppColors.primarycolor,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
