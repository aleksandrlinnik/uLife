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
    String s = await read_token('token');
    print(s);
    if (s == "" || s == null || s == 'null') {
      print(s);
      Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (context) => StartAppPage()),
          ModalRoute.withName("/Home"));
    } else {
      print(s);
      Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (context) => HomePage()),
          ModalRoute.withName("/Home"));
    }
  }
}
