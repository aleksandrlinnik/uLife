import 'dart:convert';

import 'package:u_life/models/search_products.dart';

List<FoodDiary> foodsDiaryFromJson(String str) =>
    List<FoodDiary>.from(json.decode(str).map((x) => FoodDiary.fromJson(x)));

String foodsDiaryToJson(List<FoodDiary> data) =>
    json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

FoodDiary foodDiaryFromJson(String str) => FoodDiary.fromJson(json.decode(str));

String foodDiaryToJson(FoodDiary data) => json.encode(data.toJson());

class FoodDiary {
  FoodDiary({
    this.uuid,
    this.foodType,
    this.value,
    this.date,
    this.createdAt,
    this.updatedAt,
  });

  String uuid;
  FoodType foodType;
  Product value;
  DateTime date;
  DateTime createdAt;
  DateTime updatedAt;

  factory FoodDiary.fromJson(Map<String, dynamic> json) => FoodDiary(
      uuid: json["uuid"],
      foodType: FoodType.fromJson(json["food_type"]),
      value: Product.fromJson(json["value"]),
      date: DateTime.parse(json["date"]),
      createdAt: DateTime.parse(json["created_at"]),
      updatedAt: DateTime.parse(json["updated_at"]));

  Map<String, dynamic> toJson() => {
        "uuid": uuid,
        "food_type": foodType.toJson(),
        "value": value.toJson(),
        "date": date.toUtc().toIso8601String(),
      };
}

class FoodType {
  FoodType({
    this.uuid,
    this.name,
  });

  String uuid;
  String name;

  factory FoodType.fromJson(Map<String, dynamic> json) => FoodType(
        uuid: json["uuid"],
        name: json["name"],
      );

  Map<String, dynamic> toJson() => {
        "uuid": uuid,
        "name": name,
      };
}
