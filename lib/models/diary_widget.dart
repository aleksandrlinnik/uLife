import 'dart:ffi';

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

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
          child: Row(
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Оставшиеся калории'),
                  Text('Употреблено калории'),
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
        TimeToEat(wb_sunny, 'Завтрак');
      ],
    );
  }
}

class TimeToEat extends StatefulWidget {
   @override
  _TimeToEatState createState() => _TimeToEatState();
}


class _TimeToEatState extends State<TimeToEat> {
  IconData icon;
  String title;

  TimeToEat(IconData icon, String title){
    this.icon = icon;
    this.title = title;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Column(
        children: [
          Container(
            color: Colors.black26,
            child:
              Row(
                children: [
                  Icon(icon),
                  Text(title.toString()),
                  Text('10 калорий')
                ],
              )
          ),
          Meal(1.5, '1', 'Название', 1)
        ],
      )
    );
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
