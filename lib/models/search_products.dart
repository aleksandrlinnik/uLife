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
        this.other,
        this.minerals,
        this.vitamins,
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
    Other other;
    Minerals minerals;
    Vitamins vitamins;
    dynamic servingSizes;
    bool isHelpful;
    double standard;
    String equivalent;
    DateTime creationDate;
    DateTime updatedDate;

    factory Product.fromJson(Map<String, dynamic> json) => Product(
        uuid: json["uuid"],
        user: User.fromJson(json["user"]),
        title: json["title"],
        verified: json["verified"],
        content: Content.fromJson(json["content"]),
        other: Other.fromJson(json["other"]),
        minerals: Minerals.fromJson(json["minerals"]),
        vitamins: Vitamins.fromJson(json["vitamins"]),
        servingSizes: json["serving_sizes"],
        isHelpful: json["is_helpful"],
        standard: json["standard"].toDouble(),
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
        "other": other.toJson(),
        "minerals": minerals.toJson(),
        "vitamins": vitamins.toJson(),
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
        this.kcal,
        this.proteins,
        this.fats,
        this.mono,
        this.poly,
        this.saturated,
        this.carbohydrates,
        this.saccharide,
        this.alimentaryFiber,
    });

    int kcal;
    double proteins;
    double fats;
    double mono;
    double poly;
    double saturated;
    double carbohydrates;
    double saccharide;
    double alimentaryFiber;

    factory Content.fromJson(Map<String, dynamic> json) => Content(
        kcal: json["kcal"],
        proteins: json["proteins"].toDouble(),
        fats: json["fats"].toDouble(),
        mono: json["mono"].toDouble(),
        poly: json["poly"].toDouble(),
        saturated: json["saturated"].toDouble(),
        carbohydrates: json["carbohydrates"].toDouble(),
        saccharide: json["saccharide"].toDouble(),
        alimentaryFiber: json["alimentary_fiber"].toDouble(),
    );

    Map<String, dynamic> toJson() => {
        "kcal": kcal,
        "proteins": proteins,
        "fats": fats,
        "mono": mono,
        "poly": poly,
        "saturated": saturated,
        "carbohydrates": carbohydrates,
        "saccharide": saccharide,
        "alimentary_fiber": alimentaryFiber,
    };
}

class Minerals {
    Minerals({
        this.iron,
        this.potassium,
        this.calcium,
        this.magnesium,
        this.zinc,
    });

    double iron;
    double potassium;
    double calcium;
    double magnesium;
    double zinc;

    factory Minerals.fromJson(Map<String, dynamic> json) => Minerals(
        iron: json["iron"].toDouble(),
        potassium: json["potassium"].toDouble(),
        calcium: json["calcium"].toDouble(),
        magnesium: json["magnesium"].toDouble(),
        zinc: json["zinc"].toDouble(),
    );

    Map<String, dynamic> toJson() => {
        "iron": iron,
        "potassium": potassium,
        "calcium": calcium,
        "magnesium": magnesium,
        "zinc": zinc,
    };
}

class Other {
    Other({
        this.cellulose,
        this.cholesterol,
        this.alcohol,
        this.water,
        this.salt,
        this.sodium,
    });

    double cellulose;
    double cholesterol;
    double alcohol;
    double water;
    double salt;
    double sodium;

    factory Other.fromJson(Map<String, dynamic> json) => Other(
        cellulose: json["cellulose"].toDouble(),
        cholesterol: json["cholesterol"].toDouble(),
        alcohol: json["alcohol"].toDouble(),
        water: json["water"].toDouble(),
        salt: json["salt"].toDouble(),
        sodium: json["sodium"].toDouble(),
    );

    Map<String, dynamic> toJson() => {
        "cellulose": cellulose,
        "cholesterol": cholesterol,
        "alcohol": alcohol,
        "water": water,
        "salt": salt,
        "sodium": sodium,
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

class Vitamins {
    Vitamins({
        this.a,
        this.b,
        this.b1,
        this.b11,
        this.b12,
        this.b2,
        this.b3,
        this.b4,
        this.b5,
        this.b6,
        this.b7,
        this.c,
        this.d,
        this.e,
        this.k,
    });

    double a;
    double b;
    double b1;
    double b11;
    double b12;
    double b2;
    double b3;
    double b4;
    double b5;
    double b6;
    double b7;
    double c;
    double d;
    double e;
    double k;

    factory Vitamins.fromJson(Map<String, dynamic> json) => Vitamins(
        a: json["a"].toDouble(),
        b: json["b"].toDouble(),
        b1: json["b1"].toDouble(),
        b11: json["b11"].toDouble(),
        b12: json["b12"].toDouble(),
        b2: json["b2"].toDouble(),
        b3: json["b3"].toDouble(),
        b4: json["b4"].toDouble(),
        b5: json["b5"].toDouble(),
        b6: json["b6"].toDouble(),
        b7: json["b7"].toDouble(),
        c: json["c"].toDouble(),
        d: json["d"].toDouble(),
        e: json["e"].toDouble(),
        k: json["k"].toDouble(),
    );

    Map<String, dynamic> toJson() => {
        "a": a,
        "b": b,
        "b1": b1,
        "b11": b11,
        "b12": b12,
        "b2": b2,
        "b3": b3,
        "b4": b4,
        "b5": b5,
        "b6": b6,
        "b7": b7,
        "c": c,
        "d": d,
        "e": e,
        "k": k,
    };
}