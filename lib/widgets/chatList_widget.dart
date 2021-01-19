import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:u_life/widgets/chatMess_widget.dart';
import 'package:http/http.dart' as http;
import 'package:u_life/pages/home.dart';
import '../main.dart';
import '../token.dart';
import '../models/chat.dart';

class ChatList_Page extends StatefulWidget {
  @override
  _ChatList_PageState createState() => _ChatList_PageState();
}

class _ChatList_PageState extends State<ChatList_Page> {
  final TextEditingController _nameChat = new TextEditingController();

  String nameChat = '';

  void _nameListen() {
    if (_nameChat.text.isEmpty) {
      nameChat = "";
    } else {
      nameChat = _nameChat.text;
    }
  }

  List<Chat> Chats = new List<Chat>();

  _ChatList_PageState() {
    this.get_chats(0, 200);
  }

  @override
  Widget build(BuildContext context) {
    return chatsIsNull(Chats.length);
  }

  Widget chatsIsNull(int chatLength) {
    if (chatLength == 0) {
      return Container(
        padding: const EdgeInsets.all(20.0),
        child: ListView(
          children: [
            Container(
              margin: const EdgeInsets.symmetric(vertical: 30.0),
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Icon(
                Icons.send,
                color: MyApp.Color_accent,
                size: 120,
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Text(
                'У Вас отсутствуют диалоги. Добавьте новый диалог или присоединитесь к существующему.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: MyApp.Color_text,
                  fontSize: 21,
                ),
              ),
            ),
            /*Container(
              margin: const EdgeInsets.symmetric(vertical: 10.0),
              child: RaisedButton(
                  color: MyApp.Color_accent,
                  textColor: MyApp.Color_text_button,
                  padding: const EdgeInsets.symmetric(horizontal: 15.0),
                  child: new Text(
                    'Создать диалог',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(18.0)),
                  onPressed: () {
                    nameChat = '';
                    _showDialogNewMess();
                  }),
            ),*/
          ],
        ),
      );
    }

    return ListView(
      children: [
        Container(
          margin: EdgeInsets.all(10.0),
          padding: EdgeInsets.all(20.0),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            color: MyApp.Color_block,
          ),
          child: Column(
            children: [
              ListView.builder(
                  shrinkWrap: true,
                  itemCount: chatLength,
                  physics: NeverScrollableScrollPhysics(),
                  itemBuilder: (BuildContext context, int index) {
                    return Container(
                      padding: const EdgeInsets.symmetric(
                          vertical: 10, horizontal: 0),
                      decoration: BoxDecoration(
                        border: Border(
                            bottom: BorderSide(
                                color: MyApp.Color_text60, width: 1.0)),
                      ),
                      child: FlatButton(
                        padding: const EdgeInsets.all(0),
                        child: Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.fromLTRB(0, 0, 10, 0),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(1000.0),
                                // child: Image.network(
                                //     'https://zenithmedicolegal.co.uk/wp-content/uploads/2017/11/team_2-350x450.jpg',
                                //     fit: BoxFit.cover,
                                //     width: 55,
                                //     height: 55),
                              ),
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  '${Chats[index].name}',
                                  textAlign: TextAlign.left,
                                  style: TextStyle(color: MyApp.Color_text),
                                ),
                                /*Text(
                                  'Краткий текст его сообщения...',
                                  textAlign: TextAlign.left,
                                  style: TextStyle(
                                      color: MyApp.Color_text60,
                                      fontSize: 10,
                                      fontStyle: FontStyle.italic),
                                ),*/
                              ],
                            )
                          ],
                        ),
                        onPressed: () {
                          Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => ChatMess_Page(
                                      Chats[index].uuid, Chats[index].name)));
                        },
                      ),
                    );
                  }),
            ],
          ),
        ),
        /*Container(
          margin: EdgeInsets.all(10.0),
          padding: EdgeInsets.all(20.0),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            color: MyApp.Color_block,
          ),
          child: Column(
            children: [
              Text(
                'Ничего не нашли?\nСоздайте свой диалог прямо сейчас.',
                textAlign: TextAlign.center,
                style: TextStyle(color: MyApp.Color_text),
              ),
              Container(
                margin: const EdgeInsets.fromLTRB(0, 10, 0, 0),
                child: RaisedButton(
                    color: MyApp.Color_accent,
                    textColor: MyApp.Color_text_button,
                    padding: const EdgeInsets.symmetric(horizontal: 15.0),
                    child: new Text(
                      'Создать диалог',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(18.0)),
                    onPressed: () {
                      nameChat = '';
                      _showDialogNewMess();
                    }),
              ),
            ],
          ),
        )*/
      ],
    );
  }

  void get_chats(int from, to) async {
    String token = await read_storage('token');
    print(token);
    try {
      var g = await http.get(MyApp.URL + '/chats?from=$from&to=$to',
          headers: <String, String>{
            'Content-Type': 'application/json; charset=UTF-8',
            'user_token': token
          });
      var f = chatArrFromJson(g.body);
      setState(() {
        Chats += f;
      });
    } catch (e) {
      print('Error: ' + e.toString());
    }
  }

  Future<void> _showDialogNewMess() async {
    return showDialog<void>(
      context: context,
      barrierDismissible: false, // user must tap button!
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: MyApp.Color_background,
          title: Text(
            'Создание диалога',
            style:
                TextStyle(color: MyApp.Color_text, fontWeight: FontWeight.bold),
          ),
          content: SingleChildScrollView(
            child: ListBody(
              children: <Widget>[
                Text(
                    'Для создания любого диалога, ему необходимо дать название.',
                    style: TextStyle(color: MyApp.Color_text)),
                TextField(
                  controller: _nameChat,
                  decoration: InputDecoration(
                      labelText: 'Название диалога',
                      labelStyle: TextStyle(color: MyApp.Color_text),
                      fillColor: MyApp.Color_text),
                  style: TextStyle(color: MyApp.Color_text),
                ),
              ],
            ),
          ),
          actions: <Widget>[
            FlatButton(
              textColor: MyApp.Color_accent,
              onPressed: () {
                Navigator.of(context, rootNavigator: true).pop('dialog');
              },
              child: Text('Отменить'),
            ),
            FlatButton(
              textColor: MyApp.Color_accent,
              onPressed: () async {
                _nameListen();
                if (nameChat == '') {
                  _showErrorDialog('Возникла ошибка',
                      'Вы ввели некорректные данные. Проверьте правильность и повторите еще раз.');
                  return;
                }

                String token = await read_storage('token');

                var create_chat = await http.post(MyApp.URL + '/chat/create',
                    headers: <String, String>{
                      'Content-Type': 'application/json; charset=UTF-8',
                      'user_token': token
                    },
                    body: jsonEncode(<String, String>{'name': nameChat}));

                Map<String, dynamic> respons;
                String register;
                respons = jsonDecode(create_chat.body);

                print('1^ $register');

                if (create_chat.statusCode == 200) {
                  register = respons["message"];
                }
                if (create_chat.statusCode > 299 &&
                    create_chat.statusCode < 600) {
                  register = respons["error"];
                }

                print('2^ $register');

                if (register == "chat has been created") {
                  print('Chat created');
                  setState(() {
                    chatsIsNull(Chats.length);
                  });
                  Navigator.of(context, rootNavigator: true).pop('dialog');
                  _showErrorDialog('Отлично', 'Ваш чат успешно создан.');
                  Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(builder: (context) => HomePage(2)),
                      ModalRoute.withName("/Home"));
                } else {
                  print('Error');
                  _showErrorDialog('Возникла ошибка',
                      'Возникла ошибка. Проверьте правильность и повторите еще раз.');
                }
              },
              child: Text(
                'Создать',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
          ],
        );
      },
    );
  }

  Future<void> _showErrorDialog(String title, String text) async {
    return showDialog<void>(
      context: context,
      barrierDismissible: false, // user must tap button!
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: MyApp.Color_background,
          title: Text(
            title,
            style:
                TextStyle(color: MyApp.Color_text, fontWeight: FontWeight.bold),
          ),
          content: SingleChildScrollView(
            child: ListBody(
              children: <Widget>[
                Text(text, style: TextStyle(color: MyApp.Color_text)),
              ],
            ),
          ),
          actions: <Widget>[
            FlatButton(
              textColor: MyApp.Color_accent,
              onPressed: () {
                Navigator.of(context, rootNavigator: true).pop('dialog');
              },
              child: Text('Закрыть'),
            ),
          ],
        );
      },
    );
  }
}
