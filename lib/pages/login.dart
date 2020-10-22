import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_auth_buttons/flutter_auth_buttons.dart';
import 'package:u_life/pages/home.dart';
import 'package:u_life/token.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:oauth2_client/oauth2_helper.dart';
import 'package:oauth2_client/google_oauth2_client.dart';

import '../main.dart';

class LoginScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return LoginPage();
  }
}

class LoginPage extends StatefulWidget {
  @override
  State<StatefulWidget> createState() => new _LoginPageState();
}

// Используется для управления тем, входит ли пользователь в систему или создает учетную запись
enum FormType { login, register }

class _LoginPageState extends State<LoginPage> {
  final TextEditingController _emailFilter = new TextEditingController();
  final TextEditingController _passwordFilter = new TextEditingController();
  final TextEditingController l_nameFilter = new TextEditingController();
  final TextEditingController f_nameFilter = new TextEditingController();
  String _email = "";
  String _password = "";
  String l_name = "";
  String f_name = "";
  FormType _form = FormType
      .login; // наша настройка по умолчанию-войти в систему, и мы должны переключиться на создание учетной записи, когда пользователь решит это сделать

  _LoginPageState() {
    _emailFilter.addListener(_emailListen);
    _passwordFilter.addListener(_passwordListen);
    l_nameFilter.addListener(l_nameListen);
    f_nameFilter.addListener(f_nameListen);
  }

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

