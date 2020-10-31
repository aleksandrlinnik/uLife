import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_auth_buttons/flutter_auth_buttons.dart';
import 'package:u_life/pages/home.dart';
import 'package:u_life/pages/login.dart';
import 'package:u_life/token.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:oauth2_client/oauth2_helper.dart';
import 'package:oauth2_client/google_oauth2_client.dart';

import '../main.dart';

class RegPage extends StatefulWidget {
  @override
  _RegPageState createState() => _RegPageState();
}

class _RegPageState extends State<RegPage> {
  final TextEditingController _emailFilter = new TextEditingController();
  final TextEditingController _passwordFilter = new TextEditingController();
  final TextEditingController l_nameFilter = new TextEditingController();
  final TextEditingController f_nameFilter = new TextEditingController();

  String _email = "";
  String _password = "";
  String l_name = "";
  String f_name = "";

  void _emailListen() {
    if (_emailFilter.text.isEmpty) {
      _email = "";
    } else {
      _email = _emailFilter.text;
    }
  }

  void _passwordListen() {
    if (_passwordFilter.text.isEmpty) {
      _password = "";
    } else {
      _password = _passwordFilter.text;
    }
  }

  void l_nameListen() {
    if (l_nameFilter.text.isEmpty) {
      l_name = "";
    } else {
      l_name = l_nameFilter.text;
    }
  }

  void f_nameListen() {
    if (f_nameFilter.text.isEmpty) {
      f_name = "";
    } else {
      f_name = f_nameFilter.text;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: new Text("uLife"),
        centerTitle: true,
      ),
      body: Container(
        margin: EdgeInsets.all(10.0),
        padding: EdgeInsets.all(20.0),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color: Color.fromRGBO(37, 37, 37, 1),
        ),
        child: new ListView(children: <Widget>[
          Text(
            'Регистрация',
            style: TextStyle(color: Colors.white, fontSize: 21),
            textAlign: TextAlign.center,
          ),
          TextField(
            controller: _emailFilter,
            keyboardType: TextInputType.emailAddress,
            decoration: InputDecoration(
                labelText: 'Электронная почта',
                labelStyle: TextStyle(color: Colors.white),
                fillColor: Colors.white),
            style: TextStyle(color: Colors.white),
          ),
          TextField(
            controller: _passwordFilter,
            keyboardType: TextInputType.emailAddress,
            decoration: InputDecoration(
                labelText: 'Пароль',
                labelStyle: TextStyle(color: Colors.white),
                fillColor: Colors.white),
            style: TextStyle(color: Colors.white),
            obscureText: true,
          ),
          TextField(
            controller: l_nameFilter,
            keyboardType: TextInputType.emailAddress,
            decoration: InputDecoration(
                labelText: 'Имя пользователя',
                labelStyle: TextStyle(color: Colors.white),
                fillColor: Colors.white),
            style: TextStyle(color: Colors.white),
          ),
          TextField(
            controller: f_nameFilter,
            keyboardType: TextInputType.emailAddress,
            decoration: InputDecoration(
                labelText: 'Фамилия пользователя',
                labelStyle: TextStyle(color: Colors.white),
                fillColor: Colors.white),
            style: TextStyle(color: Colors.white),
            obscureText: true,
          ),
          Container(
            margin: const EdgeInsets.symmetric(vertical: 10.0),
            child: RaisedButton(
                color: Color.fromRGBO(59, 213, 91, 1),
                textColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 15.0),
                child: new Text(
                  'Создать аккаунт',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(18.0)),
                onPressed: registerFunc),
          ),
          GoogleSignInButton(
            text: 'Регистрация с помощью Google',
            darkMode: true, // default: false
            textStyle: TextStyle(fontSize: 16, color: Colors.white),
            onPressed: (null),
          ),
          Container(
            margin: const EdgeInsets.symmetric(vertical: 10.0),
            child: FacebookSignInButton(
              text: 'Регистрация с помощью Facebook',
              textStyle: TextStyle(fontSize: 16, color: Colors.white),
              onPressed: (null),
            ),
          ),
          FlatButton(
            child: new Text(
              'У Вас уже есть аккаунт? Нажмите для входа.',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.white),
            ),
            onPressed: () {
              Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (context) => LoginPage()),
                  ModalRoute.withName("/Home"));
            },
          ),
        ]),
      ),
      backgroundColor: Colors.black,
    );
  }

  registerFunc() async {
    _emailListen();
    _passwordListen();
    l_nameListen();
    f_nameListen();
    if (_email == "" || _password == "") {
      print('Нет логина или пароля');
      return;
    }
    print(
        'Пользователь хочет зарегистрироваться в системе с помощью $_email и $_password, $l_name и $f_name');
    var login = await http.post(
      MyApp.URL + '/oauth/registration/simple',
      headers: <String, String>{
        'Content-Type': 'application/json; charset=UTF-8',
      },
      body: jsonEncode(<String, String>{
        'e_mail': _email,
        'password': _password,
        'l_name': l_name,
        'f_name': f_name,
      }),
    );
    Map<String, dynamic> respons;
    String register;
    try {
      respons = jsonDecode(login.body);
    } catch (e) {
      print('Error jsonDecode: ' + e.toString());
    }
    try {
      if (login.statusCode == 200) {
        register = respons["message"];
      }
      if (login.statusCode > 299 && login.statusCode < 600) {
        register = respons["error"];
      }
    } catch (e) {
      print('Error server' + e.toString());
    }
    if (register ==
            'pq: duplicate key value violates unique constraint \"users_e_mail_key\"' ||
        register == "почта является обязательным полем" ||
        register == "пароль является обязательным полем") {
      print('Error ' + register);
    } else {
      if (register == "User Created") {
        print('Аккаунт создан');
        Navigator.pushAndRemoveUntil(
            context,
            MaterialPageRoute(builder: (context) => LoginPage()),
            ModalRoute.withName("/Home"));
      } else {
        print('Error: ' + register);
      }
    }
  }
}
