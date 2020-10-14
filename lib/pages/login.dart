import 'package:flutter/material.dart';
import 'package:flutter_auth_buttons/flutter_auth_buttons.dart';
import 'package:u_life/pages/home.dart';
import 'package:u_life/token.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:oauth2_client/oauth2_helper.dart';
import 'package:oauth2_client/google_oauth2_client.dart';
import 'package:flutter_facebook_login/flutter_facebook_login.dart';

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
  String _email = "";
  String _password = "";
  FormType _form = FormType
      .login; // наша настройка по умолчанию-войти в систему, и мы должны переключиться на создание учетной записи, когда пользователь решит это сделать

  _LoginPageState() {
    _emailFilter.addListener(_emailListen);
    _passwordFilter.addListener(_passwordListen);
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
    return new Container(
      child: new Column(
        children: <Widget>[
          new Container(
            child: new TextField(
              controller: _emailFilter,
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
              onPressed: () {
                Oauth2ClientExample();
              },
              darkMode: true, // default: false
            ),
            FacebookSignInButton(
              onPressed: () {
                _loginFacebook();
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
    email = Uri.encodeQueryComponent(email);
    password = Uri.encodeQueryComponent(password);
    var g = await http.post(
      'https://7186ad68888d.ngrok.io/oauth/login/simple',
      headers: <String, String>{
        'Content-Type': 'application/json; charset=UTF-8',
      },
      body: jsonEncode(<String, String>{
        'e_mail': email,
        'password': password,
      }),
    );

    print('Функция checkLoginToken содержит: ' + g.body);
    Map<String, dynamic> respons;
    try {
      respons = jsonDecode(g.body);
    } catch (e) {
      print('error body' + e);
      return;
    }

    print('Функция checkLoginToken содержит: ' + g.body);
    if (g.statusCode == 200) {
      return respons["token"];
    }

    if (g.statusCode > 299 && g.statusCode < 600) {
      return respons["error"];
    }

    return "cannot connect to server";
  }

  static final FacebookLogin facebookSignIn = new FacebookLogin();

  Future<Null> _loginFacebook() async {
    final FacebookLoginResult result = await facebookSignIn.logIn(['email']);

    switch (result.status) {
      case FacebookLoginStatus.loggedIn:
        final FacebookAccessToken accessToken = result.accessToken;
        print('''
         Logged in!
         
         Token: ${accessToken.token}
         User id: ${accessToken.userId}
         Expires: ${accessToken.expires}
         Permissions: ${accessToken.permissions}
         Declined permissions: ${accessToken.declinedPermissions}
         ''');
        break;
      case FacebookLoginStatus.cancelledByUser:
        print('Login cancelled by the user.');
        break;
      case FacebookLoginStatus.error:
        print('Something went wrong with the login process.\n'
            'Here\'s the error Facebook gave us: ${result.errorMessage}');
        break;
    }
  }

  void _loginPressed() async {
    print('Пользователь хочет войти в систему с помощью $_email и $_password');
    showCircularProgress();
    String token;
    try {
      token = await checkLoginToken(_email, _password);
      print('Ошибок нет: ' + token);
    } catch (e) {
      print('error' + e); //{"error":"sql: no rows in result set"}
      return;
    }

    if (token == "sql: no rows in result set") {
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

    /*Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => HomePage()),
    );*/
  }

  void _createAccountPressed() async {
    print(
        'Пользователь хочет создать учетную запись с помощью $_email и $_password');
  }

  void _passwordReset() {
    print(
        "Пользователь хочет, чтобы запрос на сброс пароля был отправлен на $_email");
  }
}

class Oauth2ClientExample {
  Oauth2ClientExample();

  Future<void> fetchFiles() async {
    var hlp = OAuth2Helper(GoogleOAuth2Client(
        redirectUri: 'com.teranet.app:/oauth2redirect',
        customUriScheme: 'com.teranet.app'));

    hlp.setAuthorizationParams(
        grantType: OAuth2Helper.AUTHORIZATION_CODE,
        clientId: 'XXX-XXX-XXX',
        clientSecret: 'XXX-XXX-XXX',
        scopes: ['https://www.googleapis.com/auth/drive.readonly']);

    var resp = await hlp.get('https://www.googleapis.com/drive/v3/files');

    print(resp.body);
  }
}
