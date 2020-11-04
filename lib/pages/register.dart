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
  final TextEditingController user_nameFilter = new TextEditingController();

  String _email = "";
  String _password = "";
  String user_name = "";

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

  void user_nameListen() {
    if (user_nameFilter.text.isEmpty) {
      user_name = "";
    } else {
      user_name = user_nameFilter.text;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: MyApp.Color_background,
        title: new Text(
          "uLife",
          style: TextStyle(color: MyApp.Color_text),
        ),
        centerTitle: true,
        shadowColor: MyApp.Color_background,
        bottomOpacity: 0.0,
        elevation: 0.0,
      ),
      body: Container(
        margin: EdgeInsets.all(10.0),
        padding: EdgeInsets.all(20.0),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color: MyApp.Color_block,
        ),
        child: new ListView(children: <Widget>[
          Text(
            'Регистрация',
            style: TextStyle(color: MyApp.Color_text, fontSize: 21),
            textAlign: TextAlign.center,
          ),
          TextField(
            controller: _emailFilter,
            keyboardType: TextInputType.emailAddress,
            decoration: InputDecoration(
                labelText: 'Электронная почта',
                labelStyle: TextStyle(color: MyApp.Color_text),
                fillColor: MyApp.Color_text),
            style: TextStyle(color: MyApp.Color_text),
          ),
          TextField(
            controller: _passwordFilter,
            keyboardType: TextInputType.emailAddress,
            decoration: InputDecoration(
                labelText: 'Пароль',
                labelStyle: TextStyle(color: MyApp.Color_text),
                fillColor: MyApp.Color_text),
            style: TextStyle(color: MyApp.Color_text),
            obscureText: true,
          ),
          TextField(
            controller: user_nameFilter,
            keyboardType: TextInputType.emailAddress,
            decoration: InputDecoration(
                labelText: 'Имя пользователя',
                labelStyle: TextStyle(color: MyApp.Color_text),
                fillColor: MyApp.Color_text),
            style: TextStyle(color: MyApp.Color_text),
          ),
          Container(
            margin: const EdgeInsets.symmetric(vertical: 10.0),
            child: RaisedButton(
                color: MyApp.Color_accent,
                textColor: MyApp.Color_text_button,
                padding: const EdgeInsets.symmetric(horizontal: 15.0),
                child: new Text(
                  'Создать аккаунт',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(18.0)),
                onPressed: registerFunc),
          ),
          /*GoogleSignInButton(
            text: 'Регистрация с помощью Google',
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
              text: 'Регистрация с помощью Facebook',
              textStyle: TextStyle(fontSize: 16, color: Colors.white),
              onPressed: () {
                _showErrorDialog('ОЙ...',
                    'К сожалению эта функция еще недоступна. Мы делаем всё, что бы она появилась в близжайшее время.');
              },
            ),
          ),*/
          FlatButton(
            child: new Text(
              'У Вас уже есть аккаунт? Нажмите для входа.',
              textAlign: TextAlign.center,
              style: TextStyle(color: MyApp.Color_text),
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
      backgroundColor: MyApp.Color_background,
    );
  }

  registerFunc() async {
    _emailListen();
    _passwordListen();
    user_nameListen();
    if (_email == "" || _password == "" || user_name == "") {
      _showErrorDialog('Возникла ошибка',
          'Вы заполнили не все требуемые поля. Проверьте правильность и повторите еще раз.');
      return;
    }
    _showLoading(1);
    print(
        'Пользователь хочет зарегистрироваться в системе с помощью $_email и $_password, $user_name');
    var login = await http.post(
      MyApp.URL + '/oauth/registration/simple',
      headers: <String, String>{
        'Content-Type': 'application/json; charset=UTF-8',
      },
      body: jsonEncode(<String, String>{
        'e_mail': _email,
        'password': _password,
        'Name': user_name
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
      if (register ==
          'pq: duplicate key value violates unique constraint \"users_e_mail_key\"') {
        _showLoading(0);
        _showErrorDialog('Возникла ошибка',
            'Пользователь с такими данными уже зарегистрирован.');
        return;
      }
    } else {
      if (register == "User Created") {
        print('Аккаунт создан');
        Navigator.pushAndRemoveUntil(
            context,
            MaterialPageRoute(builder: (context) => LoginPage()),
            ModalRoute.withName("/Home"));
      } else {
        print('Error: ' + register);
        _showLoading(0);
        _showErrorDialog('Возникла ошибка',
            'Возникла ошибка сервера. Попробуйте повторить запрос позже.');
        return;
      }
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
