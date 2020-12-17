import 'package:u_life/models/user.dart';
import 'dart:convert';

List<Message> messageArrayFromJson(String str) =>
    List<Message>.from(json.decode(str).map((x) => Message.fromJson(x)));

Message messageFromJson(String str) => Message.fromJson(json.decode(str));

String messageToJson(Message data) => json.encode(data.toJson());

class Message {
  Message({
    this.uuid,
    this.from,
    this.data,
    this.checked,
    this.createdAt,
    this.updatedAt,
  });

  String uuid;
  User from;
  MessageContent data;
  bool checked;
  DateTime createdAt;
  DateTime updatedAt;

  factory Message.fromJson(Map<String, dynamic> json) => Message(
        uuid: json["uuid"],
        from: User.fromJson(json["from"]),
        data: MessageContent.fromJson(json["data"]),
        checked: json["checked"],
        createdAt: DateTime.parse(json["created_at"]),
        updatedAt: DateTime.parse(json["updated_at"]),
      );

  Map<String, dynamic> toJson() => {
        "uuid": uuid,
        "from": from.toJson(),
        "data": data.toJson(),
        "checked": checked,
        "created_at": createdAt.toIso8601String(),
        "updated_at": updatedAt.toIso8601String(),
      };
}

class MessageContent {
  MessageContent({
    this.type,
    this.data,
  });

  String type;
  String data;

  factory MessageContent.fromJson(Map<String, dynamic> json) => MessageContent(
        type: json["type"],
        data: json["data"],
      );

  Map<String, dynamic> toJson() => {
        "type": type,
        "data": data,
      };
}
