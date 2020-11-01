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
            child: Column(
              children: [
                Container(
                  padding: const EdgeInsets.fromLTRB(0, 0, 0, 10),
                  margin: const EdgeInsets.fromLTRB(0, 0, 0, 10),
                  decoration: BoxDecoration(
                    border: Border(
                        bottom: BorderSide(color: Colors.white38, width: 1.0)),
                  ),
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
                            'Стандартная версия',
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
                Row(
                  children: [
                    Expanded(
                        flex: 1,
                        child: Icon(
                          Icons.style,
                          color: Colors.white,
                        )),
                    Expanded(
                      flex: 1,
                      child: Icon(
                        Icons.assessment,
                        color: Colors.white,
                      ),
                    ),
                    Expanded(
                        flex: 1,
                        child: Icon(
                          Icons.casino,
                          color: Colors.white,
                        )),
                    Expanded(
                      flex: 1,
                      child: Icon(
                        Icons.beenhere,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
                Row(
                  children: [
                    Expanded(
                      flex: 1,
                      child: Text(
                        'Анализы',
                        textAlign: TextAlign.center,
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                    Expanded(
                      flex: 1,
                      child: Text(
                        'Отчёты',
                        textAlign: TextAlign.center,
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                    Expanded(
                      flex: 1,
                      child: Text(
                        'Вес',
                        textAlign: TextAlign.center,
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                    Expanded(
                      flex: 1,
                      child: Text(
                        'Тарифы',
                        textAlign: TextAlign.center,
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  ],
                ),
              ],
            )),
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
}
