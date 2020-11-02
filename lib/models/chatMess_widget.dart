import 'package:flutter/material.dart';

class ChatMess_Page extends StatefulWidget {
  @override
  _ChatMess_PageState createState() => _ChatMess_PageState();
}

class _ChatMess_PageState extends State<ChatMess_Page> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: const Center(
          child: Text('Имя собеседника'),
        ),
        actions: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
          ),
        ],
      ),
      body: Messages(),
      backgroundColor: Colors.black,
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
