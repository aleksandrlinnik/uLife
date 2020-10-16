import 'dart:ffi';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:u_life/models/search_widget.dart';

Map<String, String> months = {
  '01': 'января',
  '02': 'февраля',
  '03': 'марта',
  '04': 'апреля',
  '05': 'мая',
  '06': 'июня',
  '07': 'июля',
  '08': 'августа',
  '09': 'сентября',
  '10': 'октября',
  '11': 'ноября',
  '12': 'декабря'
};

/*Future getupdate_info() async {
  /*email = Uri.encodeQueryComponent(email);
    password = Uri.encodeQueryComponent(password);*/
  var g = await http
      .get(MyApp.URL + '/' + Uri(queryParameters: <String, String>{
        'token': email,
        'q': "гречка",
      }).toString(), headers: <String, String>{
    'Content-Type': 'application/json; charset=UTF-8',
  });
}*/

openSearch(BuildContext context) {
  Navigator.push(
    context,
    MaterialPageRoute(builder: (context) => Search()),
  );
}

class Diary_Widget extends StatefulWidget {
  @override
  _Diary_WidgetState createState() => _Diary_WidgetState();
}

class _Diary_WidgetState extends State<Diary_Widget> {
  @override
  Widget build(BuildContext context) {
    DateTime now = DateTime.now();
    String formattedDateD = DateFormat('dd').format(now);
    String formattedDateM = DateFormat('MM').format(now);
    formattedDateM = months[formattedDateM];
    String formattedDateY = DateFormat('yyyy').format(now);
    return ListView(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(vertical: 15.0),
          color: Colors.green,
          child: Text(
            'Сегодня: $formattedDateD $formattedDateM $formattedDateY года',
            style: TextStyle(color: Colors.white),
            textAlign: TextAlign.center,
          ),
        ),
        Container(
          margin: const EdgeInsets.all(15.0),
          child: Row(
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Оставшиеся калории',
                      style: TextStyle(fontWeight: FontWeight.bold)),
                  Text('Употреблено калории',
                      style: TextStyle(fontWeight: FontWeight.bold)),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text('1900'),
                  Text('0'),
                ],
              )
            ],
          ),
        ),
        TimeToEat(Icons.wb_sunny, 'Завтрак')
      ],
    );
  }
}

class TimeToEat extends StatefulWidget {
  IconData icon;
  String title;
  TimeToEat(IconData icon, String title) {
    this.icon = icon;
    this.title = title;
  }
  @override
  _TimeToEatState createState() => _TimeToEatState(this.icon, this.title);
}

class _TimeToEatState extends State<TimeToEat> {
  IconData icon;
  String title;

  _TimeToEatState(IconData icon, String title) {
    this.icon = icon;
    this.title = title;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
        color: Colors.grey[100],
        child: Column(
          children: [
            Container(
                color: Colors.grey[200],
                padding: const EdgeInsets.all(15.0),
                child: Row(
                  children: [
                    Container(
                      margin: const EdgeInsets.only(right: 15.0),
                      child: Icon(
                        icon,
                        color: Colors.green,
                      ),
                    ),
                    Text(
                      title.toString(),
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    Text(' (10 калорий)')
                  ],
                )),
            Meal(null, '1', 'Название', 1),
            Meal(null, '1', 'Название', 1),
            Meal(null, '1', 'Название', 1),
            Meal(null, '1', 'Название', 1),
            Meal(null, '1', 'Название', 1),
            Meal(null, '1', 'Название', 1),
            Meal(null, '1', 'Название', 1),
            Meal(null, '1', 'Название', 1),
            Meal(null, '1', 'Название', 1),
            Meal(null, '1', 'Название', 1),
            Meal(null, '1', 'Название', 1),
            Meal(null, '1', 'Название', 1),
            Meal(null, '1', 'Название', 1),
            Meal(null, '1', 'Название', 1),
            Meal(null, '1', 'Название', 1),
            Meal(null, '1', 'Название', 1),
            Meal(null, '1', 'Название', 1),
            Meal(null, '1', 'Название', 1),
            Container(
                margin: const EdgeInsets.symmetric(vertical: 10.0),
                child: RaisedButton(
                  color: Colors.green,
                  textColor: Colors.white,
                  child: Text('Добавить продукт'),
                  disabledColor: Colors.green,
                  disabledTextColor: Colors.white,
                  onPressed: openSearch(context),
                ))
          ],
        ));
  }
}

class Meal extends StatelessWidget {
  Float kall;
  String ekv;
  String title;
  int gr;

  Meal(Float kall, String ekv, String title, int gr) {
    this.kall = kall;
    this.ekv = ekv;
    this.gr = gr;
    this.title = title;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(5.0),
      child: Row(
        children: [
          Text(kall.toString()),
          Text(title.toString()),
          Text(ekv.toString()),
          Text(gr.toString()),
        ],
      ),
    );
  }
}
