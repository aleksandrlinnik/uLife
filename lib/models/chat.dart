// To parse this JSON data, do
//
//     final chat = chatFromJson(jsonString);

import 'dart:convert';
import 'package:u_life/models/message.dart';
import 'package:u_life/models/user.dart';

Chat chatFromJson(String str) => Chat.fromJson(json.decode(str));

List<Chat> chatArrFromJson(String str) => List<Chat>.from(json.decode(str).map((x) => Chat.fromJsonForList(x)));

String chatToJson(List<Chat> data) => json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class Chat {
    Chat({
        this.uuid,
        this.name,
        this.owner,
        this.messages,
        this.users,
        this.createdAt,
        this.updatedAt,
    });

    String uuid;
    String name;
    User owner;
    List<Message> messages;
    List<User> users;
    DateTime createdAt;
    DateTime updatedAt;

    factory Chat.fromJson(Map<String, dynamic> json) => Chat(
        uuid: json["uuid"],
        name: json["name"],
        owner: User.fromJson(json["owner"]),
        messages: List<Message>.from(json["messages"].map((x) => Message.fromJson(x))),
        users: List<User>.from(json["users"].map((x) => User.fromJson(x))),
        createdAt: DateTime.parse(json["created_at"]),
        updatedAt: DateTime.parse(json["updated_at"]),
    );

    factory Chat.fromJsonForList(Map<String, dynamic> json) => Chat(
        uuid: json["uuid"],
        name: json["name"],
        owner: User.fromJsonWithOutUserInfo(json["owner"]),
        createdAt: DateTime.parse(json["created_at"]),
        updatedAt: DateTime.parse(json["updated_at"]),
    );

    Map<String, dynamic> toJson() => {
        "uuid": uuid,
        "name": name,
        "owner": owner.toJson(),
        "messages": List<dynamic>.from(messages.map((x) => x.toJson())),
        "users": List<dynamic>.from(users.map((x) => x.toJson())),
        "created_at": createdAt.toIso8601String(),
        "updated_at": updatedAt.toIso8601String(),
    };
}