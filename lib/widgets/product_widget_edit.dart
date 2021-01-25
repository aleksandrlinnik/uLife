import 'dart:async';
import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:u_life/models/food_diary.dart';
import 'package:u_life/models/search_products.dart';
import 'package:date_time_picker/date_time_picker.dart';
import 'package:u_life/pages/home.dart';

import '../main.dart';
import '../token.dart';

class Product_Page_Edit extends StatefulWidget {
  final FoodDiary fd;
  Product_Page_Edit(this.fd, {Key key}) : super(key: key);

  @override
  _Product_Page_Edit createState() => _Product_Page_Edit(this.fd);
}

class _Product_Page_Edit extends State<Product_Page_Edit> {
  final TextEditingController _weight = new TextEditingController();

  var _value = '9';
  bool isFavorite = false;
  String id;
  DateTime dateTime;
  FoodDiary fd;

  Product info_product = Product(
      title: "Загрузка...",
      standard: 100,
      content: new Content(
          alimentaryFiber: 0,
          carbohydrates: 0,
          fats: 0,
          kcal: 0,
          mono: 0,
          poly: 0,
          proteins: 0,
          saccharide: 0,
          saturated: 0),
      other: new Other(
          alcohol: 0,
          cellulose: 0,
          cholesterol: 0,
          salt: 0,
          sodium: 0,
          water: 0),
      minerals:
          Minerals(calcium: 0, iron: 0, magnesium: 0, potassium: 0, zinc: 0),
      vitamins: Vitamins(
          a: 0,
          b11: 0,
          b: 0,
          b12: 0,
          b1: 0,
          b2: 0,
          b3: 0,
          b4: 0,
          b5: 0,
          b6: 0,
          b7: 0,
          c: 0,
          d: 0,
          e: 0,
          k: 0));

  Product etalon_product = Product(
      title: "Загрузка...",
      standard: 100,
      content: new Content(),
      other: new Other(),
      minerals: Minerals(),
      vitamins: Vitamins());

