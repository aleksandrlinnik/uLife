import 'package:flutter/material.dart';
import 'package:u_life/token.dart';
import 'package:u_life/pages/login.dart';
import 'package:u_life/pages/home.dart';

class LoadingPage extends StatefulWidget {
  @override
  _LoadingPageState createState() => _LoadingPageState();
}

class _LoadingPageState extends State<LoadingPage> {
  @override
  Widget build(BuildContext context) {
    var op = new LoginFunc(new OpenPages(context));
    op.login();
    return Container(
      color: Colors.green,
      child: Center(
        child: Image.asset(
          'assets/images/logo-white.png',
          fit: BoxFit.cover,
          height: 100,
        ),
      ),
    );
  }
}

class LoginFunc {
  OpenPages op;

  LoginFunc(OpenPages o) {
    op = o;
  }

  login() async {
    String s = await read_token('token');
    if (s == "" || s == null || s == 'null') {
      print(s);
      op.openLogin();
    } else {
      print(s);
      op.openHome();
    }
  }
}

class OpenPages {
  BuildContext context;
  openLogin() {
    Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (context) => LoginPage()),
        ModalRoute.withName("/Home"));
  }

  openHome() {
    Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (context) => HomePage()),
        ModalRoute.withName("/Home"));
  }

  OpenPages(BuildContext context) {
    this.context = context;
  }
}
