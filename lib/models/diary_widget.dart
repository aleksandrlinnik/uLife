import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:u_life/models/search_widget.dart';

/*Map<String, String> months = {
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

DateTime now = DateTime.now();
String formattedDateD = DateFormat('dd').format(now);
String formattedDateM = DateFormat('MM').format(now);
formattedDateM = months[formattedDateM];
String formattedDateY = DateFormat('yyyy').format(now);
print('Сегодня: $formattedDateD $formattedDateM $formattedDateY года');*/

class Diary_Widget extends StatefulWidget {
  @override
  _Diary_WidgetState createState() => _Diary_WidgetState();
}

class _Diary_WidgetState extends State<Diary_Widget> {
  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        //Каллории общие
        Container(
            margin: EdgeInsets.all(10.0),
            padding: EdgeInsets.all(20.0),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              color: Color.fromRGBO(37, 37, 37, 1),
            ),
            child: null),
        //еда по часам
        Container(
            margin: EdgeInsets.all(10.0),
            padding: EdgeInsets.all(20.0),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              color: Color.fromRGBO(37, 37, 37, 1),
            ),
            child: null),
        //Вода
        Container(
            margin: EdgeInsets.all(10.0),
            padding: EdgeInsets.all(20.0),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              color: Color.fromRGBO(37, 37, 37, 1),
            ),
            child: null),
        //Сон
        Container(
            margin: EdgeInsets.all(10.0),
            padding: EdgeInsets.all(20.0),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              color: Color.fromRGBO(37, 37, 37, 1),
            ),
            child: null),
      ],
    );
  }
}
