import 'package:flutter/material.dart';

import 'package:u_life/widgets/diary_widget.dart';
import 'package:u_life/widgets/news_widget.dart';
import 'package:u_life/widgets/chatList_widget.dart';
import 'package:u_life/widgets/profile_widget.dart';
import 'package:u_life/widgets/noPage_widget.dart';

import '../main.dart';

class HomePage extends StatefulWidget {
  int indexP;
  HomePage(int index) {
    if (index != null) {
      indexP = index;
    } else {
      indexP = 0;
    }
  }
  @override
  _HomePageState createState() => _HomePageState(indexP);
}

class _HomePageState extends State<HomePage> {
  var _index = 0;

  _HomePageState(int index) {
    if (index != null) {
      _index = index;
    } else {
      _index = 0;
    }
  }

  @override
  void indexDock(index) {
    setState(() {
      _index = index;
    });
  }

  openWidget(index) {
    if (index == 0) return Diary_Widget();
    if (index == 1) return No_Page();
    if (index == 2) return ChatList_Page();
    if (index == 3) return News_Widget();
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
              indexDock(0);
            }
            if (value == 1) {
              indexDock(1);
            }
            if (value == 2) {
              indexDock(2);
            }
            if (value == 3) {
              indexDock(3);
            }
            if (value == 4) {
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
