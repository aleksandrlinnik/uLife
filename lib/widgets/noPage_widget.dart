import 'package:flutter/material.dart';

import '../main.dart';

class No_Page extends StatefulWidget {
  @override
  _No_PageState createState() => _No_PageState();
}

class _No_PageState extends State<No_Page> {
  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        Container(
          margin: const EdgeInsets.symmetric(vertical: 30.0),
          padding: const EdgeInsets.symmetric(horizontal: 20.0),
          child: Icon(
            Icons.brush,
            color: MyApp.Color_accent,
            size: 200,
          ),
        ),
        Container(
          child: Text(
            'Нам нужно еще немного времени',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: MyApp.Color_text,
              fontSize: 36,
            ),
          ),
        ),
        Container(
          margin: const EdgeInsets.symmetric(vertical: 30.0),
          padding: const EdgeInsets.symmetric(horizontal: 20.0),
          child: Text(
            'Иногда, для того чтобы добиться результатов, необходимо затратить некоторое количество времени.\n\nМы активно работаем надо созданием это страницы. Совсем скоро она появиться тут.',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: MyApp.Color_text,
              fontSize: 16,
            ),
          ),
        )
      ],
    );
  }
}
