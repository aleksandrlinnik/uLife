import 'dart:convert';

List<Product> productsFromJson(String str) =>
    List<Product>.from(json.decode(str).map((x) => Product.fromJson(x)));

String productsToJson(List<Product> data) =>
    json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

Product productFromJson(String str) => Product.fromJson(json.decode(str));

class Product {
  Product({
    this.uuid,
    this.user,
    this.title,
    this.verified,
    this.content,
    this.servingSizes,
    this.isHelpful,
    this.standard,
    this.equivalent,
    this.creationDate,
    this.updatedDate,
  });

  String uuid;
  User user;
  String title;
  bool verified;
  Content content;
  dynamic servingSizes;
  bool isHelpful;
  int standard;
  String equivalent;
  DateTime creationDate;
  DateTime updatedDate;

  factory Product.fromJson(Map<String, dynamic> json) => Product(
        uuid: json["uuid"],
        user: User.fromJson(json["user"]),
        title: json["title"],
        verified: json["verified"],
        content: Content.fromJson(json["content"]),
        servingSizes: json["serving_sizes"],
        isHelpful: json["is_helpful"],
        standard: json["standard"],
        equivalent: json["equivalent"],
        creationDate: DateTime.parse(json["creation_date"]),
        updatedDate: DateTime.parse(json["updated_date"]),
      );

  Map<String, dynamic> toJson() => {
        "uuid": uuid,
        "user": user.toJson(),
        "title": title,
        "verified": verified,
        "content": content.toJson(),
        "serving_sizes": servingSizes,
        "is_helpful": isHelpful,
        "standard": standard,
        "equivalent": equivalent,
        "creation_date": creationDate.toIso8601String(),
        "updated_date": updatedDate.toIso8601String(),
      };
}

class Content {
  Content({
    this.cholesterol,
    this.mono,
    this.poly,
    this.calories,
    this.fats,
    this.carbohydrates,
    this.proteins,
    this.cellulose,
  });

  int cholesterol;
  double mono;
  int poly;
  int calories;
  double fats;
  double carbohydrates;
  double proteins;
  int cellulose;

  factory Content.fromJson(Map<String, dynamic> json) => Content(
        cholesterol: json["cholesterol"],
        mono: json["mono"],
        poly: json["poly"],
        calories: json["calories"],
        fats: json["fats"].toDouble(),
        carbohydrates: json["carbohydrates"].toDouble(),
        proteins: json["proteins"].toDouble(),
        cellulose: json["cellulose"],
      );

  Map<String, dynamic> toJson() => {
        "cholesterol": cholesterol,
        "mono": mono,
        "poly": poly,
        "calories": calories,
        "fats": fats,
        "carbohydrates": carbohydrates,
        "proteins": proteins,
        "cellulose": cellulose,
      };
}

class User {
  User({
    this.uuid,
    this.name,
    this.userInfo,
    this.creationDate,
    this.updatedDate,
  });

  String uuid;
  String name;
  UserInfo userInfo;
  DateTime creationDate;
  DateTime updatedDate;

  factory User.fromJson(Map<String, dynamic> json) => User(
        uuid: json["uuid"],
        name: json["name"],
        userInfo: UserInfo.fromJson(json["user_info"]),
        creationDate: DateTime.parse(json["creation_date"]),
        updatedDate: DateTime.parse(json["updated_date"]),
      );

  Map<String, dynamic> toJson() => {
        "uuid": uuid,
        "name": name,
        "user_info": userInfo.toJson(),
        "creation_date": creationDate.toIso8601String(),
        "updated_date": updatedDate.toIso8601String(),
      };
}

class UserInfo {
  UserInfo({
    this.uuid,
    this.firstName,
    this.lastName,
    this.birthday,
    this.baseWeight,
    this.country,
    this.vip,
    this.currentMoney,
    this.moneyPerDay,
    this.phone,
    this.sex,
    this.avatarUrl,
    this.creationDate,
    this.updatedDate,
  });

  String uuid;
  String firstName;
  String lastName;
  DateTime birthday;
  int baseWeight;
  String country;
  int vip;
  int currentMoney;
  int moneyPerDay;
  String phone;
  String sex;
  String avatarUrl;
  DateTime creationDate;
  DateTime updatedDate;

  factory UserInfo.fromJson(Map<String, dynamic> json) => UserInfo(
        uuid: json["uuid"],
        firstName: json["first_name"],
        lastName: json["last_name"],
        birthday: DateTime.parse(json["birthday"]),
        baseWeight: json["base_weight"],
        country: json["country"],
        vip: json["vip"],
        currentMoney: json["current_money"],
        moneyPerDay: json["money_per_day"],
        phone: json["phone"],
        sex: json["sex"],
        avatarUrl: json["avatar_url"],
        creationDate: DateTime.parse(json["creation_date"]),
        updatedDate: DateTime.parse(json["updated_date"]),
      );

  Map<String, dynamic> toJson() => {
        "uuid": uuid,
        "first_name": firstName,
        "last_name": lastName,
        "birthday": birthday.toIso8601String(),
        "base_weight": baseWeight,
        "country": country,
        "vip": vip,
        "current_money": currentMoney,
        "money_per_day": moneyPerDay,
        "phone": phone,
        "sex": sex,
        "avatar_url": avatarUrl,
        "creation_date": creationDate.toIso8601String(),
        "updated_date": updatedDate.toIso8601String(),
      };
}
