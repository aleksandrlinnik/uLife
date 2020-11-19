import 'package:u_life/models/user.dart';

class Message {
    Message({
        this.uuid,
        this.from,
        this.text,
        this.checked,
        this.creationDate,
        this.updatedDate,
    });

    String uuid;
    User from;
    String text;
    bool checked;
    DateTime creationDate;
    DateTime updatedDate;

    factory Message.fromJson(Map<String, dynamic> json) => Message(
        uuid: json["uuid"],
        from: User.fromJson(json["from"]),
        text: json["text"],
        checked: json["checked"],
        creationDate: DateTime.parse(json["creation_date"]),
        updatedDate: DateTime.parse(json["updated_date"]),
    );

    Map<String, dynamic> toJson() => {
        "uuid": uuid,
        "from": from.toJson(),
        "text": text,
        "checked": checked,
        "creation_date": creationDate.toIso8601String(),
        "updated_date": updatedDate.toIso8601String(),
    };
}