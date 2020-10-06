import 'package:flutter/material.dart';

import 'package:u_life/token.dart';

getname() async {
  String s = await read_token('token');
  return s;
}

class HomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    print(getname());

    return Scaffold(
        appBar: AppBar(
          title: const Center(
            child: Text('Текущий вес'),
          ),
          actions: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Icon(Icons.add),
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
                  'Твое пиздатое имя',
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
                  Navigator.pop(context);
                },
              ),
              ListTile(
                leading: Icon(Icons.restaurant),
                title: Text('Дневник'),
                onTap: () {
                  print('Дневник');
                  Navigator.pop(context);
                },
              ),
              ListTile(
                leading: Icon(Icons.map),
                title: Text('Мои планы питания'),
                onTap: () {
                  print('Мои планы питания');
                  Navigator.pop(context);
                },
              ),
              ListTile(
                leading: Icon(Icons.timeline),
                title: Text('Отчёты'),
                onTap: () {
                  print('Отчёты');
                  Navigator.pop(context);
                },
              ),
              ListTile(
                leading: Icon(Icons.fitness_center),
                title: Text('Вес'),
                onTap: () {
                  print('Вес');
                  Navigator.pop(context);
                },
              ),
              ListTile(
                leading: Icon(Icons.date_range),
                title: Text('Диетический календарь'),
                onTap: () {
                  print('Диетический календарь');
                  Navigator.pop(context);
                },
              ),
              ListTile(
                leading: Icon(Icons.insert_photo),
                title: Text('Фотоальбом'),
                onTap: () {
                  print('Фотоальбом');
                  Navigator.pop(context);
                },
              ),
              ListTile(
                leading: Icon(Icons.settings),
                title: Text('Настройки'),
                onTap: () {
                  print('Настройки');
                  Navigator.pop(context);
                },
              ),
              ListTile(
                leading: Icon(Icons.mail_outline),
                title: Text('Обратная связь'),
                onTap: () {
                  print('Обратная связь');
                  Navigator.pop(context);
                },
              ),
            ],
          ),
        ),
        body: null,
        bottomNavigationBar: BottomNavigationBar(
          type: BottomNavigationBarType.fixed,
          backgroundColor: Colors.green,
          selectedItemColor: Colors.white,
          unselectedItemColor: Colors.white.withOpacity(.60),
          selectedFontSize: 14,
          unselectedFontSize: 14,
          onTap: (value) {
            if (value == 0) {
              print('Главная');
            }
            if (value == 1) {
              print('Дневник');
            }
            if (value == 2) {
              print('Отчеты');
            }
            if (value == 3) {
              print('Вес');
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
