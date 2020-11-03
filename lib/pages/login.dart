import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_auth_buttons/flutter_auth_buttons.dart';
import 'package:u_life/pages/home.dart';
import 'package:u_life/pages/register.dart';
import 'package:u_life/token.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:oauth2_client/oauth2_helper.dart';
import 'package:oauth2_client/google_oauth2_client.dart';

import '../main.dart';

class LoginPage extends StatefulWidget {
  @override
  _LoginPageState createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController _emailFilter = new TextEditingController();
  final TextEditingController _passwordFilter = new TextEditingController();

  String _email = "";
  String _password = "";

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
            'Авторизация',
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
          Container(
            margin: const EdgeInsets.symmetric(vertical: 10.0),
            child: RaisedButton(
                color: Color.fromRGBO(59, 213, 91, 1),
                textColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 15.0),
                child: new Text(
                  'Войти',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(18.0)),
                onPressed: loginFunc),
          ),
          /*GoogleSignInButton(
            text: 'Войти с помощью Google',
            darkMode: true, // default: false
            textStyle: TextStyle(fontSize: 16, color: Colors.white),
            onPressed: () {
              _showErrorDialog('ОЙ...',
                  'К сожалению эта функция еще недоступна. Мы делаем всё, что бы она появилась в близжайшее время.');
            },
          ),*/
          /*Container(
            margin: const EdgeInsets.symmetric(vertical: 10.0),
            child: FacebookSignInButton(
              text: 'Войти с помощью Facebook',
              textStyle: TextStyle(fontSize: 16, color: Colors.white),
              onPressed: () {
                _showErrorDialog('ОЙ...',
                    'К сожалению эта функция еще недоступна. Мы делаем всё, что бы она появилась в близжайшее время.');
              },
            ),
          ),*/
          FlatButton(
            child: new Text(
              'Забыли пароль?',
              style: TextStyle(color: Colors.white),
            ),
            onPressed: () {
              _showErrorDialog('ОЙ...',
                  'К сожалению эта функция еще недоступна. Мы делаем всё, что бы она появилась в близжайшее время.');
            },
          ),
          FlatButton(
            child: new Text(
              'У Вас нет аккаунта? Нажмите тут, что бы зарегистрироваться',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.white),
            ),
            onPressed: () {
              Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (context) => RegPage()),
                  ModalRoute.withName("/Home"));
            },
          ),
        ]),
      ),
      backgroundColor: Colors.black,
    );
  }

  loginFunc() async {
    _emailListen();
    _passwordListen();
    if (_email == '' || _password == '') {
      _showErrorDialog('Возникла ошибка',
          'Вы ввели некорректные данные. Проверьте правильность и повторите еще раз.');
      return;
    }
    print('Пользователь хочет войти в систему с помощью $_email и $_password');
    _showLoading(1);
    var login = await http.post(
      MyApp.URL + '/oauth/login/simple',
      headers: <String, String>{
        'Content-Type': 'application/json; charset=UTF-8',
      },
      body: jsonEncode(<String, String>{
        'e_mail': _email,
        'password': _password,
      }),
    );
    Map<String, dynamic> respons;
    String token;
    try {
      respons = jsonDecode(login.body);
    } catch (e) {
      print('Error jsonDecode: ' + e.toString());
    }
    print('login содержит: ' + login.body);
    try {
      if (login.statusCode == 200) {
        token = respons["token"];
      }
      if (login.statusCode > 299 && login.statusCode < 600) {
        token = respons["error"];
      }
    } catch (e) {
      print('Error server' + e.toString());
    }
    if (token == "sql: no rows in result set" ||
        token ==
            "crypto/bcrypt: hashedPassword is not the hash of the given password") {
      //еще одно савнение на пароль
      print('Неверный логин или пароль');
      _showLoading(0);
      _showErrorDialog('Возникла ошибка', 'Вы ввели неверный логин или пароль');
      write_token('token', "");
    } else {
      print('Функция кнопки _loginPressed возвращает: ' + token);
      write_token('token', token);
      Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (context) => HomePage()),
          ModalRoute.withName("/Home"));
    }
  }

  Future<void> _showErrorDialog(String title, String text) async {
    return showDialog<void>(
      context: context,
      barrierDismissible: false, // user must tap button!
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: Color.fromRGBO(37, 37, 37, 1),
          title: Text(
            title,
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
          ),
          content: SingleChildScrollView(
            child: ListBody(
              children: <Widget>[
                Text(text, style: TextStyle(color: Colors.white)),
              ],
            ),
          ),
          actions: <Widget>[
            FlatButton(
              textColor: Colors.green,
              onPressed: () {
                Navigator.of(context, rootNavigator: true).pop('dialog');
              },
              child: Text('Закрыть'),
            ),
          ],
        );
      },
    );
  }

  Future<void> _showLoading(int i) async {
    if (i == 1) {
      return showDialog<void>(
        context: context,
        barrierDismissible: false, // user must tap button!
        builder: (BuildContext context) {
          return Center(
              child: Container(
                  width: 100, height: 100, child: CircularProgressIndicator()));
        },
      );
    } else {
      return Navigator.of(context, rootNavigator: true).pop('dialog');
    }
  }
}
