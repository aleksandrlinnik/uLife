import 'package:flutter/material.dart';
import 'package:dash_chat/dash_chat.dart';

import '../main.dart';

class ChatMess_Page extends StatefulWidget {
  @override
  _ChatMess_PageState createState() => _ChatMess_PageState();
}

class _ChatMess_PageState extends State<ChatMess_Page> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        iconTheme: IconThemeData(
          color: MyApp.Color_text,
        ),
        backgroundColor: MyApp.Color_background,
        title: Text(
          'Имя собеседника',
          style: TextStyle(
            color: MyApp.Color_text,
          ),
        ),
        actions: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
          ),
        ],
        bottomOpacity: 0.0,
        elevation: 0.0,
      ),
      body: Messages(),
      backgroundColor: MyApp.Color_background,
    );
  }
}

class Messages extends StatefulWidget {
  @override
  _MessagesState createState() => _MessagesState();
}

class _MessagesState extends State<Messages> {
  @override
  Widget build(BuildContext context) {
    return Container();
  }
}
