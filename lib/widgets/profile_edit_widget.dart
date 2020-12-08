import 'package:flutter/material.dart';

import '../main.dart';

class ProfileEdit extends StatefulWidget {
  @override
  _ProfileEditState createState() => _ProfileEditState();
}

class _ProfileEditState extends State<ProfileEdit> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        iconTheme: IconThemeData(
          color: MyApp.Color_text,
        ),
        backgroundColor: MyApp.Color_background,
        title: Text(
          'Редактирование личной информации',
          style: TextStyle(color: MyApp.Color_text),
        ),
        actions: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
          ),
        ],
        bottomOpacity: 0.0,
        elevation: 0.0,
      ),
      body: ListView(
        children: [
          Container(
            margin: EdgeInsets.all(10.0),
            padding: EdgeInsets.all(20.0),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              color: MyApp.Color_block,
            ),
          ),
        ],
      ),
      backgroundColor: MyApp.Color_background,
    );
  }
}
