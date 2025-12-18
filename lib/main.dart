import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:testevent/Providers/AppLanguageProvider.dart';
import 'package:testevent/Providers/AppThemeProvider.dart';
import 'package:testevent/home_page/auth/login/login_screen.dart';
import 'package:testevent/home_page/auth/login/register.dart';
import 'package:testevent/home_page/tabs/home%20tab/addevent/AddEvent.dart';
import 'package:testevent/utiles/App_Thems.dart';
import 'package:testevent/utiles/App_routs.dart';
import 'firebase_options.dart';
import 'home_page/HomeScreen.dart';
import 'package:provider/provider.dart';
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();
  await FirebaseFirestore.instance.disableNetwork();
  runApp(
    EasyLocalization(
        supportedLocales: [Locale('en'), Locale('ar')],
        path: 'assets/translation',
        fallbackLocale: Locale('en'),
        child: ChangeNotifierProvider(
            create: (context) => Appthemeprovider(),
            child: MyApp())
    ),
  );
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    var themeprovider=Provider.of<Appthemeprovider>(context);
    return MaterialApp(
      localizationsDelegates: context.localizationDelegates,
      supportedLocales: context.supportedLocales,
      locale: context.locale,
      initialRoute: AppRouts.homeRout,
      routes: {
        AppRouts.homeRout:(context)=>Homescreen(),
        AppRouts.addEventRout:(context)=>Addevent(),
        AppRouts.loginScreenRout:(context)=>LoginScreen(),
        AppRouts.registerScreenRout:(context)=>Register(),

      },
      theme: AppThems.lightmode,
      darkTheme: AppThems.darktmode,
      themeMode: themeprovider.appTheme,
    );
  }
}