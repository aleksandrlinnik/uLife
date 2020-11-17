import 'dart:async';

import 'package:flutter/material.dart';
import 'package:dash_chat/dash_chat.dart';
import 'package:u_life/models/chat.dart';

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
  );

  final ChatUser otherUser = ChatUser(
    name: "Mrfatty",
    uid: "25649654",
  );

  List<ChatMessage> messages = List<ChatMessage>();
  var m = List<ChatMessage>();

  var i = 0;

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
      onSend: null,
      sendOnEnter: true,
      textInputAction: TextInputAction.send,
      user: null,
      inputDecoration:
          InputDecoration.collapsed(hintText: "Add message here..."),
      dateFormat: DateFormat('yyyy-MMM-dd'),
      timeFormat: DateFormat('HH:mm'),
      messages: messages,
      showUserAvatar: false,
      showAvatarForEveryMessage: false,
      scrollToBottom: true,
      onPressAvatar: (ChatUser user) {
        print("OnPressAvatar: ${user.name}");
      },
      onLongPressAvatar: (ChatUser user) {
        print("OnLongPressAvatar: ${user.name}");
      },
      inputMaxLines: 5,
      messageContainerPadding: EdgeInsets.only(left: 5.0, right: 5.0),
      alwaysShowSend: true,
      inputTextStyle: TextStyle(fontSize: 16.0),
      inputContainerStyle: BoxDecoration(
        border: Border.all(width: 0.0),
        color: MyApp.Color_text,
      ),
      onQuickReply: (Reply reply) {
        setState(() {
          messages.add(ChatMessage(
              text: reply.value, createdAt: DateTime.now(), user: null));

          messages = [...messages];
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
        print("laoding...");
      },
      shouldShowLoadEarlier: false,
      showTraillingBeforeSend: true,
      trailing: <Widget>[
        IconButton(
            icon: Icon(Icons.photo),
            onPressed: () {
//                    File result = await ImagePicker.pickImage(
//                      source: ImageSource.gallery,
//                      imageQuality: 80,
//                      maxHeight: 400,
//                      maxWidth: 400,
//                    );
//
//                    if (result != null) {
//                      final StorageReference storageRef =
//                      FirebaseStorage.instance.ref().child("chat_images");
//
//                      StorageUploadTask uploadTask = storageRef.putFile(
//                        result,
//                        StorageMetadata(
//                          contentType: 'image/jpg',
//                        ),
//                      );
//                      StorageTaskSnapshot download =
//                      await uploadTask.onComplete;
//
//                      String url = await download.ref.getDownloadURL();
//
//                      ChatMessage message =
//                      ChatMessage(text: "", user: user, image: url);
//
//                      var documentReference = Firestore.instance
//                          .collection('messages')
//                          .document(DateTime.now()
//                          .millisecondsSinceEpoch
//                          .toString());
//
//                      Firestore.instance.runTransaction((transaction) async {
//                        await transaction.set(
//                          documentReference,
//                          message.toJson(),
//                        );
            })
      ],
    );
  }
}
