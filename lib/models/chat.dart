// To parse this JSON data, do
//
//     final chat = chatFromJson(jsonString);

import 'dart:convert';

List<Chat> chatFromJson(String str) => List<Chat>.from(json.decode(str).map((x) => Chat.fromJson(x)));

String chatToJson(List<Chat> data) => json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class Chat {
    Chat({
        this.uuid,
        this.name,
        this.owner,
        this.creationDate,
        this.updatedDate,
    });

    String uuid;
    String name;
    Owner owner;
    DateTime creationDate;
    DateTime updatedDate;

    factory Chat.fromJson(Map<String, dynamic> json) => Chat(
        uuid: json["uuid"],
        name: json["name"],
        owner: Owner.fromJson(json["owner"]),
        creationDate: DateTime.parse(json["creation_date"]),
        updatedDate: DateTime.parse(json["updated_date"]),
    );

    Map<String, dynamic> toJson() => {
        "uuid": uuid,
        "name": name,
        "owner": owner.toJson(),
        "creation_date": creationDate.toIso8601String(),
        "updated_date": updatedDate.toIso8601String(),
    };
}

class Owner {
    Owner({
        this.uuid,
        this.name,
    });

    String uuid;
    String name;

    factory Owner.fromJson(Map<String, dynamic> json) => Owner(
        uuid: json["uuid"],
        name: json["name"],
    );

    Map<String, dynamic> toJson() => {
        "uuid": uuid,
        "name": name,
    };
}