import 'dart:async';

import 'package:flutter/material.dart';
import 'package:dash_chat/dash_chat.dart';
import 'package:u_life/models/chat.dart';
import 'dart:ui' as ui;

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
  final GlobalKey<DashChatState> _chatViewKey = GlobalKey<DashChatState>();

  final ChatUser user = ChatUser(
      name: "Fayeed",
      firstName: "Fayeed",
      lastName: "Pawaskar",
      uid: "12345678",
      avatar: "https://www.wrappixel.com/ampleadmin/assets/images/users/4.jpg",
      containerColor: MyApp.Color_accent,
      color: MyApp.Color_text_button);

  final ChatUser otherUser = ChatUser(
      name: "Mrfatty",
      uid: "25649654",
      // avatar: "https://www.wrappixel.com/ampleadmin/assets/images/users/4.jpg",
      containerColor: MyApp.Color_block,
      color: MyApp.Color_text);

  List<ChatMessage> messages = List<ChatMessage>();
  var m = List<ChatMessage>();
  var i = 0;

  _MessagesState() {
    messages.add(new ChatMessage(
        id: "sdfgdf",
        text: "лоываоа фовыоа lasjfl лофываофывоа jaslkdjf",
        user: user));
    messages.add(new ChatMessage(
        id: "sdfg",
        text:
            "dsf s.d,jmf sdjfsld jfjsdlfjskdjflksjdf lkjldkfj дылво адло ываlk jsldk jflksjdflkjsl dkjf",
        user: user));
    messages
        .add(new ChatMessage(id: "sdfgs", text: "ыва ыва ы", user: otherUser));
    messages.add(new ChatMessage(
        id: "fgs", text: "выа ываыв fsdf sdf sdf", user: otherUser));
    messages
        .add(new ChatMessage(id: "sfg", text: "ыва ыва ывавы а", user: user));
    messages.add(new ChatMessage(
        id: "sdfgdf",
        text: "лоываоа фовыоа lasjfl лофываофывоа jaslkdjf",
        user: user));
    messages.add(new ChatMessage(
        id: "sdfg",
        text:
            "dsf s.d,jmf sdjfsld jfjsdlfjskdjflksjdf lkjldkfj дылво адло ываlk jsldk jflksjdflkjsl dkjf",
        user: user));
    messages
        .add(new ChatMessage(id: "sdfgs", text: "ыва ыва ы", user: otherUser));
    messages.add(new ChatMessage(
        id: "fgs",
        text: "выа ываыв fsdf sdf sdf",
        user: otherUser,
        createdAt: DateTime.parse("1969-07-20 20:18:04Z")));
    messages
        .add(new ChatMessage(id: "sfg", text: "ыва ыва ывавы а", user: user));
    messages.add(new ChatMessage(
        id: "sdfgdf",
        text: "лоываоа фовыоа lasjfl лофываофывоа jaslkdjf",
        user: user));
    messages.add(new ChatMessage(
        id: "sdfg",
        text:
            "dsf s.d,jmf sdjfsld jfjsdlfjskdjflksjdf lkjldkfj дылво адло ываlk jsldk jflksjdflkjsl dkjf",
        user: user));
    messages
        .add(new ChatMessage(id: "sdfgs", text: "ыва ыва ы", user: otherUser));
    messages.add(new ChatMessage(
        id: "fgs", text: "выа ываыв fsdf sdf sdf", user: otherUser));
    messages
        .add(new ChatMessage(id: "sfg", text: "ыва ыва ывавы а", user: user));
    messages.add(new ChatMessage(
        id: "sdfgdf",
        text: "лоываоа фовыоа lasjfl лофываофывоа jaslkdjf",
        user: user));
    messages.add(new ChatMessage(
        id: "sdfg",
        text:
            "dsf s.d,jmf sdjfsld jfjsdlfjskdjflksjdf lkjldkfj дылво адло ываlk jsldk jflksjdflkjsl dkjf",
        user: user));
    messages
        .add(new ChatMessage(id: "sdfgs", text: "ыва ыва ы", user: otherUser));
    messages.add(new ChatMessage(
        id: "fgs", text: "выа ываыв fsdf sdf sdf", user: otherUser));
    messages
        .add(new ChatMessage(id: "sfg", text: "ыва ыва ывавы а", user: user));
  }

  @override
  void initState() {
    super.initState();
  }

  void systemMessage() {
    Timer(Duration(milliseconds: 300), () {
      if (i < 6) {
        setState(() {
          messages = [...messages, m[i]];
        });
        i++;
      }
      Timer(Duration(milliseconds: 300), () {
        _chatViewKey.currentState.scrollController
          ..animateTo(
            _chatViewKey.currentState.scrollController.position.maxScrollExtent,
            curve: Curves.easeOut,
            duration: const Duration(milliseconds: 300),
          );
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return DashChat(
      key: null,
      inverted: false,
      onSend: null, //отправка по энтеру
      sendOnEnter: true,
      textInputAction: TextInputAction.send,
      user: user,
      inputDecoration:
          InputDecoration.collapsed(hintText: "Начните вводить Ваше сообщение"),
      inputCursorColor: MyApp.Color_text,
      dateFormat: DateFormat('dd MMM yyyy'),
      timeFormat: DateFormat('HH:mm'),
      messages: messages,
      showUserAvatar: true,
      showAvatarForEveryMessage: false,
      scrollToBottom: true,
      onPressAvatar: (ChatUser user) {
        print("OnPressAvatar: ${user.name}");
      },
      onLongPressAvatar: (ChatUser user) {
        print("OnLongPressAvatar: ${user.name}");
      },
      inputMaxLines: 3,
      messageContainerPadding: EdgeInsets.only(left: 5.0, right: 5.0),
      alwaysShowSend: true,
      inputTextStyle: TextStyle(
          fontSize: 16.0,
          color: MyApp.Color_text,
          backgroundColor: MyApp.Color_block),
      inputContainerStyle: BoxDecoration(
        borderRadius: BorderRadius.circular(0),
        border: Border.all(width: 0.0),
        color: MyApp.Color_block,
      ),
      onQuickReply: (Reply reply) {
        setState(() {
          messages.add(ChatMessage(
              text: reply.value, createdAt: DateTime.now(), user: user));
        });

        Timer(Duration(milliseconds: 300), () {
          _chatViewKey.currentState.scrollController
            ..animateTo(
              _chatViewKey
                  .currentState.scrollController.position.maxScrollExtent,
              curve: Curves.easeOut,
              duration: const Duration(milliseconds: 300),
            );

          if (i == 0) {
            systemMessage();
            Timer(Duration(milliseconds: 600), () {
              systemMessage();
            });
          } else {
            systemMessage();
          }
        });
      },
      onLoadEarlier: () {
        print("Загрузка...");
      },
      shouldShowLoadEarlier: false,
      showTraillingBeforeSend: true,
      trailing: <Widget>[
        IconButton(
            icon: Icon(
              Icons.photo,
              color: MyApp.Color_text,
            ),
            onPressed: () async {})
      ],
    );
  }
}