  _Product_Page_Edit(FoodDiary fd) {
    getproduct_info(fd.value.uuid);
    this.fd = fd;

    this.dateTime = fd.date;

    this.info_product = Product.fromJson(fd.value.toJson());
    this.etalon_product = Product.fromJson(fd.value.toJson());
    this._weight.text = this.info_product.standard.toString();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        iconTheme: IconThemeData(
          color: MyApp.Color_text,
        ),
        backgroundColor: MyApp.Color_background,
        title: Text(
          'Задать размер порции',
          style: TextStyle(color: MyApp.Color_text),
        ),
        actions: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
          ),
        ],
        bottomOpacity: 0.0,
        elevation: 0.0,
      ),
      body: food(),
      backgroundColor: MyApp.Color_background,
    );
  }

  Future<void> _showErrorDialog(String title, String text) async {
    return showDialog<void>(
      context: context,
      barrierDismissible: false, // user must tap button!
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: MyApp.Color_background,
          title: Text(
            title,
            style:
                TextStyle(color: MyApp.Color_text, fontWeight: FontWeight.bold),
          ),
          content: SingleChildScrollView(
            child: ListBody(
              children: <Widget>[
                Text(text, style: TextStyle(color: MyApp.Color_text)),
              ],
            ),
          ),
          actions: <Widget>[
            FlatButton(
              textColor: MyApp.Color_accent,
              onPressed: () {
                Navigator.of(context, rootNavigator: true).pop('dialog');
              },
              child: Text('Закрыть'),
            ),
          ],
        );
      },
    );
  }

  Future<void> getproduct_info(String id) async {
    String token = await read_storage('token');
    var isFavorite = await http.get(
        MyApp.URL +
            '/favorite_product' +
            Uri(queryParameters: <String, String>{
              'product_uuid': id,
            }).toString(),
        headers: <String, String>{
          'Content-Type': 'application/json; charset=UTF-8',
          'user_token': token
        });

    if (isFavorite.statusCode == 200) {
      setState(() {
        this.isFavorite = json.decode(isFavorite.body)["result"];
      });
    }
  }

  Widget verification(bool i) {
    if (i == true) {
      return Container(
        margin: const EdgeInsets.fromLTRB(0, 15, 0, 0),
        child: Row(
          children: [
            Container(
              margin: const EdgeInsets.fromLTRB(0, 0, 10, 0),
              child: Icon(
                Icons.done,
                color: MyApp.Color_accent,
              ),
            ),
            Text('Проверенные питательные вещества',
                style: TextStyle(
                    color: MyApp.Color_text,
                    fontSize: 12.0,
                    fontStyle: FontStyle.italic))
          ],
        ),
      );
    } else {
      return Container();
    }
  }

  Widget food() {
    if (info_product.title.toString() != null ||
        info_product.title.toString() != '') {
      return ListView(
        children: [
          Container(
            margin: EdgeInsets.all(10.0),
            padding: EdgeInsets.all(20.0),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              color: MyApp.Color_block,
            ),
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      flex: 10,
                      child: Text(
                        this.info_product.title.toString(),
                        style: TextStyle(color: MyApp.Color_text, fontSize: 18),
                      ),
                    ),
                    Expanded(
                      flex: 1,
                      child: FlatButton(
                        padding: const EdgeInsets.all(0),
                        child: Icon(
                          this.isFavorite == null
                              ? Icons.star_border
                              : this.isFavorite
                                  ? Icons.star
                                  : Icons.star_border,
                          color: MyApp.Color_text,
                        ),
                        onPressed: () async {
                          if (this.isFavorite == null) {
                            return;
                          }
                          Response<dynamic> result;
                          String token = await read_storage('token');
                          if (this.isFavorite) {
                            try {
                              result = await new Dio().delete(
                                  MyApp.URL + '/favorite_product/delete',
                                  data: <String, dynamic>{
                                    "product_uuid": this.etalon_product.uuid
                                  },
                                  options: Options(headers: <String, dynamic>{
                                    "user_token": token,
                                  }));
                            } catch (e) {
                              print(e.toString());
                              return;
                            }
                          } else {
                            try {
                              result = await new Dio().post(
                                  MyApp.URL + '/favorite_product/insert',
                                  data: <String, dynamic>{
                                    "product_uuid": this.etalon_product.uuid
                                  },
                                  options: Options(headers: <String, dynamic>{
                                    "user_token": token,
                                  }));
                            } catch (e) {
                              print(e);
                              return;
                            }
                          }

                          try {
                            var isFavorite = await new Dio().get(
                                MyApp.URL +
                                    '/favorite_product' +
                                    Uri(queryParameters: <String, String>{
                                      'product_uuid': this.etalon_product.uuid,
                                    }).toString(),
                                options: Options(headers: <String, dynamic>{
                                  "user_token": token,
                                }));
                            if (isFavorite.statusCode == 200) {
                              setState(() {
                                this.isFavorite = isFavorite.data["result"];
                              });
                            }
                          } catch (e) {
                            print(e);
                            return;
                          }
                        },
                      ),
                    )
                  ],
                ),
                verification(info_product.verified)
              ],
            ),
          ),
          Container(
              margin: EdgeInsets.all(10.0),
              padding: EdgeInsets.all(20.0),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                color: MyApp.Color_block,
              ),
              child: Column(
                children: [
                  DateTimePicker(
                    style: TextStyle(color: MyApp.Color_text),
                    type: DateTimePickerType.time,
                    initialValue:
                        "${DateTime.now().hour}:${DateTime.now().minute}",
                    /*icon: Icon(
                      Icons.event,
                      color: MyApp.Color_text,
                    ),*/
                    dateLabelText: 'Дата',

                    timeLabelText: "Время",
                    onChanged: (val) {
                      final format = DateFormat('HH:mm');
                      final clock = format.parse(val);

                      this.dateTime = DateTime(
                              this.dateTime.year,
                              this.dateTime.month,
                              this.dateTime.day,
                              clock.hour,
                              clock.minute)
                          .subtract(DateTime.now().timeZoneOffset);
                      // date = DateTime.parse(val);
                    },
                    validator: (val) {
                      //date = val;
                    },
                    // onSaved: (val) {
                    //   date = val;
                    //   print(val);
                    // },
                  ),
                  TextField(
                    onChanged: (String value) async {
                      if (value == "") {
                        return;
                      }
                      setState(() {
                        var standart = this.etalon_product.standard;
                        this.info_product.standard = double.parse(value);
                        standart = double.parse(value) / standart;
                        print(standart);
                        this.info_product.content.kcal = double.parse(
                            (this.etalon_product.content.kcal * standart)
                                .toStringAsFixed(2));
                        this.info_product.content.proteins = double.parse(
                            (this.etalon_product.content.proteins * standart)
                                .toStringAsFixed(2));
                        this.info_product.content.fats = double.parse(
                            (this.etalon_product.content.fats * standart)
                                .toStringAsFixed(2));
                        this.info_product.content.mono = double.parse(
                            (this.etalon_product.content.mono * standart)
                                .toStringAsFixed(2));
                        this.info_product.content.poly = double.parse(
                            (this.etalon_product.content.poly * standart)
                                .toStringAsFixed(2));
                        this.info_product.content.saturated = double.parse(
                            (this.etalon_product.content.saturated * standart)
                                .toStringAsFixed(2));
                        this.info_product.content.saccharide = double.parse(
                            (this.etalon_product.content.saccharide * standart)
                                .toStringAsFixed(2));
                        this.info_product.content.carbohydrates = double.parse(
                            (this.etalon_product.content.carbohydrates *
                                    standart)
                                .toStringAsFixed(2));
                        this.info_product.content.alimentaryFiber =
                            double.parse(
                                (this.etalon_product.content.alimentaryFiber *
                                        standart)
                                    .toStringAsFixed(2));

                        this.info_product.minerals.iron = double.parse(
                            (this.etalon_product.minerals.iron * standart)
                                .toStringAsFixed(2));
                        this.info_product.minerals.potassium = double.parse(
                            (this.etalon_product.minerals.potassium * standart)
                                .toStringAsFixed(2));
                        this.info_product.minerals.calcium = double.parse(
                            (this.etalon_product.minerals.calcium * standart)
                                .toStringAsFixed(2));
                        this.info_product.minerals.magnesium = double.parse(
                            (this.etalon_product.minerals.magnesium * standart)
                                .toStringAsFixed(2));
                        this.info_product.minerals.zinc = double.parse(
                            (this.etalon_product.minerals.zinc * standart)
                                .toStringAsFixed(2));

                        this.info_product.other.cellulose = double.parse(
                            (this.etalon_product.other.cellulose * standart)
                                .toStringAsFixed(2));
                        this.info_product.other.cholesterol = double.parse(
                            (this.etalon_product.other.cholesterol * standart)
                                .toStringAsFixed(2));
                        this.info_product.other.alcohol = double.parse(
                            (this.etalon_product.other.alcohol * standart)
                                .toStringAsFixed(2));
                        this.info_product.other.water = double.parse(
                            (this.etalon_product.other.water * standart)
                                .toStringAsFixed(2));
                        this.info_product.other.salt = double.parse(
                            (this.etalon_product.other.salt * standart)
                                .toStringAsFixed(2));
                        this.info_product.other.sodium = double.parse(
                            (this.etalon_product.other.sodium * standart)
                                .toStringAsFixed(2));

                        this.info_product.vitamins.a = double.parse(
                            (this.etalon_product.vitamins.a * standart)
                                .toStringAsFixed(2));
                        this.info_product.vitamins.b = double.parse(
                            (this.etalon_product.vitamins.b * standart)
                                .toStringAsFixed(2));
                        this.info_product.vitamins.b1 = double.parse(
                            (this.etalon_product.vitamins.b1 * standart)
                                .toStringAsFixed(2));
                        this.info_product.vitamins.b11 = double.parse(
                            (this.etalon_product.vitamins.b11 * standart)
                                .toStringAsFixed(2));
                        this.info_product.vitamins.b12 = double.parse(
                            (this.etalon_product.vitamins.b12 * standart)
                                .toStringAsFixed(2));
                        this.info_product.vitamins.b2 = double.parse(
                            (this.etalon_product.vitamins.b2 * standart)
                                .toStringAsFixed(2));
                        this.info_product.vitamins.b3 = double.parse(
                            (this.etalon_product.vitamins.b3 * standart)
                                .toStringAsFixed(2));
                        this.info_product.vitamins.b4 = double.parse(
                            (this.etalon_product.vitamins.b4 * standart)
                                .toStringAsFixed(2));
                        this.info_product.vitamins.b5 = double.parse(
                            (this.etalon_product.vitamins.b5 * standart)
                                .toStringAsFixed(2));
                        this.info_product.vitamins.b6 = double.parse(
                            (this.etalon_product.vitamins.b6 * standart)
                                .toStringAsFixed(2));
                        this.info_product.vitamins.b7 = double.parse(
                            (this.etalon_product.vitamins.b7 * standart)
                                .toStringAsFixed(2));
                        this.info_product.vitamins.c = double.parse(
                            (this.etalon_product.vitamins.c * standart)
                                .toStringAsFixed(2));
                        this.info_product.vitamins.d = double.parse(
                            (this.etalon_product.vitamins.d * standart)
                                .toStringAsFixed(2));
                        this.info_product.vitamins.e = double.parse(
                            (this.etalon_product.vitamins.e * standart)
                                .toStringAsFixed(2));
                        this.info_product.vitamins.k = double.parse(
                            (this.etalon_product.vitamins.k * standart)
                                .toStringAsFixed(2));
                      });
                    },
                    controller: _weight,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                        labelText: 'Размер порции',
                        //hintText: this.info_product.standard.toString(),
                        labelStyle: TextStyle(color: MyApp.Color_text),
                        fillColor: MyApp.Color_text),
                    style: TextStyle(color: MyApp.Color_text),
                  ),
                  Theme(
                    data: Theme.of(context).copyWith(
                      canvasColor: MyApp.Color_block,
                    ),
                    child: DropdownButton(
                      style: TextStyle(
                        color: MyApp.Color_text,
                        fontFamily: 'Open Sans',
                      ),
                      items: [
                        /*DropdownMenuItem(
                          value: "1",
                          child: Text(
                            "супер-большая",
                          ),
                        ),
                        DropdownMenuItem(
                          value: "2",
                          child: Text(
                            "очень большая",
                          ),
                        ),
                        DropdownMenuItem(
                          value: "3",
                          child: Text(
                            "большая",
                          ),
                        ),
                        DropdownMenuItem(
                          value: "4",
                          child: Text(
                            "средняя",
                          ),
                        ),
                        DropdownMenuItem(
                          value: "6",
                          child: Text(
                            "маленькая",
                          ),
                        ),
                        DropdownMenuItem(
                          value: "7",
                          child: Text(
                            "чашка",
                          ),
                        ),
                        DropdownMenuItem(
                          value: "8",
                          child: Text(
                            "ломтик",
                          ),
                        ),*/
                        DropdownMenuItem(
                          value: "9",
                          child: Text(
                            this.info_product.equivalent == null
                                ? "Загрузка..."
                                : this.info_product.equivalent, //"грамм",
                          ),
                        ),
                      ],
                      onChanged: (value) {
                        setState(() {
                          _value = value;
                        });
                      },
                      value: _value,
                      isExpanded: true,
                      disabledHint: Text("Единицы измерения"),
                    ),
                  )
                ],
              )),
          Container(
              margin: const EdgeInsets.all(10.0),
              child: RaisedButton(
                  color: MyApp.Color_accent,
                  textColor: MyApp.Color_text_button,
                  padding: const EdgeInsets.symmetric(horizontal: 15.0),
                  child: new Text(
                    'Сохранить',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(18.0)),
                  onPressed: () async {
                    String token = await read_storage('token');
                    var result = await new Dio().put(
                        MyApp.URL + "/users/food_diary/update",
                        options: Options(
                            headers: <String, String>{
                              'Content-Type': 'application/json; charset=UTF-8',
                              'user_token': token
                            },
                            validateStatus: (status) {
                              if (status > 399) {
                                print("капут");
                                return false;
                              }
                              return true;
                            }),
                        data: json.encode(<String, dynamic>{
                          "food_diary_uuid": this.fd.uuid,
                          "value": this.info_product.standard,
                          "date": dateTime.toUtc().toIso8601String()
                        }));

                    Navigator.pushAndRemoveUntil(
                        context,
                        MaterialPageRoute(builder: (context) => HomePage(0)),
                        ModalRoute.withName("/Home"));

                    /*String token = await read_storage('token');
                      var food_diary_create = await http.post(
                          MyApp.URL + '/users/food_diary/create',
                          headers: <String, String>{
                            'Content-Type': 'application/json; charset=UTF-8',
                            'user_token': token
                          },
                          body: foodDiaryToJson(FoodDiary(
                              date: this.date,
                              foodType: new FoodType(name: this.type),
                              value: this
                                  .info_product))); //, creationDate: this.date);
                      Map<String, dynamic> respons;
                      try {
                        respons = jsonDecode(food_diary_create.body);
                      } catch (e) {
                        print('Error jsonDecode: ' + e.toString());
                      }
                      try {
                        if (food_diary_create.statusCode == 200) {
                          if (respons["message"] ==
                              "food diary has been created") {
                            Navigator.pop(context);
                          } else {
                            _showErrorDialog('Возникла ошибка',
                                'Странный какой то продук: он как бы есть, но его как бы нет. Мы пытались сохранить, но что-то пошло не по плану...');
                          }
                        }
                        if (food_diary_create.statusCode > 299 &&
                            food_diary_create.statusCode < 600) {
                          _showErrorDialog('Возникла ошибка', respons["error"]);
                        }
                      } catch (e) {
                        print('Error server' + e.toString());
                      }*/
                  })),
          Container(
              margin: const EdgeInsets.all(10.0),
              child: RaisedButton(
                  color: Colors.red[700],
                  textColor: MyApp.Color_text_button,
                  padding: const EdgeInsets.symmetric(horizontal: 15.0),
                  child: new Text(
                    'Удалить',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(18.0)),
                  onPressed: () async {
                    String token = await read_storage('token');
                    var result = await new Dio()
                        .delete(MyApp.URL + "/users/food_diary/delete",
                            data: <String, dynamic>{"uuid": fd.uuid},
                            options: Options(
                              validateStatus: (int status) {
                                if (status > 399) {
                                  _showErrorDialog(
                                      'Ошибка', 'Не удалось удалить продукт!');
                                  return false;
                                }
                                return true;
                              },
                              headers: <String, dynamic>{"user_token": token},
                            ));
                    Navigator.pushAndRemoveUntil(
                        context,
                        MaterialPageRoute(builder: (context) => HomePage(0)),
                        ModalRoute.withName("/Home"));
                  })),
          Container(
            margin: EdgeInsets.all(10.0),
            padding: EdgeInsets.all(20.0),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              color: MyApp.Color_block,
            ),
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      flex: 1,
                      child: Column(
                        children: [
                          Text(
                            'Калории',
                            textAlign: TextAlign.center,
                            style: TextStyle(color: MyApp.Color_text),
                          ),
                          Text(
                            info_product.content.kcal.toString(),
                            textAlign: TextAlign.center,
                            style: TextStyle(
                                color: MyApp.Color_accent,
                                fontWeight: FontWeight.bold,
                                fontSize: 18),
                          ),
                        ],
                      ),
                    ),
                    Expanded(
                      flex: 1,
                      child: Column(
                        children: [
                          Text(
                            'Жиры',
                            textAlign: TextAlign.center,
                            style: TextStyle(color: MyApp.Color_text),
                          ),
                          Text(
                            info_product.content.fats.toString(),
                            textAlign: TextAlign.center,
                            style: TextStyle(
                                color: MyApp.Color_accent,
                                fontWeight: FontWeight.bold,
                                fontSize: 18),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                Container(
                  height: 30,
                ),
                Row(
                  children: [
                    Expanded(
                      flex: 1,
                      child: Column(
                        children: [
                          Text(
                            'Углеводы',
                            textAlign: TextAlign.center,
                            style: TextStyle(color: MyApp.Color_text),
                          ),
                          Text(
                            info_product.content.carbohydrates.toString(),
                            textAlign: TextAlign.center,
                            style: TextStyle(
                                color: MyApp.Color_accent,
                                fontWeight: FontWeight.bold,
                                fontSize: 18),
                          ),
                        ],
                      ),
                    ),
                    Expanded(
                      flex: 1,
                      child: Column(
                        children: [
                          Text(
                            'Белок',
                            textAlign: TextAlign.center,
                            style: TextStyle(color: MyApp.Color_text),
                          ),
                          Text(
                            info_product.content.proteins.toString(),
                            textAlign: TextAlign.center,
                            style: TextStyle(
                                color: MyApp.Color_accent,
                                fontWeight: FontWeight.bold,
                                fontSize: 18),
                          ),
                        ],
                      ),
                    ),
                  ],
                )
              ],
            ),
          ),
          Container(
            margin: EdgeInsets.all(10.0),
            padding: EdgeInsets.all(20.0),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              color: MyApp.Color_block,
            ),
            child: Column(
              children: [
                Container(
                  margin: const EdgeInsets.fromLTRB(0, 0, 0, 20),
                  child: Text(
                    'Питательные ценности',
                    textAlign: TextAlign.left,
                    style: TextStyle(color: MyApp.Color_text, fontSize: 18),
                  ),
                ),
                /*Row(
                children: [
                  Expanded(
                    flex: 2,
                    child: Text(
                      'Размер порции',
                      style: TextStyle(
                          color: MyApp.Color_text, fontWeight: FontWeight.bold),
                    ),
                  ),
                  Expanded(
                    flex: 1,
                    child: Text(
                      '100 грамм',
                      textAlign: TextAlign.right,
                      style: TextStyle(color: MyApp.Color_text),
                    ),
                  )
                ],
              ),
              Container(
                margin: const EdgeInsets.all(5),
              ),*/
                Row(
                  children: [
                    Expanded(
                      flex: 2,
                      child: Text(
                        'Энергитическая ценность',
                        style: TextStyle(
                            color: MyApp.Color_text,
                            fontWeight: FontWeight.bold),
                      ),
                    ),
                    Expanded(
                      flex: 1,
                      child: Text(
                        info_product.content.kcal.toString() + ' ККал',
                        textAlign: TextAlign.right,
                        style: TextStyle(color: MyApp.Color_text),
                      ),
                    )
                  ],
                ),
                Container(
                  margin: const EdgeInsets.all(5),
                ),
                Row(
                  children: [
                    Expanded(
                      flex: 2,
                      child: Text(
                        'Жиры',
                        style: TextStyle(
                            color: MyApp.Color_text,
                            fontWeight: FontWeight.bold),
                      ),
                    ),
                    Expanded(
                      flex: 1,
                      child: Text(
                        info_product.content.fats.toString() + ' гр.',
                        textAlign: TextAlign.right,
                        style: TextStyle(color: MyApp.Color_text),
                      ),
                    )
                  ],
                ),
                Row(
                  children: [
                    Expanded(
                      flex: 2,
                      child: Text(
                        'Насыщенные жиры',
                        style: TextStyle(
                            color: MyApp.Color_text,
                            fontStyle: FontStyle.italic),
                      ),
                    ),
                    Expanded(
                      flex: 1,
                      child: Text(
                        info_product.other.cholesterol.toString() + ' гр.',
                        textAlign: TextAlign.right,
                        style: TextStyle(color: MyApp.Color_text),
                      ),
                    )
                  ],
                ),
                Row(
                  children: [
                    Expanded(
                      flex: 2,
                      child: Text(
                        'Мононенасыщенные',
                        style: TextStyle(
                            color: MyApp.Color_text,
                            fontStyle: FontStyle.italic),
                      ),
                    ),
                    Expanded(
                      flex: 1,
                      child: Text(
                        info_product.content.mono.toString() + ' гр.',
                        textAlign: TextAlign.right,
                        style: TextStyle(color: MyApp.Color_text),
                      ),
                    )
                  ],
                ),
                Row(
                  children: [
                    Expanded(
                      flex: 2,
                      child: Text(
                        'Полиненасыщенные',
                        style: TextStyle(
                            color: MyApp.Color_text,
                            fontStyle: FontStyle.italic),
                      ),
                    ),
                    Expanded(
                      flex: 1,
                      child: Text(
                        info_product.content.poly.toString() + ' гр.',
                        textAlign: TextAlign.right,
                        style: TextStyle(color: MyApp.Color_text),
                      ),
                    )
                  ],
                ),
                Container(
                  margin: const EdgeInsets.all(5),
                ),
                Row(
                  children: [
                    Expanded(
                      flex: 2,
                      child: Text(
                        'Углеводы',
                        style: TextStyle(
                            color: MyApp.Color_text,
                            fontWeight: FontWeight.bold),
                      ),
                    ),
                    Expanded(
                      flex: 1,
                      child: Text(
                        info_product.content.saturated.toString() + ' гр.',
                        textAlign: TextAlign.right,
                        style: TextStyle(color: MyApp.Color_text),
                      ),
                    )
                  ],
                ),
                Row(
                  children: [
                    Expanded(
                      flex: 2,
                      child: Text(
                        'Пищевые волокна',
                        style: TextStyle(
                            color: MyApp.Color_text,
                            fontStyle: FontStyle.italic),
                      ),
                    ),
                    Expanded(
                      flex: 1,
                      child: Text(
                        info_product.content.alimentaryFiber.toString() +
                            ' гр.',
                        textAlign: TextAlign.right,
                        style: TextStyle(color: MyApp.Color_text),
                      ),
                    )
                  ],
                ),
                Row(
                  children: [
                    Expanded(
                      flex: 2,
                      child: Text(
                        'Сахара',
                        style: TextStyle(
                            color: MyApp.Color_text,
                            fontStyle: FontStyle.italic),
                      ),
                    ),
                    Expanded(
                      flex: 1,
                      child: Text(
                        info_product.content.saccharide.toString() + ' гр.',
                        textAlign: TextAlign.right,
                        style: TextStyle(color: MyApp.Color_text),
                      ),
                    )
                  ],
                ),
                Container(
                  margin: const EdgeInsets.all(5),
                ),
                Row(
                  children: [
                    Expanded(
                      flex: 2,
                      child: Text(
                        'Клетчатка',
                        style: TextStyle(
                            color: MyApp.Color_text,
                            fontWeight: FontWeight.bold),
                      ),
                    ),
                    Expanded(
                      flex: 1,
                      child: Text(
                        info_product.other.cellulose.toString() + ' гр.',
                        textAlign: TextAlign.right,
                        style: TextStyle(color: MyApp.Color_text),
                      ),
                    )
                  ],
                ),
                Container(
                  margin: const EdgeInsets.all(5),
                ),
                Row(
                  children: [
                    Expanded(
                      flex: 2,
                      child: Text(
                        'Белок',
                        style: TextStyle(
                            color: MyApp.Color_text,
                            fontWeight: FontWeight.bold),
                      ),
                    ),
                    Expanded(
                      flex: 1,
                      child: Text(
                        info_product.content.proteins.toString() + ' гр.',
                        textAlign: TextAlign.right,
                        style: TextStyle(color: MyApp.Color_text),
                      ),
                    )
                  ],
                ),
                Container(
                  margin: const EdgeInsets.all(5),
                ),
                Row(
                  children: [
                    Expanded(
                      flex: 2,
                      child: Text(
                        'Минеральные вещества',
                        style: TextStyle(
                            color: MyApp.Color_text,
                            fontWeight: FontWeight.bold),
                      ),
                    ),
                    Expanded(
                      flex: 1,
                      child: Text(
                        '',
                        textAlign: TextAlign.right,
                        style: TextStyle(color: MyApp.Color_text),
                      ),
                    )
                  ],
                ),
                Row(
                  children: [
                    Expanded(
                      flex: 2,
                      child: Text(
                        'Железо (Fe)',
                        style: TextStyle(
                            color: MyApp.Color_text,
                            fontStyle: FontStyle.italic),
                      ),
                    ),
                    Expanded(
                      flex: 1,
                      child: Text(
                        info_product.minerals.iron.toString() + ' гр.',
                        textAlign: TextAlign.right,
                        style: TextStyle(color: MyApp.Color_text),
                      ),
                    )
                  ],
                ),
                Row(
                  children: [
                    Expanded(
                      flex: 2,
                      child: Text(
                        'Калий (K)',
                        style: TextStyle(
                            color: MyApp.Color_text,
                            fontStyle: FontStyle.italic),
                      ),
                    ),
                    Expanded(
                      flex: 1,
                      child: Text(
                        info_product.minerals.potassium.toString() + ' гр.',
                        textAlign: TextAlign.right,
                        style: TextStyle(color: MyApp.Color_text),
                      ),
                    )
                  ],
                ),
                Row(
                  children: [
                    Expanded(
                      flex: 2,
                      child: Text(
                        'Кальций (Ca)',
                        style: TextStyle(
                            color: MyApp.Color_text,
                            fontStyle: FontStyle.italic),
                      ),
                    ),
                    Expanded(
                      flex: 1,
                      child: Text(
                        info_product.minerals.calcium.toString() + ' гр.',
                        textAlign: TextAlign.right,
                        style: TextStyle(color: MyApp.Color_text),
                      ),
                    )
                  ],
                ),
                Row(
                  children: [
                    Expanded(
                      flex: 2,
                      child: Text(
                        'Магний (Mg)',
                        style: TextStyle(
                            color: MyApp.Color_text,
                            fontStyle: FontStyle.italic),
                      ),
                    ),
                    Expanded(
                      flex: 1,
                      child: Text(
                        info_product.minerals.magnesium.toString() + ' гр.',
                        textAlign: TextAlign.right,
                        style: TextStyle(color: MyApp.Color_text),
                      ),
                    )
                  ],
                ),
                Row(
                  children: [
                    Expanded(
                      flex: 2,
                      child: Text(
                        'Цинк (Zn)',
                        style: TextStyle(
                            color: MyApp.Color_text,
                            fontStyle: FontStyle.italic),
                      ),
                    ),
                    Expanded(
                      flex: 1,
                      child: Text(
                        info_product.minerals.zinc.toString() + ' гр.',
                        textAlign: TextAlign.right,
                        style: TextStyle(color: MyApp.Color_text),
                      ),
                    )
                  ],
                ),
                Container(
                  margin: const EdgeInsets.all(5),
                ),
                Row(
                  children: [
                    Expanded(
                      flex: 2,
                      child: Text(
                        'Витамины',
                        style: TextStyle(
                            color: MyApp.Color_text,
                            fontWeight: FontWeight.bold),
                      ),
                    ),
                    Expanded(
                      flex: 1,
                      child: Text(
                        '',
                        textAlign: TextAlign.right,
                        style: TextStyle(color: MyApp.Color_text),
                      ),
                    )
                  ],
                ),
                Row(
                  children: [
                    Expanded(
                      flex: 2,
                      child: Text(
                        'Витамин A',
                        style: TextStyle(
                            color: MyApp.Color_text,
                            fontStyle: FontStyle.italic),
                      ),
                    ),
                    Expanded(
                      flex: 1,
                      child: Text(
                        info_product.vitamins.a.toString() + ' гр.',
                        textAlign: TextAlign.right,
                        style: TextStyle(color: MyApp.Color_text),
                      ),
                    )
                  ],
                ),
                Row(
                  children: [
                    Expanded(
                      flex: 2,
                      child: Text(
                        'Витамин B',
                        style: TextStyle(
                            color: MyApp.Color_text,
                            fontStyle: FontStyle.italic),
                      ),
                    ),
                    Expanded(
                      flex: 1,
                      child: Text(
                        info_product.vitamins.b.toString() + ' гр.',
                        textAlign: TextAlign.right,
                        style: TextStyle(color: MyApp.Color_text),
                      ),
                    )
                  ],
                ),
                Row(
                  children: [
                    Expanded(
                      flex: 2,
                      child: Text(
                        'Витамин B1',
                        style: TextStyle(
                            color: MyApp.Color_text,
                            fontStyle: FontStyle.italic),
                      ),
                    ),
                    Expanded(
                      flex: 1,
                      child: Text(
                        info_product.vitamins.b1.toString() + ' гр.',
                        textAlign: TextAlign.right,
                        style: TextStyle(color: MyApp.Color_text),
                      ),
                    )
                  ],
                ),
                Row(
                  children: [
                    Expanded(
                      flex: 2,
                      child: Text(
                        'Витамин B11',
                        style: TextStyle(
                            color: MyApp.Color_text,
                            fontStyle: FontStyle.italic),
                      ),
                    ),
                    Expanded(
                      flex: 1,
                      child: Text(
                        info_product.vitamins.b11.toString() + ' гр.',
                        textAlign: TextAlign.right,
                        style: TextStyle(color: MyApp.Color_text),
                      ),
                    )
                  ],
                ),
                Row(
                  children: [
                    Expanded(
                      flex: 2,
                      child: Text(
                        'Витамин B12',
                        style: TextStyle(
                            color: MyApp.Color_text,
                            fontStyle: FontStyle.italic),
                      ),
                    ),
                    Expanded(
                      flex: 1,
                      child: Text(
                        info_product.vitamins.b12.toString() + ' гр.',
                        textAlign: TextAlign.right,
                        style: TextStyle(color: MyApp.Color_text),
                      ),
                    )
                  ],
                ),
                Row(
                  children: [
                    Expanded(
                      flex: 2,
                      child: Text(
                        'Витамин B2',
                        style: TextStyle(
                            color: MyApp.Color_text,
                            fontStyle: FontStyle.italic),
                      ),
                    ),
                    Expanded(
                      flex: 1,
                      child: Text(
                        info_product.vitamins.b2.toString() + ' гр.',
                        textAlign: TextAlign.right,
                        style: TextStyle(color: MyApp.Color_text),
                      ),
                    )
                  ],
                ),
                Row(
                  children: [
                    Expanded(
                      flex: 2,
                      child: Text(
                        'Витамин B3',
                        style: TextStyle(
                            color: MyApp.Color_text,
                            fontStyle: FontStyle.italic),
                      ),
                    ),
                    Expanded(
                      flex: 1,
                      child: Text(
                        info_product.vitamins.b3.toString() + ' гр.',
                        textAlign: TextAlign.right,
                        style: TextStyle(color: MyApp.Color_text),
                      ),
                    )
                  ],
                ),
                Row(
                  children: [
                    Expanded(
                      flex: 2,
                      child: Text(
                        'Витамин B4',
                        style: TextStyle(
                            color: MyApp.Color_text,
                            fontStyle: FontStyle.italic),
                      ),
                    ),
                    Expanded(
                      flex: 1,
                      child: Text(
                        info_product.vitamins.b4.toString() + ' гр.',
                        textAlign: TextAlign.right,
                        style: TextStyle(color: MyApp.Color_text),
                      ),
                    )
                  ],
                ),
                Row(
                  children: [
                    Expanded(
                      flex: 2,
                      child: Text(
                        'Витамин B5',
                        style: TextStyle(
                            color: MyApp.Color_text,
                            fontStyle: FontStyle.italic),
                      ),
                    ),
                    Expanded(
                      flex: 1,
                      child: Text(
                        info_product.vitamins.b5.toString() + ' гр.',
                        textAlign: TextAlign.right,
                        style: TextStyle(color: MyApp.Color_text),
                      ),
                    )
                  ],
                ),
                Row(
                  children: [
                    Expanded(
                      flex: 2,
                      child: Text(
                        'Витамин B6',
                        style: TextStyle(
                            color: MyApp.Color_text,
                            fontStyle: FontStyle.italic),
                      ),
                    ),
                    Expanded(
                      flex: 1,
                      child: Text(
                        info_product.vitamins.b6.toString() + ' гр.',
                        textAlign: TextAlign.right,
                        style: TextStyle(color: MyApp.Color_text),
                      ),
                    )
                  ],
                ),
                Row(
                  children: [
                    Expanded(
                      flex: 2,
                      child: Text(
                        'Витамин B7',
                        style: TextStyle(
                            color: MyApp.Color_text,
                            fontStyle: FontStyle.italic),
                      ),
                    ),
                    Expanded(
                      flex: 1,
                      child: Text(
                        info_product.vitamins.b7.toString() + ' гр.',
                        textAlign: TextAlign.right,
                        style: TextStyle(color: MyApp.Color_text),
                      ),
                    )
                  ],
                ),
                Row(
                  children: [
                    Expanded(
                      flex: 2,
                      child: Text(
                        'Витамин C',
                        style: TextStyle(
                            color: MyApp.Color_text,
                            fontStyle: FontStyle.italic),
                      ),
                    ),
                    Expanded(
                      flex: 1,
                      child: Text(
                        info_product.vitamins.c.toString() + ' гр.',
                        textAlign: TextAlign.right,
                        style: TextStyle(color: MyApp.Color_text),
                      ),
                    )
                  ],
                ),
                Row(
                  children: [
                    Expanded(
                      flex: 2,
                      child: Text(
                        'Витамин D',
                        style: TextStyle(
                            color: MyApp.Color_text,
                            fontStyle: FontStyle.italic),
                      ),
                    ),
                    Expanded(
                      flex: 1,
                      child: Text(
                        info_product.vitamins.d.toString() + ' гр.',
                        textAlign: TextAlign.right,
                        style: TextStyle(color: MyApp.Color_text),
                      ),
                    )
                  ],
                ),
                Row(
                  children: [
                    Expanded(
                      flex: 2,
                      child: Text(
                        'Витамин E',
                        style: TextStyle(
                            color: MyApp.Color_text,
                            fontStyle: FontStyle.italic),
                      ),
                    ),
                    Expanded(
                      flex: 1,
                      child: Text(
                        info_product.vitamins.e.toString() + ' гр.',
                        textAlign: TextAlign.right,
                        style: TextStyle(color: MyApp.Color_text),
                      ),
                    )
                  ],
                ),
                Row(
                  children: [
                    Expanded(
                      flex: 2,
                      child: Text(
                        'Витамин K',
                        style: TextStyle(
                            color: MyApp.Color_text,
                            fontStyle: FontStyle.italic),
                      ),
                    ),
                    Expanded(
                      flex: 1,
                      child: Text(
                        info_product.vitamins.k.toString() + ' гр.',
                        textAlign: TextAlign.right,
                        style: TextStyle(color: MyApp.Color_text),
                      ),
                    )
                  ],
                ),
              ],
            ),
          ),
        ],
      );
    } else {
      return Container(
        margin: const EdgeInsets.fromLTRB(0, 50, 0, 0),
        padding: const EdgeInsets.all(30),
        child: Column(
          children: [
            Center(
              child: Container(
                  width: 100, height: 100, child: CircularProgressIndicator()),
            ),
            Container(
              margin: const EdgeInsets.fromLTRB(0, 30, 0, 0),
              child: Text(
                'Загрузка информации...',
                textAlign: TextAlign.center,
                style: TextStyle(color: MyApp.Color_text),
              ),
            )
          ],
        ),
      );
    }
  }
}
