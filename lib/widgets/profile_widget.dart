import 'package:flutter/material.dart';

import 'package:u_life/token.dart';
import 'package:u_life/widgets/profile_edit_widget.dart';
import 'package:u_life/pages/login.dart';
import 'package:u_life/pages/premium.dart';
import 'package:u_life/widgets/edit_diary_widget.dart';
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
                          child: Image.network('${MyApp.avatar_url}',
                              fit: BoxFit.cover, width: 75, height: 75),
                        ),
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '${MyApp.first_name} ${MyApp.last_name}',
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
              Navigator.push(context,
                  MaterialPageRoute(builder: (context) => ProfileEdit()));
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
              Navigator.push(context,
                  MaterialPageRoute(builder: (context) => PremiumPage()));
            },
          ),
        ),
        Container(
          margin: EdgeInsets.all(10.0),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            color: MyApp.Color_block,
          ),
          child: Column(
            children: [
              FlatButton(
                child: Row(
                  children: [
                    Container(
                        margin: const EdgeInsets.fromLTRB(0, 0, 10, 0),
                        child: Icon(
                          Icons.flag, //science
                          color: MyApp.Color_accent,
                        )),
                    Container(
                        child: Text(
                      'Мои цели',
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
              FlatButton(
                child: Row(
                  children: [
                    Container(
                        margin: const EdgeInsets.fromLTRB(0, 0, 10, 0),
                        child: Icon(
                          Icons.science, //science
                          color: MyApp.Color_accent,
                        )),
                    Container(
                        child: Text(
                      'Мои анализы',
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
              FlatButton(
                child: Row(
                  children: [
                    Container(
                        margin: const EdgeInsets.fromLTRB(0, 0, 10, 0),
                        child: Icon(
                          Icons.timeline,
                          color: MyApp.Color_accent,
                        )),
                    Container(
                        child: Text(
                      'Замеры',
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
              FlatButton(
                child: Row(
                  children: [
                    Container(
                        margin: const EdgeInsets.fromLTRB(0, 0, 10, 0),
                        child: Icon(
                          Icons.bar_chart, //bar_chart
                          color: MyApp.Color_accent,
                        )),
                    Container(
                        child: Text(
                      'Отчёты',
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
              FlatButton(
                child: Row(
                  children: [
                    Container(
                        margin: const EdgeInsets.fromLTRB(0, 0, 10, 0),
                        child: Icon(
                          Icons.fitness_center,
                          color: MyApp.Color_accent,
                        )),
                    Container(
                        child: Text(
                      'Вес',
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
            ],
          ),
        ),
        Container(
          margin: EdgeInsets.all(10.0),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            color: MyApp.Color_block,
          ),
          child: Column(
            children: [
              FlatButton(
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
            ],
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
          margin: const EdgeInsets.symmetric(horizontal: 10.0),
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
                delete_storage('token');
                delete_storage('first_name');
                delete_storage('last_name');
                delete_storage('avatar_url');
                Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(builder: (context) => LoginPage()),
                    ModalRoute.withName("/Home"));
              }),
        ),
        FlatButton(
          child: Text(
            'О приложении',
            style: TextStyle(color: MyApp.Color_text60),
          ),
          onPressed: () {
            _showErrorDialog('uLife',
                'uLife – это уникальное приложение, чтобы просто найти информацию о питательной ценности пищевых продуктов, которые Вы едите, а также легко отслеживать ваши блюда, медицинские показатели и вес.\n\nОсновными функциями приложения являются:\n• Пищевой дневник;\n• Общение со специалистами;\n• Слежение за весом;\n• Отчётность и цели.');
          },
        )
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
    if (_character == null || _character == '' || _character == 'null') {
      _character = '0';
    }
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
          actions: <Widget>[
            FlatButton(
              textColor: MyApp.Color_accent,
              onPressed: () {
                Navigator.of(context, rootNavigator: true).pop('dialog');
              },
              child: Text('Закрыть'),
            ),
          ],
          content: Container(
            padding: const EdgeInsets.all(10),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(children: [
                  Radio(
                    activeColor: MyApp.Color_accent,
                    value: '0',
                    groupValue: _character,
                    onChanged: (value) {
                      _character = value;
                      MyApp.theme = '0';
                      delete_storage('theme');
                      setState(() {
                        MyApp.loading_info('update');
                      });
                      Navigator.pushAndRemoveUntil(
                          context,
                          MaterialPageRoute(builder: (context) => HomePage(4)),
                          ModalRoute.withName("/Home"));
                    },
                  ),
                  GestureDetector(
                      onTap: () {
                        _character = '0';
                        MyApp.theme = '0';
                        delete_storage('theme');
                        setState(() {
                          MyApp.loading_info('update');
                        });
                        Navigator.pushAndRemoveUntil(
                            context,
                            MaterialPageRoute(
                                builder: (context) => HomePage(4)),
                            ModalRoute.withName("/Home"));
                      },
                      child: Text(
                        'Системная тема',
                        style: TextStyle(color: MyApp.Color_text),
                      )),
                ]),
                Row(children: [
                  Radio(
                    activeColor: MyApp.Color_accent,
                    value: '1',
                    groupValue: _character,
                    onChanged: (value) {
                      _character = value;
                      MyApp.theme = '1';
                      write_storage('theme', '1');
                      setState(() {
                        MyApp.loading_info('update');
                      });
                      Navigator.pushAndRemoveUntil(
                          context,
                          MaterialPageRoute(builder: (context) => HomePage(4)),
                          ModalRoute.withName("/Home"));
                    },
                  ),
                  GestureDetector(
                      onTap: () {
                        _character = '1';
                        MyApp.theme = '1';
                        write_storage('theme', '1');
                        setState(() {
                          MyApp.loading_info('update');
                        });
                        Navigator.pushAndRemoveUntil(
                            context,
                            MaterialPageRoute(
                                builder: (context) => HomePage(4)),
                            ModalRoute.withName("/Home"));
                      },
                      child: Text(
                        'Светло-зеленая тема',
                        style: TextStyle(color: MyApp.Color_text),
                      )),
                ]),
                Row(children: [
                  Radio(
                    activeColor: MyApp.Color_accent,
                    value: '2',
                    groupValue: _character,
                    onChanged: (value) {
                      _character = value;
                      MyApp.theme = '2';
                      write_storage('theme', '2');
                      setState(() {
                        MyApp.loading_info('update');
                      });
                      Navigator.pushAndRemoveUntil(
                          context,
                          MaterialPageRoute(builder: (context) => HomePage(4)),
                          ModalRoute.withName("/Home"));
                    },
                  ),
                  GestureDetector(
                      onTap: () {
                        _character = '2';
                        MyApp.theme = '2';
                        write_storage('theme', '2');
                        setState(() {
                          MyApp.loading_info('update');
                        });
                        Navigator.pushAndRemoveUntil(
                            context,
                            MaterialPageRoute(
                                builder: (context) => HomePage(4)),
                            ModalRoute.withName("/Home"));
                      },
                      child: Text(
                        'Темно-зеленая тема',
                        style: TextStyle(color: MyApp.Color_text),
                      )),
                ]),
                Row(children: [
                  Radio(
                    activeColor: MyApp.Color_accent,
                    value: '3',
                    groupValue: _character,
                    onChanged: (value) {
                      _character = value;
                      MyApp.theme = '3';
                      write_storage('theme', '3');
                      setState(() {
                        MyApp.loading_info('update');
                      });
                      Navigator.pushAndRemoveUntil(
                          context,
                          MaterialPageRoute(builder: (context) => HomePage(4)),
                          ModalRoute.withName("/Home"));
                    },
                  ),
                  GestureDetector(
                      onTap: () {
                        _character = '3';
                        MyApp.theme = '3';
                        write_storage('theme', '3');
                        setState(() {
                          MyApp.loading_info('update');
                        });
                        Navigator.pushAndRemoveUntil(
                            context,
                            MaterialPageRoute(
                                builder: (context) => HomePage(4)),
                            ModalRoute.withName("/Home"));
                      },
                      child: Text(
                        'Светло-красная тема',
                        style: TextStyle(color: MyApp.Color_text),
                      )),
                ]),
                Row(children: [
                  Radio(
                    activeColor: MyApp.Color_accent,
                    value: '4',
                    groupValue: _character,
                    onChanged: (value) {
                      _character = value;
                      MyApp.theme = '4';
                      write_storage('theme', '4');
                      setState(() {
                        MyApp.loading_info('update');
                      });
                      Navigator.pushAndRemoveUntil(
                          context,
                          MaterialPageRoute(builder: (context) => HomePage(4)),
                          ModalRoute.withName("/Home"));
                    },
                  ),
                  GestureDetector(
                      onTap: () {
                        _character = '4';
                        MyApp.theme = '4';
                        write_storage('theme', '4');
                        setState(() {
                          MyApp.loading_info('update');
                        });
                        Navigator.pushAndRemoveUntil(
                            context,
                            MaterialPageRoute(
                                builder: (context) => HomePage(4)),
                            ModalRoute.withName("/Home"));
                      },
                      child: Text(
                        'Темно-красная тема',
                        style: TextStyle(color: MyApp.Color_text),
                      )),
                ]),
                Row(children: [
                  Radio(
                    activeColor: MyApp.Color_accent,
                    value: '5',
                    groupValue: _character,
                    onChanged: (value) {
                      _character = value;
                      MyApp.theme = '5';
                      write_storage('theme', '5');
                      setState(() {
                        MyApp.loading_info('update');
                      });
                      Navigator.pushAndRemoveUntil(
                          context,
                          MaterialPageRoute(builder: (context) => HomePage(4)),
                          ModalRoute.withName("/Home"));
                    },
                  ),
                  GestureDetector(
                      onTap: () {
                        _character = '5';
                        MyApp.theme = '5';
                        write_storage('theme', '5');
                        setState(() {
                          MyApp.loading_info('update');
                        });
                        Navigator.pushAndRemoveUntil(
                            context,
                            MaterialPageRoute(
                                builder: (context) => HomePage(4)),
                            ModalRoute.withName("/Home"));
                      },
                      child: Text(
                        'Светло-синяя тема',
                        style: TextStyle(color: MyApp.Color_text),
                      )),
                ]),
                Row(children: [
                  Radio(
                    activeColor: MyApp.Color_accent,
                    value: '6',
                    groupValue: _character,
                    onChanged: (value) {
                      _character = value;
                      MyApp.theme = '6';
                      write_storage('theme', '6');
                      setState(() {
                        MyApp.loading_info('update');
                      });
                      Navigator.pushAndRemoveUntil(
                          context,
                          MaterialPageRoute(builder: (context) => HomePage(4)),
                          ModalRoute.withName("/Home"));
                    },
                  ),
                  GestureDetector(
                      onTap: () {
                        _character = '6';
                        MyApp.theme = '6';
                        write_storage('theme', '6');
                        setState(() {
                          MyApp.loading_info('update');
                        });
                        Navigator.pushAndRemoveUntil(
                            context,
                            MaterialPageRoute(
                                builder: (context) => HomePage(4)),
                            ModalRoute.withName("/Home"));
                      },
                      child: Text(
                        'Темно-синяя тема',
                        style: TextStyle(color: MyApp.Color_text),
                      )),
                ]),
                Row(children: [
                  Radio(
                    activeColor: MyApp.Color_accent,
                    value: '7',
                    groupValue: _character,
                    onChanged: (value) {
                      _character = value;
                      MyApp.theme = '7';
                      write_storage('theme', '7');
                      setState(() {
                        MyApp.loading_info('update');
                      });
                      Navigator.pushAndRemoveUntil(
                          context,
                          MaterialPageRoute(builder: (context) => HomePage(4)),
                          ModalRoute.withName("/Home"));
                    },
                  ),
                  GestureDetector(
                      onTap: () {
                        _character = '7';
                        MyApp.theme = '7';
                        write_storage('theme', '7');
                        setState(() {
                          MyApp.loading_info('update');
                        });
                        Navigator.pushAndRemoveUntil(
                            context,
                            MaterialPageRoute(
                                builder: (context) => HomePage(4)),
                            ModalRoute.withName("/Home"));
                      },
                      child: Text(
                        'Светло-серая тема',
                        style: TextStyle(color: MyApp.Color_text),
                      )),
                ]),
                Row(children: [
                  Radio(
                    activeColor: MyApp.Color_accent,
                    value: '8',
                    groupValue: _character,
                    onChanged: (value) {
                      _character = value;
                      MyApp.theme = '8';
                      write_storage('theme', '8');
                      setState(() {
                        MyApp.loading_info('update');
                      });
                      Navigator.pushAndRemoveUntil(
                          context,
                          MaterialPageRoute(builder: (context) => HomePage(4)),
                          ModalRoute.withName("/Home"));
                    },
                  ),
                  GestureDetector(
                      onTap: () {
                        _character = '8';
                        MyApp.theme = '8';
                        write_storage('theme', '8');
                        setState(() {
                          MyApp.loading_info('update');
                        });
                        Navigator.pushAndRemoveUntil(
                            context,
                            MaterialPageRoute(
                                builder: (context) => HomePage(4)),
                            ModalRoute.withName("/Home"));
                      },
                      child: Text(
                        'Темно-серая тема',
                        style: TextStyle(color: MyApp.Color_text),
                      )),
                ]),
              ],
            ),
          ),
        );
      },
    );
  }
}
