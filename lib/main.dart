import 'dart:io';
import 'package:audioplayers/audioplayers.dart';
//import 'package:flutter/rendering.dart' show debugPaintSizeEnabled;
import 'package:flutter/material.dart';
import 'package:u_life/pages/loading.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

class MyHttpOverrides extends HttpOverrides {
  @override
  HttpClient createHttpClient(SecurityContext context) {
    return super.createHttpClient(context)
      ..connectionTimeout = Duration(hours: 1)
      ..badCertificateCallback =
          (X509Certificate cert, String host, int port) => true;
  }
}

void main() {
  //debugPaintSizeEnabled = false;
  AudioPlayer.logEnabled = false;
  HttpOverrides.global = new MyHttpOverrides();
  return runApp(new MyApp());
}

class MyApp extends StatelessWidget {
  static final URL = "http://194-67-109-92.cloudvps.regruhosting.ru:29013";

  static String theme;
  static String size_list;

  static Color Color_accent;
  static Color Color_background;
  static Color Color_block;
  static Color Color_text;
  static Color Color_text60;
  static Color Color_text_button;

  static var viewData;
  static var viewFoodAllInfo;
  static var viewFood;
  static var viewWater;
  static var viewSleep;
  static var viewWeight;
  static var viewResults;

  static String first_name;
  static String last_name;
  static String avatar_url;
  static String sex;

  static loading_info(String update) async {
    if (theme == 'null' || theme == null || theme == '0') {
      var sys_theme = WidgetsBinding.instance.window.platformBrightness;
      if (sys_theme.toString() == 'Brightness.light') {
        Color_accent = Colors.green[300];
        Color_background = Color.fromRGBO(230, 230, 230, 1);
        Color_block = Colors.white;
        Color_text = Colors.black;
        Color_text60 = Colors.black54;
        Color_text_button = Colors.white;
      } else {
        if (sys_theme.toString() == 'Brightness.dark') {
          Color_accent = Colors.green[300];
          Color_background = Colors.black;
          Color_block = Color.fromRGBO(37, 37, 37, 1);
          Color_text = Colors.white;
          Color_text60 = Colors.white60;
          Color_text_button = Colors.white;
        } else {
          //не получилось определить
          Color_accent = Colors.green[300];
          Color_background = Color.fromRGBO(230, 230, 230, 1);
          Color_block = Colors.white;
          Color_text = Colors.black;
          Color_text60 = Colors.black54;
          Color_text_button = Colors.white;
        }
      }
    }
    if (theme == '1') {
      Color_accent = Colors.green[300];
      Color_background = Color.fromRGBO(230, 230, 230, 1);
      Color_block = Colors.white;
      Color_text = Colors.black;
      Color_text60 = Colors.black54;
      Color_text_button = Colors.white;
    }
    if (theme == '2') {
      Color_accent = Colors.green[300];
      Color_background = Colors.black;
      Color_block = Color.fromRGBO(37, 37, 37, 1);
      Color_text = Colors.white;
      Color_text60 = Colors.white60;
      Color_text_button = Colors.white;
    }
    if (theme == '3') {
      Color_accent = Colors.red;
      Color_background = Color.fromRGBO(230, 230, 230, 1);
      Color_block = Colors.white;
      Color_text = Colors.black;
      Color_text60 = Colors.black54;
      Color_text_button = Colors.white;
    }
    if (theme == '4') {
      Color_accent = Colors.red;
      Color_background = Colors.black;
      Color_block = Color.fromRGBO(37, 37, 37, 1);
      Color_text = Colors.white;
      Color_text60 = Colors.white60;
      Color_text_button = Colors.white;
    }
    if (theme == '5') {
      Color_accent = Colors.blue;
      Color_background = Color.fromRGBO(230, 230, 230, 1);
      Color_block = Colors.white;
      Color_text = Colors.black;
      Color_text60 = Colors.black54;
      Color_text_button = Colors.white;
    }
    if (theme == '6') {
      Color_accent = Colors.blue;
      Color_background = Colors.black;
      Color_block = Color.fromRGBO(37, 37, 37, 1);
      Color_text = Colors.white;
      Color_text60 = Colors.white60;
      Color_text_button = Colors.white;
    }
    if (theme == '7') {
      Color_accent = Colors.grey[700];
      Color_background = Color.fromRGBO(230, 230, 230, 1);
      Color_block = Colors.white;
      Color_text = Colors.black;
      Color_text60 = Colors.black54;
      Color_text_button = Colors.white;
    }
    if (theme == '8') {
      Color_accent = Colors.grey;
      Color_background = Colors.black;
      Color_block = Color.fromRGBO(37, 37, 37, 1);
      Color_text = Colors.white;
      Color_text60 = Colors.white60;
      Color_text_button = Colors.white;
    }
  }

  @override
  Widget build(BuildContext context) {
    loading_info(null);
    return MaterialApp(
      localizationsDelegates: [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: [
        const Locale('ru', ''),
      ],
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
          primarySwatch: Colors.grey,
          visualDensity: VisualDensity.adaptivePlatformDensity,
          fontFamily: 'Open Sans',
          accentColor: Colors.grey,
          primaryColor: Colors.grey,
          //brightness: Brightness.dark,
          unselectedWidgetColor: Colors.grey),
      home: LoadingPage(),
    );
  }
}
