import 'package:flutter/material.dart';

class Applanguageprovider extends ChangeNotifier{
String appLanguage='en';
void chamgeLanguage(String newLanguage){
if(appLanguage==newLanguage){
  return;
}
else{
  appLanguage=newLanguage;
  notifyListeners();
}
}

}