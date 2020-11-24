import 'package:u_life/models/user.dart';
import 'dart:convert';

List<Message> messageArrayFromJson(String str) => List<Message>.from(json.decode(str).map((x) => Message.fromJson(x)));

Message messageFromJson(String str) => Message.fromJson(json.decode(str));

String messageToJson(Message data) => json.encode(data.toJson());

class Message {
    Message({
        this.uuid,
        this.from,
        this.text,
        this.creationDate,
        this.updatedDate,
    });

    String uuid;
    User from;
    String text;
    DateTime creationDate;
    DateTime updatedDate;

    factory Message.fromJson(Map<String, dynamic> json) => Message(
        uuid: json["uuid"],
        from: User.fromJson(json["from"]),
        text: json["text"],
        creationDate: DateTime.parse(json["creation_date"]),
        updatedDate: DateTime.parse(json["updated_date"]),
    );

    Map<String, dynamic> toJson() => {
        "uuid": uuid,
        "from": from.toJson(),
        "text": text,
        "creation_date": creationDate.toIso8601String(),
        "updated_date": updatedDate.toIso8601String(),
    };
}