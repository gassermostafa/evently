import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:testevent/home_page/tabs/widgets/customElevatedButton.dart';
import 'package:testevent/home_page/tabs/widgets/custom_text_form_field.dart';
import 'package:testevent/utiles/App_Assets.dart';
import 'package:testevent/utiles/App_Colors.dart';
import 'package:testevent/utiles/App_routs.dart';
import 'package:testevent/utiles/App_styles.dart';

class LoginScreen extends StatelessWidget {
  LoginScreen({super.key});
  var formkey = GlobalKey<FormState>();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    void login() {
      if (formkey.currentState?.validate() == true) {
        Navigator.of(context).pushReplacementNamed(AppRouts.homeRout);
      }
      ;
    }

    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: width * 0.04),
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
                      TextButton(
                        onPressed: () {},
                        child: Container(
                          width: width,
                          alignment: Alignment.centerRight,
                          child: Text(
                            'forgot password'.tr(),
                            style: AppStyles.bold16Primary.copyWith(
                              decoration: TextDecoration.underline,
                              decorationColor: AppColors.primarycolor,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: height * 0.02),
                      Customelevatedbutton(
                        onpressed: () {
                          login();
                        },
                        text: 'login'.tr(),
                      ),
                      SizedBox(height: height * 0.02),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "dont have account ?".tr(),
                            style: AppStyles.bold16b,
                          ),
                          TextButton(
                            onPressed: () {
                              Navigator.of(
                                context,
                              ).pushNamed(AppRouts.registerScreenRout);
                            },
                            child: Text(
                              'creat account'.tr(),
                              style: AppStyles.bold16Primary.copyWith(
                                decoration: TextDecoration.underline,
                                decorationColor: AppColors.primarycolor,
                              ),
                            ),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          Expanded(
                            child: Divider(
                              color: AppColors.primarycolor,
                              thickness: 2,
                              indent: width * 0.10,
                              endIndent: width * 0.04,
                            ),
                          ),
                          Text('or'.tr(), style: AppStyles.medium16Primary),
                          Expanded(
                            child: Divider(
                              color: AppColors.primarycolor,
                              thickness: 2,
                              indent: width * 0.04,
                              endIndent: width * 0.10,
                            ),
                          ),
                        ],
                      ),
                      Customelevatedbutton(
                        mainaxisAlign: MainAxisAlignment.center,
                        icon: true,
                        iconImage: Image.asset(
                          AppAssets.googleicon,
                          scale: 2.5,
                        ),
                        textstyle: AppStyles.medium16Primary,
                        bgColor: Colors.transparent,
                        onpressed: () {},
                        text: 'login with google'.tr(),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
