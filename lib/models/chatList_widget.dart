import 'package:flutter/material.dart';
import 'package:u_life/models/chatMess_widget.dart';

import '../main.dart';

class ChatList_Page extends StatefulWidget {
  @override
  _ChatList_PageState createState() => _ChatList_PageState();
}

class _ChatList_PageState extends State<ChatList_Page> {
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(10.0),
      padding: EdgeInsets.all(20.0),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: MyApp.Color_block,
      ),
      child: ListView(
        children: [item(), item(), item()],
      ),
    );
  }

  item() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 0),
      decoration: BoxDecoration(
        border:
            Border(bottom: BorderSide(color: MyApp.Color_text60, width: 1.0)),
      ),
      child: FlatButton(
        padding: const EdgeInsets.all(0),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.fromLTRB(0, 0, 10, 0),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(1000.0),
                child: Image.network(
                    'https://zenithmedicolegal.co.uk/wp-content/uploads/2017/11/team_2-350x450.jpg',
                    fit: BoxFit.cover,
                    width: 55,
                    height: 55),
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Имя собеседника',
                  textAlign: TextAlign.left,
                  style: TextStyle(color: MyApp.Color_text),
                ),
                Text(
                  'Краткий текст его сообщения...',
                  textAlign: TextAlign.left,
                  style: TextStyle(
                      color: MyApp.Color_text60,
                      fontSize: 10,
                      fontStyle: FontStyle.italic),
                ),
              ],
            )
          ],
        ),
        onPressed: () {
          Navigator.push(context,
              MaterialPageRoute(builder: (context) => ChatMess_Page()));
        },
      ),
    );
  }
}
