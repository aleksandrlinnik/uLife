import 'dart:convert';

User userFromJson(String str) => User.fromJson(json.decode(str));
User userFromJsonWithOutUserInfo(String str) => User.fromJsonWithOutUserInfo(json.decode(str));

String userToJson(User data) => json.encode(data.toJson());

class User {
    User({
        this.uuid,
        this.name,
        this.eMail,
        this.userInfo,
        this.creationDate,
        this.updatedDate,
        this.accessGroups,
    });

    String uuid;
    String name;
    String eMail;
    UserInfo userInfo;
    DateTime creationDate;
    DateTime updatedDate;
    List<AccessGroup> accessGroups;

    factory User.fromJson(Map<String, dynamic> json) => User(
        uuid: json["uuid"],
        name: json["name"],
        eMail: json["e_mail"],
        userInfo: UserInfo.fromJson(json["user_info"]),
        creationDate: DateTime.parse(json["creation_date"]),
        updatedDate: DateTime.parse(json["updated_date"]),
        accessGroups: List<AccessGroup>.from(json["access_groups"].map((x) => AccessGroup.fromJson(x))),
    );

    factory User.fromJsonWithOutUserInfo(Map<String, dynamic> json) => User(
        uuid: json["uuid"],
        name: json["name"]
    );

    Map<String, dynamic> toJson() => {
        "uuid": uuid,
        "name": name,
        "e_mail": eMail,
        "user_info": userInfo.toJson(),
        "creation_date": creationDate.toIso8601String(),
        "updated_date": updatedDate.toIso8601String(),
        "access_groups": List<dynamic>.from(accessGroups.map((x) => x.toJson())),
    };
}

class AccessGroup {
    AccessGroup({
        this.uuid,
        this.name,
    });

    String uuid;
    String name;

    factory AccessGroup.fromJson(Map<String, dynamic> json) => AccessGroup(
        uuid: json["uuid"],
        name: json["name"],
    );

    Map<String, dynamic> toJson() => {
        "uuid": uuid,
        "name": name,
    };
}

class UserInfo {
    UserInfo({
        this.uuid,
        this.firstName,
        this.lastName,
        this.avatarUrl,
    });

    String uuid;
    String firstName;
    String lastName;
    String avatarUrl;

    factory UserInfo.fromJson(Map<String, dynamic> json) => UserInfo(
        uuid: json["uuid"],
        firstName: json["first_name"],
        lastName: json["last_name"],
        avatarUrl: json["avatar_url"],
    );

    Map<String, dynamic> toJson() => {
        "uuid": uuid,
        "first_name": firstName,
        "last_name": lastName,
        "avatar_url": avatarUrl,
    };
}