import 'package:flutter/material.dart';
import 'package:u_life/pages/login.dart';
import 'package:u_life/models/home_widget.dart';
import 'package:u_life/models/diary_widget.dart';
import 'package:u_life/models/reports_widget.dart';

import 'package:u_life/token.dart';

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
    if (index == 0) return Home_Widget();
    if (index == 1) return Diary_Widget();
    if (index == 2) return Reports_Widget();
    //if (index == 3) return Home_Widget();
  }

  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: const Center(
            child: Text('uLife'),
          ),
          actions: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              //child: Icon(Icons.add),
            ),
          ],
          backgroundColor: Colors.green,
        ),
        drawer: Drawer(
          child: ListView(
            padding: EdgeInsets.zero,
            children: <Widget>[
              DrawerHeader(
                decoration: BoxDecoration(
                  color: Colors.green,
                ),
                child: Text(
                  'uLife',
                  style: TextStyle(
                    color: Colors.white,
                    //fontSize: 24,
                  ),
                ),
              ),
              ListTile(
                leading: Icon(Icons.home),
                title: Text('Главная'),
                onTap: () {
                  print('Главная');
                  indexDock(0);
                  Navigator.pop(context);
                },
              ),
              ListTile(
                leading: Icon(Icons.restaurant),
                title: Text('Дневник'),
                onTap: () {
                  print('Дневник');
                  indexDock(1);
                  Navigator.pop(context);
                },
              ),
              ListTile(
                leading: Icon(Icons.timeline),
                title: Text('Отчёты'),
                onTap: () {
                  print('Отчёты');
                  indexDock(2);
                  Navigator.pop(context);
                },
              ),
              ListTile(
                leading: Icon(Icons.fitness_center),
                title: Text('Вес'),
                onTap: () {
                  print('Вес');
                  indexDock(3);
                  Navigator.pop(context);
                },
              ),
              ListTile(
                leading: Icon(Icons.map),
                title: Text('Мои планы питания'),
                onTap: () {
                  print('Мои планы питания');
                  indexDock(4);
                  Navigator.pop(context);
                },
              ),
              ListTile(
                leading: Icon(Icons.date_range),
                title: Text('Диетический календарь'),
                onTap: () {
                  print('Диетический календарь');
                  indexDock(5);
                  Navigator.pop(context);
                },
              ),
              ListTile(
                leading: Icon(Icons.settings),
                title: Text('Настройки'),
                onTap: () {
                  print('Настройки');
                  indexDock(6);
                  Navigator.pop(context);
                },
              ),
              ListTile(
                leading: Icon(Icons.mail_outline),
                title: Text('Обратная связь'),
                onTap: () {
                  print('Обратная связь');
                  indexDock(7);
                  Navigator.pop(context);
                },
              ),
              ListTile(
                leading: Icon(Icons.exit_to_app),
                title: Text('Выйти'),
                onTap: () {
                  print('Выйти');
                  delete_token('token');
                  Navigator.pop(context);
                  Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(builder: (context) => LoginPage()),
                      ModalRoute.withName("/Home"));
                },
              ),
            ],
          ),
        ),
        body: openWidget(_index),
        bottomNavigationBar: BottomNavigationBar(
          type: BottomNavigationBarType.fixed,
          backgroundColor: Colors.green,
          selectedItemColor: Colors.white,
          unselectedItemColor: Colors.white.withOpacity(.60),
          selectedFontSize: 14,
          unselectedFontSize: 14,
          currentIndex: _index,
          onTap: (value) {
            if (value == 0) {
              print('Главная');
              indexDock(0);
            }
            if (value == 1) {
              print('Дневник');
              indexDock(1);
            }
            if (value == 2) {
              print('Отчеты');
              indexDock(2);
            }
            if (value == 3) {
              print('Вес');
              indexDock(3);
            }
          },
          items: [
            BottomNavigationBarItem(
              title: Text('Главная'),
              icon: Icon(Icons.home),
            ),
            BottomNavigationBarItem(
              title: Text('Дневник'),
              icon: Icon(Icons.restaurant),
            ),
            BottomNavigationBarItem(
              title: Text('Отчеты'),
              icon: Icon(Icons.timeline),
            ),
            BottomNavigationBarItem(
              title: Text('Вес'),
              icon: Icon(Icons.fitness_center),
            ),
          ],
        ));
  }
}
