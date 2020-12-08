import 'package:flutter/material.dart';
import 'package:u_life/main.dart';
import 'package:u_life/token.dart';
import 'package:u_life/pages/start_app.dart';
import 'package:u_life/pages/home.dart';

class LoadingPage extends StatefulWidget {
  @override
  _LoadingPageState createState() => _LoadingPageState();
}

class _LoadingPageState extends State<LoadingPage> {
  @override
  Widget build(BuildContext context) {
    login();
    var Color_background;
    var Color_text;
    var sys_theme = WidgetsBinding.instance.window.platformBrightness;
    if (sys_theme.toString() == 'Brightness.light') {
      Color_background = Color.fromRGBO(230, 230, 230, 1);
      Color_text = Colors.green[300];
    } else {
      if (sys_theme.toString() == 'Brightness.dark') {
        Color_background = Colors.black;
        Color_text = Colors.white;
      } else {
        //не получилось определить
        Color_background = Color.fromRGBO(230, 230, 230, 1);
        Color_text = Colors.green[300];
      }
    }
    return Container(
      color: Color_background,
      child: Center(
        child: Text(
          'uLife',
          style: TextStyle(
              color: Color_text,
              decoration: TextDecoration.none,
              fontFamily: 'Open Sans'),
        ),
      ),
    );
  }

  login() async {
    String token = await read_storage('token');
    MyApp.theme = await read_storage('theme');
    MyApp.size_list = await read_storage('size_list');
    MyApp.viewData = await read_storage('viewData');
    MyApp.viewFoodAllInfo = await read_storage('viewFoodAllInfo');
    MyApp.viewFood = await read_storage('viewFood');
    MyApp.viewWater = await read_storage('viewWater');
    MyApp.viewSleep = await read_storage('viewSleep');
    MyApp.viewWeight = await read_storage('viewWeight');
    MyApp.viewResults = await read_storage('viewResults');
    MyApp.first_name = await read_storage('first_name');
    MyApp.last_name = await read_storage('last_name');
    MyApp.avatar_url = await read_storage('avatar_url');

    if (MyApp.size_list == null) {
      MyApp.size_list = "max";
    }

    print("Loading Info");
    MyApp.loading_info('update');
    if (token == "" || token == null || token == 'null') {
      print(token);
      Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (context) => StartAppPage()),
          ModalRoute.withName("/Home"));
    } else {
      print(token);
      Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (context) => HomePage(0)),
          ModalRoute.withName("/Home"));
    }
  }
}
