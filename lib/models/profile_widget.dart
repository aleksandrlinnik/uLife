import 'package:flutter/material.dart';

import 'package:u_life/token.dart';
import 'package:u_life/pages/login.dart';
import 'package:u_life/pages/home.dart';

import '../main.dart';

class Profile_Widget extends StatefulWidget {
  @override
  _Profile_WidgetState createState() => _Profile_WidgetState();
}

class _Profile_WidgetState extends State<Profile_Widget> {
  var _character = MyApp.theme;

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        Container(
          margin: EdgeInsets.all(10.0),
          padding: EdgeInsets.all(20.0),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            color: MyApp.Color_block,
          ),
          child: FlatButton(
            padding: const EdgeInsets.all(0),
            child: Column(
              children: [
                Container(
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.fromLTRB(0, 0, 10, 0),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(1000.0),
                          child: Image.network(
                              'https://zenithmedicolegal.co.uk/wp-content/uploads/2017/11/team_2-350x450.jpg',
                              fit: BoxFit.cover,
                              width: 75,
                              height: 75),
                        ),
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Имя пользователя',
                            textAlign: TextAlign.left,
                            style: TextStyle(
                                color: MyApp.Color_text, fontSize: 21),
                          ),
                          Text(
                            'Пользователь/Тренер',
                            textAlign: TextAlign.left,
                            style: TextStyle(
                              color: MyApp.Color_text,
                              fontSize: 14,
                            ),
                          ),
                        ],
                      )
                    ],
                  ),
                ),
              ],
            ),
            onPressed: () {
              _showErrorDialog('ОЙ...',
                  'К сожалению эта функция еще недоступна. Мы делаем всё, что бы она появилась в близжайшее время.');
            },
          ),
        ),
        Container(
          margin: EdgeInsets.all(10.0),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            color: MyApp.Color_block,
          ),
          child: FlatButton(
            child: Row(
              children: [
                Container(
                    margin: const EdgeInsets.fromLTRB(0, 0, 10, 0),
                    child: Icon(
                      Icons.assistant,
                      color: MyApp.Color_accent,
                    )),
                Container(
                    child: Text(
                  'Подписка',
                  textAlign: TextAlign.left,
                  style: TextStyle(color: MyApp.Color_text),
                )),
              ],
            ),
            onPressed: () {
              _showErrorDialog('ОЙ...',
                  'К сожалению эта функция еще недоступна. Мы делаем всё, что бы она появилась в близжайшее время.');
            },
          ),
        ),
        Container(
          margin: EdgeInsets.all(10.0),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            color: MyApp.Color_block,
          ),
          child: FlatButton(
            child: Row(
              children: [
                Container(
                    margin: const EdgeInsets.fromLTRB(0, 0, 10, 0),
                    child: Icon(
                      Icons.wb_sunny,
                      color: MyApp.Color_accent,
                    )),
                Container(
                    child: Text(
                  'Цветовая схема',
                  textAlign: TextAlign.left,
                  style: TextStyle(color: MyApp.Color_text),
                )),
              ],
            ),
            onPressed: () {
              _showTheme();
            },
          ),
        ),

        /*Container(
          margin: EdgeInsets.all(10.0),
          padding: EdgeInsets.all(20.0),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            color: MyApp.Color_block,
          ),
          child: null,
        ),*/
        Container(
          margin: const EdgeInsets.all(10.0),
          child: RaisedButton(
              color: MyApp.Color_accent,
              textColor: MyApp.Color_text_button,
              padding: const EdgeInsets.symmetric(horizontal: 15.0),
              child: new Text(
                'Выйти',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(18.0)),
              onPressed: () {
                print('Exit');
                delete_token('token');
                Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(builder: (context) => LoginPage()),
                    ModalRoute.withName("/Home"));
              }),
        ),
        /*Container(
          margin: EdgeInsets.all(10.0),
          padding: EdgeInsets.all(20.0),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            color: MyApp.Color_block,
          ),
          child: null,
        ),
        Container(
          margin: EdgeInsets.all(10.0),
          padding: EdgeInsets.all(20.0),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            color: MyApp.Color_block,
          ),
          child: null,
        ),
        Container(
          margin: EdgeInsets.all(10.0),
          padding: EdgeInsets.all(20.0),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            color: MyApp.Color_block,
          ),
          child: null,
        ),*/
      ],
    );
  }

  Future<void> _showErrorDialog(String title, String text) async {
    return showDialog<void>(
      context: context,
      barrierDismissible: false, // user must tap button!
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: MyApp.Color_background,
          title: Text(
            title,
            style:
                TextStyle(color: MyApp.Color_text, fontWeight: FontWeight.bold),
          ),
          content: SingleChildScrollView(
            child: ListBody(
              children: <Widget>[
                Text(text, style: TextStyle(color: MyApp.Color_text)),
              ],
            ),
          ),
          actions: <Widget>[
            FlatButton(
              textColor: MyApp.Color_accent,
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

  Future<void> _showTheme() async {
    return showDialog<void>(
      context: context,
      barrierDismissible: false, // user must tap button!
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: MyApp.Color_background,
          title: Text(
            'Выберите цветовую схему приложения',
            style: TextStyle(color: MyApp.Color_text),
          ),
          contentPadding: EdgeInsets.zero,
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                title: Text(
                  'Системная тема',
                  style: TextStyle(color: MyApp.Color_text),
                ),
                leading: Radio(
                  activeColor: MyApp.Color_accent,
                  value: '0',
                  groupValue: _character,
                  onChanged: (value) {
                    _character = value;
                    MyApp.theme = '0';
                    write_token('theme', '0');
                    setState(() {
                      MyApp.loading_theme('update');
                    });
                    Navigator.pushAndRemoveUntil(
                        context,
                        MaterialPageRoute(builder: (context) => HomePage()),
                        ModalRoute.withName("/Home"));
                  },
                ),
              ),
              ListTile(
                title: Text(
                  'Светлая тема',
                  style: TextStyle(color: MyApp.Color_text),
                ),
                leading: Radio(
                  activeColor: MyApp.Color_accent,
                  value: '1',
                  groupValue: _character,
                  onChanged: (value) {
                    _character = value;
                    MyApp.theme = '1';
                    write_token('theme', '1');
                    setState(() {
                      MyApp.loading_theme('update');
                    });
                    Navigator.pushAndRemoveUntil(
                        context,
                        MaterialPageRoute(builder: (context) => HomePage()),
                        ModalRoute.withName("/Home"));
                  },
                ),
              ),
              ListTile(
                title: Text(
                  'Тёмная тема',
                  style: TextStyle(color: MyApp.Color_text),
                ),
                leading: Radio(
                  activeColor: MyApp.Color_accent,
                  value: '2',
                  groupValue: _character,
                  onChanged: (value) {
                    _character = value;
                    MyApp.theme = '2';
                    write_token('theme', '2');
                    setState(() {
                      MyApp.loading_theme('update');
                    });
                    Navigator.pushAndRemoveUntil(
                        context,
                        MaterialPageRoute(builder: (context) => HomePage()),
                        ModalRoute.withName("/Home"));
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
