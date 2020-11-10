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

    return Container(
      color: Colors.black,
      child: Center(
        /*child: Image.asset(
          'assets/images/logo-white.png',
          fit: BoxFit.cover,
          height: 100,
        ),*/
        child: Text(
          'uLife',
          style: TextStyle(
              color: Colors.white,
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
          MaterialPageRoute(builder: (context) => HomePage()),
          ModalRoute.withName("/Home"));
    }
  }
}
