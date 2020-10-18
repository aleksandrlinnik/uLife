import 'dart:convert';

List<Item> itemFromJSON(String str) =>
    List<Item>.from(json.decode(str).map((x) => Item.fromJson(x)));

String itemToJSON(List<Item> data) =>
    json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class Item {
  Item({
    this.id,
    this.user,
    this.title,
    this.verified,
    this.standard,
    this.equivalent,
    this.calories,
    this.fats,
    this.carbohydrates,
    this.proteins,
    this.creationDate,
    this.updatedDate,
  });

  String id;
  User user;
  String title;
  bool verified;
  int standard;
  String equivalent;
  double calories;
  double fats;
  double carbohydrates;
  double proteins;
  DateTime creationDate;
  DateTime updatedDate;

  factory Item.fromJson(Map<String, dynamic> json) => Item(
        id: json["id"],
        user: User.fromJson(json["user"]),
        title: json["title"],
        verified: json["verified"],
        standard: json["standard"],
        equivalent: json["equivalent"],
        calories: json["calories"].toDouble(),
        fats: json["fats"].toDouble(),
        carbohydrates: json["carbohydrates"].toDouble(),
        proteins: json["proteins"].toDouble(),
        creationDate: DateTime.parse(json["creation_date"]),
        updatedDate: DateTime.parse(json["updated_date"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "user": user.toJson(),
        "title": title,
        "verified": verified,
        "standard": standard,
        "equivalent": equivalent,
        "calories": calories,
        "fats": fats,
        "carbohydrates": carbohydrates,
        "proteins": proteins,
        "creation_date": creationDate.toIso8601String(),
        "updated_date": updatedDate.toIso8601String(),
      };
}

class User {
  User({
    this.id,
    this.fName,
    this.lName,
    this.creationDate,
    this.updatedDate,
  });

  String id;
  String fName;
  String lName;
  DateTime creationDate;
  DateTime updatedDate;

  factory User.fromJson(Map<String, dynamic> json) => User(
        id: json["id"],
        fName: json["f_name"],
        lName: json["l_name"],
        creationDate: DateTime.parse(json["creation_date"]),
        updatedDate: DateTime.parse(json["updated_date"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "f_name": fName,
        "l_name": lName,
        "creation_date": creationDate.toIso8601String(),
        "updated_date": updatedDate.toIso8601String(),
      };
}
