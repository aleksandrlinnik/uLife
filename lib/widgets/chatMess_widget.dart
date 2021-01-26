import 'dart:async';
import 'dart:io';
import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:dash_chat/dash_chat.dart';
import 'package:flutter_absolute_path/flutter_absolute_path.dart';
import 'package:path_provider/path_provider.dart';
import 'package:u_life/models/chat.dart';
import 'package:u_life/models/user.dart';
import 'package:u_life/models/message.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:u_life/widgets/image_frame.dart';
import 'dart:ui' as ui;
import 'package:uuid/uuid.dart';
import '../main.dart';
import '../token.dart';
import 'package:flutter/widgets.dart';
import 'package:audioplayers/audio_cache.dart';
import 'package:audioplayers/audioplayers.dart';
import 'player_widget.dart';
import '../models/ulife_dash_chat.dart';
import 'package:record/record.dart';
import 'package:transparent_image/transparent_image.dart';
import 'package:multi_image_picker/multi_image_picker.dart';

class Include {
  ChatMessage message;
  List<String> sl;
  Include(this.message, this.sl);
}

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
  final GlobalKey<UlifeDashChatState> _chatViewKey =
      GlobalKey<UlifeDashChatState>();

  final ChatUser user = ChatUser(
      containerColor: MyApp.Color_accent, color: MyApp.Color_text_button);

  List<ChatMessage> messages = List<ChatMessage>();
  var m = List<ChatMessage>();
  var sentMessages = List<ChatMessage>();
  var sentMessagesURL = List<Include>();
  List<Asset> images = List<Asset>();
  var i = 0;

  int from = 0;
  int to = 15;
  bool loadedOldMessages = false;
  bool loadedNewMessages = false;
  Timer timer;
  DateTime lastDate;
  String voice;
  final int currentSeconds = 0;
  int timerMaxSeconds = 0;
  Timer timerVoice;
  String get timerText =>
      '${((timerMaxSeconds - currentSeconds) ~/ 60).toString().padLeft(2, '0')}: ${((timerMaxSeconds - currentSeconds) % 60).toString().padLeft(2, '0')}';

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

  void ScrollAfterLoadMessages() {
    if (this._chatViewKey.currentState.scrollController.offset + 50 >
        this
            ._chatViewKey
            .currentState
            .scrollController
            .position
            .maxScrollExtent) {
      Timer(Duration(milliseconds: 300), () {
        _chatViewKey.currentState.scrollController
          ..animateTo(
              _chatViewKey
                  .currentState.scrollController.position.maxScrollExtent,
              curve: Curves.easeOut,
              duration: const Duration(milliseconds: 300));
      });
    }
  }

  _MessagesState(String id) {
    var f1 = _getFirstData(id);
    List<ChatMessage> mess = new List<ChatMessage>();
    f1.whenComplete(() async {
      for (var item in chat.messages) {
        userExist(item.from);
        ChatMessage m;
        if (item.data.type != "text") {
          m = new ChatMessage(
              id: item.uuid,
              text: "",
              image: item.data.data,
              customProperties: new Map<String, dynamic>()
                ..["type"] = item.data.type,
              user: Users[item.from.uuid],
              createdAt: item.createdAt.add(new Duration(hours: 3)));
        } else {
          m = new ChatMessage(
              id: item.uuid,
              text: item.data.data,
              customProperties: new Map<String, dynamic>()
                ..["type"] = item.data.type,
              user: Users[item.from.uuid],
              createdAt: item.createdAt.add(new Duration(hours: 3)));
        }

        mess = [...mess, m];
      }
      this.messages = mess;
      setState(() {});
      //this._chatViewKey.currentState.scrollController.jumpTo(1500000000000);
      // setState(() { });

      // print(this
      //     ._chatViewKey
      //     .currentState
      //     .scrollController
      //     .positionR
      //     .maxScrollExtent);
      from += chat.messages.length;
      this.loadedOldMessages = true;
      this.lastDate = this.messages.length == 0
          ? this.chat.createdAt
          : this.messages.last.createdAt.add(new Duration(hours: -3));
      await Future.delayed(Duration(milliseconds: 300));
      this.oldPosition =
          _chatViewKey.currentState.scrollController.position.maxScrollExtent;
      _chatViewKey.currentState.scrollController.position
          .jumpTo(this.oldPosition);

      Timer.periodic(Duration(seconds: 5), (timer) async {
        this.timer = timer;
        if (this.loadedOldMessages == this.loadedNewMessages) {
          this.loadedNewMessages = false;
          String token = await read_storage('token');
          String data;
          try {
            var chat = await http.get(
                MyApp.URL +
                    '/messages/unchecked' +
                    Uri(queryParameters: <String, String>{
                      'sel': this.chat.uuid,
                      'last_date': lastDate.toUtc().toIso8601String(),
                    }).toString(),
                headers: <String, String>{
                  'Content-Type': 'application/json; charset=UTF-8',
                  'user_token': token
                });
            data = chat.body;
          } catch (e) {
            print(e);
            return;
          }

          var a = messageArrayFromJson(data);
          if (a.length == 0) {
            this.loadedNewMessages = true;
            return;
          }

          a = new List.from(a.reversed);

          List<ChatMessage> m = new List<ChatMessage>();
          List<ChatMessage> rm = new List<ChatMessage>();
          next:
          for (var item in a) {
            userExist(item.from);
            if (item.from.uuid == this.user.uid &&
                this.sentMessages.length != 0) {
              for (var msg in this.sentMessages) {
                if (msg.id == item.uuid) {
                  rm.add(msg);
                  setState(() {
                    if (item.data.type == "text") {
                      ScrollAfterLoadMessages();
                      this.messages[this.messages.indexOf(msg)]
                        ..id = item.uuid
                        ..customProperties.remove("sent")
                        ..text = item.data.data
                        ..user = Users[item.from.uuid]
                        ..createdAt =
                            item.createdAt.add(new Duration(hours: 3));
                    }
                    if (item.data.type == "image") {
                      ScrollAfterLoadMessages();
                      this.messages[this.messages.indexOf(msg)]
                        ..id = item.uuid
                        ..customProperties.remove("sent")
                        ..image = item.data.data
                        ..user = Users[item.from.uuid]
                        ..createdAt =
                            item.createdAt.add(new Duration(hours: 3));
                    }
                    if (item.data.type == "voice") {
                      Include forDerl;
                      for (var ii in this.sentMessagesURL) {
                        if (ii.message == msg) {
                          ScrollAfterLoadMessages();
                          forDerl = ii;
                          ii.sl.first =
                              MyApp.URL + "/file/load/" + item.data.data;
                          setState(() {
                            this.messages[this.messages.indexOf(msg)] = msg
                              ..id = item.uuid
                              ..text = ""
                              ..user = Users[item.from.uuid]
                              ..image = item.data.data
                              ..createdAt =
                                  item.createdAt.add(new Duration(hours: 3))
                              ..customProperties.remove("sent");
                          });
                        }
                      }
                      this.sentMessagesURL.remove(forDerl);

                      // ..text = ""
                      // ..user = Users[item.from.uuid]
                      // ..id = item.uuid
                      // ..customProperties = cp
                      // ..image = item.data.data
                      // ..createdAt =
                      //     item.creationDate.add(new Duration(hours: 3));
                    }
                  });
                  continue next;
                }
              }
            }
            ScrollAfterLoadMessages();
            m.add(new ChatMessage(
                id: item.uuid,
                text: item.data.data,
                customProperties: new Map<String, dynamic>()
                  ..["type"] = item.data.type,
                user: Users[item.from.uuid],
                createdAt: item.createdAt.add(new Duration(hours: 3))));
          }

          //this.messages.removeWhere((element) => element.id == "");
          for (var item in m) {
            await Future.delayed(Duration(milliseconds: 6));
            if (item.customProperties["type"] != "text") {
              item.image = item.text;
              item.text = '';
            }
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
        this.lastDate = messages.last.createdAt.add(new Duration(hours: -3));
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
    if (this.timer != null) {
      this.timer.cancel();
    }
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
      messageTimeBuilder: (String timeFormat, [message]) {
        return Container(
            height: MediaQuery.of(context).size.height * 0.02,
            width: MediaQuery.of(context).size.width * 0.1,
            child: Padding(
                padding: EdgeInsets.only(top: 5.0),
                child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        timeFormat,
                        style: TextStyle(
                          fontSize: 10.0,
                          color: message.user.color != null
                              ? message.user.color
                              : message.user ==
                                      this._chatViewKey.currentState.widget.user
                                  ? Colors.white70
                                  : Colors.black87,
                        ),
                      ),
                      message.customProperties == null
                          ? Icon(
                              Icons.done,
                              size: 10.0,
                              color: MyApp.Color_text,
                            )
                          : message.customProperties.containsKey("sent")
                              ? Icon(
                                  Icons.schedule,
                                  size: 10.0,
                                  color: MyApp.Color_text,
                                )
                              : Icon(
                                  Icons.done,
                                  size: 10.0,
                                  color: MyApp.Color_text,
                                ),
                    ])));
      },
      messagePadding: EdgeInsets.all(10),
      onLongPressMessage: (ChatMessage message) async {
        showDialog<void>(
          context: context,
          barrierDismissible: false, // user must tap button!
          builder: (BuildContext context) {
            return AlertDialog(
              backgroundColor: MyApp.Color_background,
              title: Text(
                'Сообщение',
                style: TextStyle(
                    color: MyApp.Color_text, fontWeight: FontWeight.bold),
              ),
              content: SingleChildScrollView(
                child: ListBody(
                  children: <Widget>[
                    Text('Выберите нужное действие.',
                        style: TextStyle(color: MyApp.Color_text)),
                  ],
                ),
              ),
              actions: <Widget>[
                FlatButton(
                  textColor: MyApp.Color_accent,
                  onPressed: () {
                    Navigator.of(context, rootNavigator: true).pop('dialog');
                  },
                  child: Text('Изменить'),
                ),
                FlatButton(
                  textColor: MyApp.Color_accent,
                  onPressed: () async {
                    String token = await read_storage('token');
                    var response = await new Dio().delete(
                        MyApp.URL + "/message/delete",
                        data: <String, dynamic>{"message_uuid": message.id},
                        options: Options(headers: <String, dynamic>{
                          'Content-Type': 'application/json; charset=UTF-8',
                          'user_token': token
                        }));

                    if (response.statusCode == 200) {
                      setState(() {
                        this.messages.remove(message);
                      });
                    }

                    Navigator.of(context, rootNavigator: true).pop('dialog');
                  },
                  child: Text('Удалить'),
                ),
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
      },
      messageImageBuilder: (String url, [message]) {
        if (message.customProperties["type"] == "image") {
          if (message.customProperties.containsKey("sent")) {
            return Padding(
              padding: EdgeInsets.all(0.0),
              child: FadeInImage.memoryNetwork(
                height: MediaQuery.of(context).size.height * 0.3,
                width: MediaQuery.of(context).size.width * 0.7,
                fit: BoxFit.contain,
                placeholder: kTransparentImage,
                image: message.image,
              ),
            );
          }

          return GestureDetector(
              child: Padding(
                padding: EdgeInsets.all(0.0),
                child: FadeInImage.memoryNetwork(
                  height: MediaQuery.of(context).size.height * 0.3,
                  width: MediaQuery.of(context).size.width * 0.7,
                  fit: BoxFit.contain,
                  placeholder: kTransparentImage,
                  image: message.image.split("/").first != "http" ||
                          message.image.split("/").first != "https"
                      ? MyApp.URL + "/file/load/" + message.image
                      : message.image,
                ),
              ),
              onTap: () async {
                Navigator.push(
                    context,
                    MyCustomRoute(
                        builder: (context) => ImageFrame(
                            message.image.split("/").first != "http" ||
                                    message.image.split("/").first != "https"
                                ? MyApp.URL + "/file/load/" + message.image
                                : message.image)));
              });
        }

        if (message.customProperties["type"] == "voice") {
          if (message.customProperties.containsKey("sent")) {
            var sl = new List<String>();
            sl.add("value");
            this.sentMessagesURL.add(Include(message, sl));
            return Container(
              child: new PlayerWidget(url: sl),
            );
          }

          List<String> a = new List<String>();
          a.add(MyApp.URL + "/file/load/" + url);
          return Container(
            child: PlayerWidget(url: a),
          );
        }

        return Container(width: 0, height: 0);
      },
      key: _chatViewKey,
      inverted: false,
      onSend: (ChatMessage message) {
        var f1 = _sendMessage(message);
        setState(() {
          message.customProperties = new Map<String, dynamic>();
          message.customProperties["sent"] = true;
          message.customProperties["type"] = "text";
          this.sentMessages.add(message);
          messages = [...messages, message];
        });

        Timer(Duration(milliseconds: 100), () {
          _chatViewKey.currentState.scrollController
            ..animateTo(
              _chatViewKey
                  .currentState.scrollController.position.maxScrollExtent,
              curve: Curves.fastLinearToSlowEaseIn,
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

      sendOnEnter: false,
      textInputAction: TextInputAction.newline,
      user: user,
      inputDecoration: InputDecoration.collapsed(
          hintText: "Начните вводить Ваше сообщение",
          hintStyle: TextStyle(color: MyApp.Color_text60)),
      inputCursorColor: MyApp.Color_text,
      dateFormat: DateFormat('dd MMM yyyy', 'ru'),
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
            var tt = this._chatViewKey.currentState.textController;

            if (this.timerVoice != null) {
              return;
            }

            Directory appDocDirectory =
                await getApplicationDocumentsDirectory();

            var ex = await Directory(appDocDirectory.path + "/tmp").exists();

            if (!ex) {
              await Directory(appDocDirectory.path + '/tmp')
                  .create()
                  .then((Directory directory) {
                print(directory.path);
              });
            }

            bool result = await Record.hasPermission();
            Timer.periodic(Duration(seconds: 1), (timerVoice) async {
              this.timerVoice = timerVoice;
              this.timerMaxSeconds++;
              setState(() {
                tt.text = this.timerText;
              });
            });
            if (result) {
              var uuid = Uuid().v1();
              // Start recording
              this.voice = appDocDirectory.path + '/tmp/' + uuid + '.m4a';
              await Record.start(
                path: this.voice, // required
                encoder: AudioEncoder.AAC_HE, // by default
                bitRate: 128000, // by default
                samplingRate: 44100, // by default
              );
            }
          },
          onLongPressEnd: (LongPressEndDetails lped) async {
            // Stop recording
            if (this.timerVoice == null) {
              return;
            }
            this.timerVoice.cancel();
            this.timerMaxSeconds = 0;
            this.timerVoice = null;
            await Record.stop();
            var tt = this._chatViewKey.currentState.textController;
            setState(() {
              tt.text = "";
            });

            bool isRecording = await Record.isRecording();

            var a = this.voice;
            print(lped.globalPosition.dx);

            ChatMessage message = new ChatMessage(
                id: "",
                user: this.user,
                text: "",
                image: "",
                customProperties: new Map<String, dynamic>());
            message.customProperties["type"] = "voice";
            message.customProperties["sent"] = true;
            this.sentMessages.add(message);
            setState(() {
              messages = [...messages, message];
            });

            Timer(Duration(milliseconds: 300), () {
              this._chatViewKey.currentState.scrollController
                ..animateTo(
                  _chatViewKey
                      .currentState.scrollController.position.maxScrollExtent,
                  curve: Curves.easeOut,
                  duration: const Duration(milliseconds: 300),
                );
            });

            String token = await read_storage('token');

            var formData = FormData.fromMap({
              'file':
                  await MultipartFile.fromFile(a, filename: a.split("/").last)
            });

            var dio = Dio();
            dio.options.headers["user_token"] = token;

            var response = new Response(); //Response from Dio
            response =
                await dio.put(MyApp.URL + "/file/upload", data: formData);

            String path = response.data["ref"];

            File tempLocalFile = File(a);
            if (tempLocalFile.existsSync()) {
              // delete file
              await tempLocalFile.delete(recursive: true);
            }

            // Directory appDocDirectory =
            //     await getApplicationDocumentsDirectory();
            // final dir = Directory(appDocDirectory.path + "/tmp");
            // dir.deleteSync(recursive: true);

            message.image = path;

            var f1 = _sendMessage(message);
          },
        ),
        IconButton(
            icon: Icon(
              Icons.photo,
              color: MyApp.Color_text,
            ),
            onPressed: () async {
              List<Asset> resultList = List<Asset>();

              try {
                resultList = await MultiImagePicker.pickImages(
                  maxImages: 300,
                  enableCamera: true,
                  selectedAssets: images,
                  cupertinoOptions: CupertinoOptions(takePhotoIcon: "chat"),
                  materialOptions: MaterialOptions(
                    actionBarColor: "#000000",
                    actionBarTitle: "ULife",
                    allViewTitle: "All Photos",
                    useDetailsView: false,
                    selectCircleStrokeColor: "#000000",
                  ),
                );
              } on Exception catch (e) {
                print(e.toString());
              }

              if (resultList.length == 0) {
                return;
              }
              String token = await read_storage('token');
              for (var item in resultList) {
                var path =
                    await FlutterAbsolutePath.getAbsolutePath(item.identifier);

                ChatMessage message = new ChatMessage(
                    id: "",
                    user: this.user,
                    text: "",
                    image: path,
                    customProperties: new Map<String, dynamic>());
                message.customProperties["type"] = "image";
                message.customProperties["sent"] = true;
                this.sentMessages.add(message);
                setState(() {
                  this.messages = [...this.messages, message];
                });

                Timer(Duration(milliseconds: 300), () {
                  this._chatViewKey.currentState.scrollController
                    ..animateTo(
                      _chatViewKey.currentState.scrollController.position
                          .maxScrollExtent,
                      curve: Curves.easeOut,
                      duration: const Duration(milliseconds: 300),
                    );
                });

                var formData = FormData.fromMap({
                  'file': await MultipartFile.fromFile(path.toString(),
                      filename: item.name)
                });

                var dio = Dio();
                dio.options.headers["user_token"] = token;

                var response = new Response(); //Response from Dio
                response =
                    await dio.put(MyApp.URL + "/file/upload", data: formData);

                String p = response.data["ref"];

                message.image = p;

                var f1 = await _sendMessage(message);
              }
            })
      ],
    );
  }

  Future<void> _sendMessage(ChatMessage message) async {
    String token = await read_storage('token');
    String type = message.customProperties["type"];
    if (message.customProperties != null) {
      if (!message.customProperties.containsKey("type")) {
        return;
      }
    } else {
      return;
    }

    var mes = await new Dio().post(
      MyApp.URL + '/message/send',
      data: jsonEncode(<String, dynamic>{
        "chat": this.chat.uuid,
        "type": type,
        "data": type == "text" ? message.text : message.image
      }),
      options: Options(headers: <String, String>{
        'Content-Type': 'application/json; charset=UTF-8',
        'user_token': token
      }),
    );

    message.id = mes.data["message_uuid"];
    //TODO можно добавить сообщение при удачной отправке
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
    // messages.add(new ChatMessage(
    //     id: "",
    //     user: this.user,
    //     image: MyApp.URL +
    //         "/file/load/users/Novar/f86e9f5d7473102a2875c27c507539.m4a",
    //     text: ""));
  }

  double oldPosition;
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
          customProperties: new Map<String, dynamic>()
            ..["type"] = item.data.type,
          text: item.data.data,
          user: Users[item.from.uuid],
          createdAt: item.createdAt.add(new Duration(hours: 3))));
    }

    for (var item in m) {
      //await Future.delayed(Duration(milliseconds: 60));
      if (item.customProperties["type"] != "text") {
        item.image = item.text;
        item.text = '';
      }
    }

    print(this.oldPosition);

    this.messages = [...m, ...this.messages];

    await Future.delayed(Duration(microseconds: 100));

    _chatViewKey.currentState.scrollController.position.jumpTo(
        _chatViewKey.currentState.scrollController.position.maxScrollExtent -
            this.oldPosition);
    this.oldPosition =
        _chatViewKey.currentState.scrollController.position.maxScrollExtent;

    setState(() {});
    this.from += m.length;
    this.loadedOldMessages = true;
  }
}