  // Меняйтесь местами между нашими двумя формами, регистрируясь и входя в систему
  void _formChange() async {
    setState(() {
      if (_form == FormType.register) {
        _form = FormType.login;
      } else {
        _form = FormType.register;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return new Scaffold(
      appBar: AppBar(
        title: new Text("Авторизация uLife"),
        centerTitle: true,
      ),
      body: new Container(
        padding: EdgeInsets.all(16.0),
        child: new Column(
          children: <Widget>[
            _buildTextFields(),
            _buildButtons(),
          ],
        ),
      ),
    );
  }

  Widget _buildTextFields() {
    if (_form == FormType.login) {
      return new Container(
        child: new Column(
          children: <Widget>[
            new Container(
              child: new TextField(
                controller: _emailFilter,
                keyboardType: TextInputType.emailAddress,
                decoration: new InputDecoration(labelText: 'Электронная почта'),
              ),
            ),
            new Container(
              child: new TextField(
                controller: _passwordFilter,
                decoration: new InputDecoration(labelText: 'Пароль'),
                obscureText: true,
              ),
            )
          ],
        ),
      );
    } else {
      return new Container(
        child: new Column(
          children: <Widget>[
            new Container(
              child: new TextField(
                controller: _emailFilter,
                keyboardType: TextInputType.emailAddress,
                decoration: new InputDecoration(labelText: 'Электронная почта'),
              ),
            ),
            new Container(
              child: new TextField(
                controller: _passwordFilter,
                decoration: new InputDecoration(labelText: 'Пароль'),
                obscureText: true,
              ),
            ),
            new Container(
              child: new TextField(
                controller: l_nameFilter,
                decoration: new InputDecoration(labelText: 'Имя пользователя'),
              ),
            ),
            new Container(
              child: new TextField(
                controller: f_nameFilter,
                decoration:
                    new InputDecoration(labelText: 'Фамилия пользователя'),
              ),
            )
          ],
        ),
      );
    }
  }

  Widget _buildButtons() {
    if (_form == FormType.login) {
      return new Container(
        child: new Column(
          children: <Widget>[
            new RaisedButton(
              color: Colors.green,
              textColor: Colors.white,
              child: new Text('Войти'),
              onPressed: _loginPressed,
            ),
            GoogleSignInButton(
              text: 'Войти с помощью Google',
              onPressed: () {
                Oauth2ClientExample();
              },
              darkMode: true, // default: false
            ),
            FacebookSignInButton(
              text: 'Войти с помощью Facebook',
              onPressed: () {
                //_createAccountGoogle();
              },
            ),
            new FlatButton(
              child: new Text(
                'У Вас нет аккаунта? Нажмите тут, что бы зарегистрироваться',
                textAlign: TextAlign.center,
              ),
              onPressed: _formChange,
            ),
            new FlatButton(
              child: new Text('Забыли пароль?'),
              onPressed: _passwordReset,
            )
          ],
        ),
      );
    } else {
      return new Container(
        child: new Column(
          children: <Widget>[
            new RaisedButton(
              color: Colors.green,
              textColor: Colors.white,
              child: new Text('Создать аккаунт'),
              onPressed: _createAccountPressed,
            ),
            GoogleSignInButton(
              text: 'Регистрация с помощью Google',
              onPressed: () {
                Oauth2ClientExample();
              },
              darkMode: true, // default: false
            ),
            FacebookSignInButton(
              text: 'Регистрация с помощью Facebook',
              onPressed: () {
                //_createAccountGoogle();
              },
            ),
            new FlatButton(
              child: new Text('У Вас уже есть аккаунт? Нажмите для входа.'),
              onPressed: _formChange,
            ),
          ],
        ),
      );
    }
  }

  // Эти функции могут самостоятельно содержать любой требуемый authlogic пользователя, все они имеют доступ к _email и _password

  Widget showCircularProgress() {
    if (true) {
      return Center(child: CircularProgressIndicator());
    }
  }

  Future checkLoginToken(String email, String password) async {
    /*email = Uri.encodeQueryComponent(email);
    password = Uri.encodeQueryComponent(password);*/
    var g = await http.post(
      MyApp.URL + '/oauth/login/simple',
      headers: <String, String>{
        'Content-Type': 'application/json; charset=UTF-8',
      },
      body: jsonEncode(<String, String>{
        'e_mail': email,
        'password': password,
      }),
    );

    Map<String, dynamic> respons;
    try {
      respons = jsonDecode(g.body);
    } catch (e) {
      print('error body' + e.toString());
      return;
    }

    print('Функция checkLoginToken содержит: ' + g.body);
    try {
      if (g.statusCode == 200) {
        return respons["token"];
      }

      if (g.statusCode > 299 && g.statusCode < 600) {
        return respons["error"];
      }
    } catch (e) {
      print('error' + e.toString()); //{"error":"sql: no rows in result set"}
      return;
    }

    return "cannot connect to server";
  }

  void _loginPressed() async {
    print('Пользователь хочет войти в систему с помощью $_email и $_password');
    showCircularProgress();
    String token;
    try {
      token = await checkLoginToken(_email, _password);
      print('Ответ сервера: ' + token);
    } catch (e) {
      print('Ошибка: ' + e.toString()); //{"error":"sql: no rows in result set"}
      return;
    }

    if (token == "sql: no rows in result set" ||
        token ==
            "crypto/bcrypt: hashedPassword is not the hash of the given password") {
      //еще одно савнение на пароль
      print('Неверный логин или пароль');
      write_token('token', "");
      return;
    } else {
      print('Функция кнопки _loginPressed возвращает: ' + token);
      write_token('token', token);
      //String fooooo = await read_token('token');
      //print('Сохранено значение ' + fooooo);
      Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (context) => HomePage()),
          ModalRoute.withName("/Home"));
    }
  }

  Future checkReg(
      String email, String password, String l_name, String f_name) async {
    var g = await http.post(
      MyApp.URL + '/oauth/registration/simple',
      headers: <String, String>{
        'Content-Type': 'application/json; charset=UTF-8',
      },
      body: jsonEncode(<String, String>{
        'e_mail': email,
        'password': password,
        'l_name': l_name,
        'f_name': f_name,
      }),
    );

    Map<String, dynamic> respons;
    try {
      respons = jsonDecode(g.body);
    } catch (e) {
      print('error body' + e.toString());
      return;
    }

    print('Функция checkReg содержит: ' + g.body);
    try {
      if (g.statusCode == 200) {
        return respons["message"];
      }

      if (g.statusCode > 299 && g.statusCode < 600) {
        return respons["error"];
      }
    } catch (e) {
      print('error' + e.toString()); //{"error":"sql: no rows in result set"}
      return;
    }

    return "cannot connect to server";
  }

  void _createAccountPressed() async {
    print(
        'Пользователь хочет создать учетную запись с помощью $_email и $_password');
    String return_mess;
    if (_email == "" || _password == "") {
      print('Нет логина или пароля');
      return;
    }
    try {
      return_mess = await checkReg(_email, _password, l_name, f_name);
      print('Ответ сервера: ' + return_mess);
    } catch (e) {
      print('Ошибка: ' + e.toString());
      return;
    }

    if (return_mess ==
            'pq: duplicate key value violates unique constraint \"users_e_mail_key\"' ||
        return_mess == "почта является обязательным полем" ||
        return_mess == "пароль является обязательным полем") {
      //еще одно савнение на пароль
      print('Ошибки');
      return;
    } else {
      print('Функция кнопки _checkReg возвращает: ' + return_mess);
      if (return_mess == "User Created") {
        print('Аккаунт создан');
      }
    }
  }

  Oauth2ClientExample() {
    Oauth2ClientExample();

    Future<void> fetchFiles() async {
      var hlp = OAuth2Helper(GoogleOAuth2Client(
          redirectUri: 'com.teranet.app:/oauth2redirect',
          customUriScheme: 'com.teranet.app'));

      hlp.setAuthorizationParams(
          grantType: OAuth2Helper.AUTHORIZATION_CODE,
          clientId: 'XXX-XXX-XXX',
          clientSecret: 'XXX-XXX-XXX',
          scopes: [MyApp.URL + '/oauth/login/oauth2']);

      var resp = await hlp.get('https://www.googleapis.com/drive/v3/files');

      print(resp.body);
    }
  }

  void _passwordReset() {
    print(
        "Пользователь хочет, чтобы запрос на сброс пароля был отправлен на $_email");
  }
}
