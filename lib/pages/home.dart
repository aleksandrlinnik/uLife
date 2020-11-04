import 'package:flutter/material.dart';

import 'package:u_life/models/diary_widget.dart';
import 'package:u_life/models/news_widget.dart';
import 'package:u_life/models/chatList_widget.dart';
import 'package:u_life/models/profile_widget.dart';
import 'package:u_life/models/noPage_widget.dart';

import '../main.dart';

class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  var _index = 0;
  void indexDock(index) {
    setState(() {
      _index = index;
    });
  }

  openWidget(index) {
    if (index == 0) return Diary_Widget();
    if (index == 1) return No_Page();
    if (index == 2) return ChatList_Page();
    if (index == 3) return No_Page(); //News_Widget()
    if (index == 4) return Profile_Widget();
  }

  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          backgroundColor: MyApp.Color_background,
          title: Container(
            width: double.infinity,
            child: Text(
              "uLife",
              textAlign: TextAlign.center,
              style: TextStyle(color: MyApp.Color_text),
            ),
          ),
          shadowColor: MyApp.Color_background,
          bottomOpacity: 0.0,
          elevation: 0.0,
        ),
        body: openWidget(_index),
        backgroundColor: MyApp.Color_background,
        bottomNavigationBar: BottomNavigationBar(
          elevation: 0.0,
          type: BottomNavigationBarType.fixed,
          backgroundColor: MyApp.Color_background,
          selectedItemColor: MyApp.Color_accent,
          unselectedItemColor: MyApp.Color_text,
          selectedFontSize: 14,
          unselectedFontSize: 14,
          currentIndex: _index,
          onTap: (value) {
            if (value == 0) {
              print('Дневник');
              indexDock(0);
            }
            if (value == 1) {
              print('Сервисы');
              indexDock(1);
            }
            if (value == 2) {
              print('Чат');
              indexDock(2);
            }
            if (value == 3) {
              print('Лента');
              indexDock(3);
            }
            if (value == 4) {
              print('Профиль');
              indexDock(4);
            }
          },
          items: [
            BottomNavigationBarItem(
              title: Text('Дневник'),
              icon: Icon(Icons.restaurant),
            ),
            BottomNavigationBarItem(
              title: Text('Сервисы'),
              icon: Icon(Icons.apps),
            ),
            BottomNavigationBarItem(
              title: Text('Чат'),
              icon: Icon(Icons.chat),
            ),
            BottomNavigationBarItem(
              title: Text('Лента'),
              icon: Icon(Icons.library_books),
            ),
            BottomNavigationBarItem(
              title: Text('Профиль'),
              icon: Icon(Icons.person),
            ),
          ],
        ));
  }
}
