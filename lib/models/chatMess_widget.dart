import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:dash_chat/dash_chat.dart';
import 'package:u_life/models/chat.dart';
import 'package:u_life/models/chat_Input.dart';
import 'package:u_life/models/user.dart';
import 'package:u_life/models/message.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'dart:ui' as ui;
import '../main.dart';
import '../token.dart';
import 'package:flutter/widgets.dart';
import 'package:audioplayers/audio_cache.dart';
import 'package:audioplayers/audioplayers.dart';
import 'player_widget.dart';
import 'ulife_dash_chat.dart';

class ChatMess_Page extends StatefulWidget {
  final String id;
  final String name;
  ChatMess_Page(this.id, this.name, {Key key}) : super(key: key);

  @override
  _ChatMess_PageState createState() => _ChatMess_PageState(id, name);
}

class _ChatMess_PageState extends State<ChatMess_Page> {
  String id;
  String name;
  _ChatMess_PageState(String id, String name) {
    this.id = id;
    this.name = name;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        iconTheme: IconThemeData(
          color: MyApp.Color_text,
        ),
        backgroundColor: MyApp.Color_background,
        title: Text(
          name,
          style: TextStyle(
            color: MyApp.Color_text,
          ),
        ),
        // leading: FlatButton(
        //     child: Icon(
        //       Icons.arrow_back,
        //       color: MyApp.Color_text,
        //     ),
        //     onPressed: () {
        //       print("sdsd");
        //       Navigator.push(
        //         context, MaterialPageRoute(builder: (context) => HomePage(2)));
        //     }),
        actions: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
          ),
        ],
        bottomOpacity: 0.0,
        elevation: 0.0,
      ),
      body: Messages(id),
      backgroundColor: MyApp.Color_background,
    );
  }
}

class Messages extends StatefulWidget {
  final String id;
  Messages(this.id, {Key key}) : super(key: key);

  @override
  _MessagesState createState() => _MessagesState(id);
}

class _MessagesState extends State<Messages> {
  Chat chat;
  Map<String, ChatUser> Users = new Map<String, ChatUser>();
  final GlobalKey<DashChatState> _chatViewKey = GlobalKey<DashChatState>();

  final ChatUser user = ChatUser(
      containerColor: MyApp.Color_accent, color: MyApp.Color_text_button);

  List<ChatMessage> messages = List<ChatMessage>();
  var m = List<ChatMessage>();
  var sentMessages = List<ChatMessage>();
  var i = 0;

  int from = 0;
  int to = 15;
  bool loadedOldMessages = false;
  bool loadedNewMessages = false;
  Timer timer;
  DateTime lastDate;

  void userExist(User user) {
    if (!Users.containsKey(user.uuid)) {
      Users[user.uuid] = ChatUser(
          name: user.name,
          avatar: user.userInfo.avatarUrl,
          firstName: user.userInfo.firstName,
          lastName: user.userInfo.lastName,
          containerColor: MyApp.Color_block,
          color: MyApp.Color_text);
    }
  }

