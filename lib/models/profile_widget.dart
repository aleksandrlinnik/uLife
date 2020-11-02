import 'package:flutter/material.dart';

import 'package:u_life/token.dart';
import 'package:u_life/pages/login.dart';

class Profile_Widget extends StatefulWidget {
  @override
  _Profile_WidgetState createState() => _Profile_WidgetState();
}

class _Profile_WidgetState extends State<Profile_Widget> {
  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        Container(
          margin: EdgeInsets.all(10.0),
          padding: EdgeInsets.all(20.0),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            color: Color.fromRGBO(37, 37, 37, 1),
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
                            style: TextStyle(color: Colors.white, fontSize: 21),
                          ),
                          Text(
                            'Пользователь/Тренер',
                            textAlign: TextAlign.left,
                            style: TextStyle(
                              color: Colors.white60,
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
            color: Color.fromRGBO(37, 37, 37, 1),
          ),
          child: FlatButton(
            child: Row(
              children: [
                Container(
                    margin: const EdgeInsets.fromLTRB(0, 0, 10, 0),
                    child: Icon(
                      Icons.assistant,
                      color: Colors.white,
                    )),
                Container(
                    child: Text(
                  'Подписка',
                  textAlign: TextAlign.left,
                  style: TextStyle(color: Colors.white),
                )),
              ],
            ),
            onPressed: () {
              _showErrorDialog('ОЙ...',
                  'К сожалению эта функция еще недоступна. Мы делаем всё, что бы она появилась в близжайшее время.');
            },
          ),
        ),
        /*Container(
          margin: EdgeInsets.all(10.0),
          padding: EdgeInsets.all(20.0),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            color: Color.fromRGBO(37, 37, 37, 1),
          ),
          child: null,
        ),*/
        Container(
          margin: const EdgeInsets.all(10.0),
          child: RaisedButton(
              color: Color.fromRGBO(59, 213, 91, 1),
              textColor: Colors.white,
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
            color: Color.fromRGBO(37, 37, 37, 1),
          ),
          child: null,
        ),
        Container(
          margin: EdgeInsets.all(10.0),
          padding: EdgeInsets.all(20.0),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            color: Color.fromRGBO(37, 37, 37, 1),
          ),
          child: null,
        ),
        Container(
          margin: EdgeInsets.all(10.0),
          padding: EdgeInsets.all(20.0),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            color: Color.fromRGBO(37, 37, 37, 1),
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
}
