import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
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
                  print('Тест главная ');
                  Navigator.pop(context);
                },
              ),
              ListTile(
                leading: Icon(Icons.restaurant),
                title: Text('Дневник'),
              ),
              ListTile(
                leading: Icon(Icons.map),
                title: Text('Мои планы питания'),
              ),
              ListTile(
                leading: Icon(Icons.timeline),
                title: Text('Отчёты'),
              ),
              ListTile(
                leading: Icon(Icons.fitness_center),
                title: Text('Вес'),
              ),
              ListTile(
                leading: Icon(Icons.date_range),
                title: Text('Диетический календарь'),
              ),
              ListTile(
                leading: Icon(Icons.insert_photo),
                title: Text('Фотоальбом'),
              ),
              ListTile(
                leading: Icon(Icons.settings),
                title: Text('Настройки'),
              ),
              ListTile(
                leading: Icon(Icons.mail_outline),
                title: Text('Обратная связь'),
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
            if(value = '0')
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