  _MessagesState(String id) {
    var f1 = _getFirstData(id);
    f1.whenComplete(() {
      for (var item in chat.messages) {
        userExist(item.from);
        messages.add(new ChatMessage(
            id: item.uuid,
            text: item.text,
            user: Users[item.from.uuid],
            createdAt: item.creationDate.add(new Duration(hours: 3))));
      }
      from += chat.messages.length;
      this.loadedOldMessages = true;
      this.lastDate = this.messages.length == 0
          ? this.chat.creationDate
          : this
              .messages[messages.length - 1]
              .createdAt
              .add(Duration(hours: -3));
      Timer.periodic(Duration(seconds: 5), (timer) async {
        this.timer = timer;
        if (this.loadedOldMessages == this.loadedNewMessages) {
          this.loadedNewMessages = false;
          String token = await read_storage('token');
          var chat = await http.get(
              MyApp.URL +
                  '/messages/unchecked' +
                  Uri(queryParameters: <String, String>{
                    'sel': this.chat.uuid,
                    'last_date': lastDate.toIso8601String(),
                  }).toString(),
              headers: <String, String>{
                'Content-Type': 'application/json; charset=UTF-8',
                'user_token': token
              });

          if (chat.body == "null") {
            return;
          }

          var a = messageArrayFromJson(chat.body);
          if (a.length == 0) {
            this.loadedNewMessages = true;
            return;
          }

          a = new List.from(a.reversed);

          List<ChatMessage> m = new List<ChatMessage>();
          List<ChatMessage> rm = new List<ChatMessage>();
          for (var item in a) {
            userExist(item.from);
            if (item.from.uuid == this.user.uid &&
                this.sentMessages.length != 0) {
              for (var msg in this.sentMessages) {
                if (msg.text == item.text) {
                  this.messages.remove(msg);
                  rm.add(msg);
                }
              }
            }
            m.add(new ChatMessage(
                id: item.uuid,
                text: item.text,
                user: Users[item.from.uuid],
                createdAt: item.creationDate.add(new Duration(hours: 3))));
          }
          this.lastDate =
              m[m.length - 1].createdAt.add(new Duration(hours: -3));
          this.messages.removeWhere((element) => element.id == "");
          for (var item in m) {
            await Future.delayed(Duration(milliseconds: 6));
            setState(() {
              this.messages = [...this.messages, item];
            });
          }
          for (var item in rm) {
            this.sentMessages.remove(item);
          }
          this.from += m.length;
          this.loadedNewMessages = true;
        }
      });
      this.loadedNewMessages = true;
    });
  }

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    this.timer.cancel();
    super.dispose();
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
    return UlifeDashChat(
      messageImageBuilder: (String url, [message]) {
        return Container(
          child: PlayerWidget(url: url),
        );
      },
      key: _chatViewKey,
      inverted: false,
      onSend: (ChatMessage message) {
        var f1 = _sendMessage(message);
        setState(() {
          message.customProperties = new Map<String, dynamic>();
          message.customProperties["sent"] = true;
          this.sentMessages.add(message);
          messages = [...messages, message];
        });
        Timer(Duration(milliseconds: 100), () {
          _chatViewKey.currentState.scrollController
            ..animateTo(
              _chatViewKey
                  .currentState.scrollController.position.maxScrollExtent,
              curve: Curves.easeOut,
              duration: const Duration(milliseconds: 300),
            );
        });
        Future.wait([f1]).then((_) {});
      }, //отправка по энтеру
      messageDecorationBuilder: (ChatMessage msg, bool isUser) {
        if (msg.customProperties != null) {
          if (msg.customProperties.containsKey("sent")) {
            return BoxDecoration(
                color: Colors.grey, borderRadius: new BorderRadius.circular(9));
          }
        }
        return BoxDecoration(
            color: isUser ? MyApp.Color_accent : MyApp.Color_block,
            borderRadius: new BorderRadius.circular(9));
      },

      sendOnEnter: true,
      textInputAction: TextInputAction.send,
      user: user,
      inputDecoration: InputDecoration.collapsed(
          hintText: "Начните вводить Ваше сообщение",
          hintStyle: TextStyle(color: MyApp.Color_text60)),
      inputCursorColor: MyApp.Color_text,
      dateFormat: DateFormat('dd MMM yyyy'),
      timeFormat: DateFormat('HH:mm'),
      messages: messages,
      showUserAvatar: true,
      showAvatarForEveryMessage: false,
      scrollToBottom: false,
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
        print("object");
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
        if (loadedOldMessages) {
          _scrollLoadMessages();
        }
      },
      shouldShowLoadEarlier: false,
      showTraillingBeforeSend: true,
      trailing: <Widget>[
        GestureDetector(
          child: IconButton(
              icon: Icon(
                Icons.mic,
                color: MyApp.Color_text,
              ),
              onPressed: () async {
                print("snaiper");
              }),
          onLongPressStart: (LongPressStartDetails lpsd) async {
            print("Start");
          },
          onLongPressEnd: (LongPressEndDetails lped) async {
            print("Stop");
          },
        ),
        IconButton(
            icon: Icon(
              Icons.photo,
              color: MyApp.Color_text,
            ),
            onPressed: () async {
              print("snaiper");
            })
      ],
    );
  }

  Future<void> _sendMessage(ChatMessage message) async {
    String token = await read_storage('token');
    var mes = await http.post(MyApp.URL + '/message/send',
        body: jsonEncode(
            <String, String>{"chat": this.chat.uuid, "text": message.text}),
        headers: <String, String>{
          'Content-Type': 'application/json; charset=UTF-8',
          'user_token': token
        });
  }

  Future<void> _getFirstData(String dhatId) async {
    String token = await read_storage('token');

    var user = await http.get(MyApp.URL + '/user/info/own',
        headers: <String, String>{
          'Content-Type': 'application/json; charset=UTF-8',
          'user_token': token
        });

    var chat = await http.get(
        MyApp.URL +
            '/chat' +
            Uri(queryParameters: <String, String>{
              'sel': dhatId,
              'from': this.from.toString(),
              'to': this.to.toString(),
            }).toString(),
        headers: <String, String>{
          'Content-Type': 'application/json; charset=UTF-8',
          'user_token': token
        });

    if (chat.body == "null") {
      return;
    }

    var a = chatFromJson(chat.body);
    var b = userFromJson(user.body);

    a.messages = new List.from(a.messages.reversed);

    this.chat = a;
    this.user.uid = b.uuid;
    this.user.firstName = b.userInfo.firstName;
    this.user.lastName = b.userInfo.lastName;
    this.user.name = b.name;
    this.user.avatar = b.userInfo.avatarUrl;
    this.Users[this.user.uid] = this.user;
    messages.add(new ChatMessage(
        id: "",
        user: this.user,
        image: MyApp.URL +
            "/file/load/users/Novar/9f5ddb9f6baa1d237af1d3fae894f7.mp3",
        text: ""));
  }

  Future<void> _scrollLoadMessages() async {
    String token = await read_storage('token');

    var user = await http.get(MyApp.URL + '/user/info/own',
        headers: <String, String>{
          'Content-Type': 'application/json; charset=UTF-8',
          'user_token': token
        });

    var chat = await http.get(
        MyApp.URL +
            '/messages' +
            Uri(queryParameters: <String, String>{
              'sel': this.chat.uuid,
              'from': this.from.toString(),
              'to': this.to.toString(),
            }).toString(),
        headers: <String, String>{
          'Content-Type': 'application/json; charset=UTF-8',
          'user_token': token
        });

    if (chat.body == "null") {
      return;
    }

    var a = messageArrayFromJson(chat.body);
    if (a.length == 0) {
      this.loadedOldMessages = true;
      return;
    }

    a = new List.from(a.reversed);

    List<ChatMessage> m = new List<ChatMessage>();
    for (var item in a) {
      userExist(item.from);
      m.add(new ChatMessage(
          id: item.uuid,
          text: item.text,
          user: Users[item.from.uuid],
          createdAt: item.creationDate.add(new Duration(hours: 3))));
    }

    for (var item in m) {
      await Future.delayed(Duration(milliseconds: 60));
      setState(() {
        this.messages = [item, ...this.messages];
      });
    }

    this.from += m.length;
    this.loadedOldMessages = true;
  }
}
