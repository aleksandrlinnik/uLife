import 'package:flutter/material.dart';

import '../main.dart';

class News_Widget extends StatefulWidget {
  @override
  _News_WidgetState createState() => _News_WidgetState();
}

class _News_WidgetState extends State<News_Widget> {
  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        news(),
        news(),
        news(),
        news(),
        news(),
        news(),
        news(),
        news(),
        news(),
        news(),
        news()
      ],
    );
  }

  news() {
    return Container(
      margin: EdgeInsets.all(10.0),
      padding: EdgeInsets.fromLTRB(20, 20, 20, 0),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: MyApp.Color_block,
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.fromLTRB(0, 0, 10, 0),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(1000.0),
                  child: Image.network(
                      'https://zenithmedicolegal.co.uk/wp-content/uploads/2017/11/team_2-350x450.jpg',
                      fit: BoxFit.cover,
                      width: 55,
                      height: 55),
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Автор поста',
                    textAlign: TextAlign.left,
                    style: TextStyle(color: MyApp.Color_text),
                  ),
                  Text(
                    '5 часов назад',
                    textAlign: TextAlign.left,
                    style: TextStyle(
                      color: MyApp.Color_text,
                      fontSize: 10,
                    ),
                  ),
                ],
              )
            ],
          ),
          Container(
            margin: const EdgeInsets.symmetric(vertical: 15),
            child: Text(
              "With new version of flutter and material theme u need to use the Padding widgett too in order to have an image that doesn't fill its container. For example if you want to insert a rounded image in the AppBar u must use padding or your image will always be as high as the AppBar. Hope this will help someone",
              style: TextStyle(color: MyApp.Color_text),
            ),
          ),
          Container(
            child: Image.network(
                'https://s.fishki.net/upload/users/2017/05/27/237566/7001713c1abc2cd256acf6f6816e063a.jpg'),
          ),
          Row(
            children: [
              FlatButton(
                  padding: const EdgeInsets.all(0),
                  child: Row(
                    children: [
                      Container(
                        margin: const EdgeInsets.fromLTRB(0, 0, 5, 0),
                        child: Icon(
                          Icons.favorite_border,
                          color: MyApp.Color_text,
                        ),
                      ),
                      Text('250',
                          style: TextStyle(
                              color: MyApp.Color_text,
                              fontWeight: FontWeight.bold))
                    ],
                  ),
                  onPressed: () {
                    _showErrorDialog('ОЙ...',
                        'К сожалению эта функция еще недоступна. Мы делаем всё, что бы она появилась в близжайшее время.');
                  }),
              FlatButton(
                  padding: const EdgeInsets.all(0),
                  child: Row(
                    children: [
                      Container(
                        margin: const EdgeInsets.fromLTRB(0, 0, 5, 0),
                        child: Icon(
                          Icons.chat_bubble_outline,
                          color: MyApp.Color_text,
                        ),
                      ),
                      Text('1',
                          style: TextStyle(
                              color: MyApp.Color_text,
                              fontWeight: FontWeight.bold))
                    ],
                  ),
                  onPressed: () {
                    _showErrorDialog('ОЙ...',
                        'К сожалению эта функция еще недоступна. Мы делаем всё, что бы она появилась в близжайшее время.');
                  }),
            ],
          )
        ],
      ),
    );
  }

  Future<void> _showErrorDialog(String title, String text) async {
    return showDialog<void>(
      context: context,
      barrierDismissible: false, // user must tap button!
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: MyApp.Color_block,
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
}
