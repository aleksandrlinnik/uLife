import 'package:flutter/material.dart';

class Diary_Widget extends StatefulWidget {
  @override
  _Diary_WidgetState createState() => _Diary_WidgetState();
}

class _Diary_WidgetState extends State<Diary_Widget> {
  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(vertical: 15.0),
          color: Colors.green,
          child: Text(
            'Сегодня: formatter',
            style: TextStyle(color: Colors.white),
            textAlign: TextAlign.center,
          ),
        )
      ],
    );
  }
}
