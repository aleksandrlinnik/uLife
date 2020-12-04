import 'dart:convert';
import 'dart:io';

import 'package:date_time_picker/date_time_picker.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:u_life/models/search_products.dart';
import 'package:u_life/models/user.dart';

import '../main.dart';
import '../token.dart';
import 'home.dart';

class GetUserInfo extends StatefulWidget {
  @override
  _GetUserInfoState createState() => _GetUserInfoState();
}

class _GetUserInfoState extends State<GetUserInfo> {
  int listIndex;

  String first_name;
  String last_name;
  DateTime birthday;
  String sex = 'M';
  String avatar_url;

  String country = 'Украина';
  String phone;

  String base_weight;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: list_page(),
      backgroundColor: MyApp.Color_background,
    );
  }

  Widget list_page() {
    if (listIndex == 1 || listIndex == null) {
      return Container(
        margin: const EdgeInsets.symmetric(vertical: 30.0),
        padding: const EdgeInsets.symmetric(horizontal: 20.0),
        child: ListView(
          children: [
            Container(
              margin: const EdgeInsets.symmetric(vertical: 30.0),
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Icon(
                Icons.how_to_reg,
                color: MyApp.Color_accent,
                size: 120,
              ),
            ),
            Text(
              'Ваша учётная запись успешно создана',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: MyApp.Color_accent,
                decoration: TextDecoration.none,
                fontFamily: 'Open Sans',
                fontSize: 32,
              ),
            ),
            Container(
              margin: const EdgeInsets.symmetric(vertical: 30.0),
              child: Text(
                'Для того, что бы всё работало как часы, нам нужно узнать немного о Вас.\n\nЭта процедура займент буквально пару минут.',
                textAlign: TextAlign.center,
                style: TextStyle(
                    color: MyApp.Color_text,
                    decoration: TextDecoration.none,
                    fontFamily: 'Open Sans',
                    fontSize: 16,
                    fontWeight: FontWeight.normal),
              ),
            ),
            Container(
              child: RaisedButton(
                  color: MyApp.Color_accent,
                  textColor: MyApp.Color_text_button,
                  padding: const EdgeInsets.symmetric(horizontal: 15.0),
                  child: new Text(
                    'Начать',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(18.0)),
                  onPressed: () {
                    listIndex = 2;
                    setState(() {
                      list_page();
                    });
                  }),
            ),
          ],
        ),
      );
    }

    if (listIndex == 2) {
      final TextEditingController _first_name = new TextEditingController();
      final TextEditingController _last_name = new TextEditingController();

      return ListView(
        children: [
          Container(
            margin: EdgeInsets.symmetric(horizontal: 20, vertical: 40),
            padding: EdgeInsets.all(20.0),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              color: MyApp.Color_block,
            ),
            child: Column(
              children: [
                Center(
                  child: FlatButton(
                    child: Container(
                      margin: const EdgeInsets.fromLTRB(0, 0, 0, 30),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(1000.0),
                        child: Image.network(
                            'https://zenithmedicolegal.co.uk/wp-content/uploads/2017/11/team_2-350x450.jpg',
                            fit: BoxFit.cover,
                            width: 180,
                            height: 180),
                      ),
                    ),
                    onPressed: null,
                  ),
                ),
                TextField(
                  keyboardType: TextInputType.name,
                  controller: _first_name,
                  decoration: InputDecoration(
                      labelText: 'Ваше имя',
                      labelStyle: TextStyle(color: MyApp.Color_text),
                      fillColor: MyApp.Color_text),
                  style: TextStyle(color: MyApp.Color_text),
                ),
                TextField(
                  controller: _last_name,
                  keyboardType: TextInputType.name,
                  decoration: InputDecoration(
                      labelText: 'Ваша фамилия',
                      labelStyle: TextStyle(color: MyApp.Color_text),
                      fillColor: MyApp.Color_text),
                  style: TextStyle(color: MyApp.Color_text),
                ),
                DateTimePicker(
                  style: TextStyle(color: MyApp.Color_text),
                  type: DateTimePickerType.date,
                  dateMask: 'd.M.yyyy г.',
                  initialValue: DateTime.now().toString(),
                  firstDate: DateTime(1900),
                  lastDate: DateTime(2050),
                  dateLabelText: 'Дата рождения',
                  onChanged: (val) {
                    this.birthday = DateTime.parse(val);
                  },
                  /*onSaved: (val) {
                    birthday = DateTime.parse(val);
                  },*/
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
                      DropdownMenuItem(
                        value: "M",
                        child: Text(
                          "Мужской",
                        ),
                      ),
                      DropdownMenuItem(
                        value: "W",
                        child: Text(
                          "Женский",
                        ),
                      ),
                    ],
                    onChanged: (value) {
                      setState(() {
                        sex = value;
                      });
                    },
                    value: sex,
                    isExpanded: true,
                    disabledHint: Text("Единицы измерения"),
                  ),
                ),
              ],
            ),
          ),
          Container(
            margin: const EdgeInsets.symmetric(vertical: 0, horizontal: 20),
            child: RaisedButton(
                color: MyApp.Color_accent,
                textColor: MyApp.Color_text_button,
                padding: const EdgeInsets.symmetric(horizontal: 15.0),
                child: new Text(
                  'Далее',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(18.0)),
                onPressed: () {
                  if (_first_name.text.isEmpty) {
                    first_name = "";
                  } else {
                    first_name = _first_name.text;
                  }
                  if (_last_name.text.isEmpty) {
                    last_name = "";
                  } else {
                    last_name = _last_name.text;
                  }

                  MyApp.first_name = first_name;
                  write_storage('first_name', first_name);
                  MyApp.last_name = last_name;
                  write_storage('last_name', last_name);
                  MyApp.sex = sex;
                  write_storage('sex', sex);
                  avatar_url =
                      'https://zenithmedicolegal.co.uk/wp-content/uploads/2017/11/team_2-350x450.jpg';
                  MyApp.avatar_url = avatar_url;
                  write_storage('avatar_url', MyApp.avatar_url);

                  listIndex = 3;
                  setState(() {
                    list_page();
                  });
                }),
          ),
        ],
      );
    }

    if (listIndex == 3) {
      final TextEditingController _phone = new TextEditingController();
      return ListView(
        children: [
          Container(
            margin: EdgeInsets.fromLTRB(20, 40, 20, 0),
            padding: EdgeInsets.all(20.0),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              color: MyApp.Color_block,
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.fromLTRB(0, 0, 10, 0),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(1000.0),
                    child: Image.network('$avatar_url',
                        fit: BoxFit.cover, width: 75, height: 75),
                  ),
                ),
                Text(
                  '$first_name $last_name',
                  textAlign: TextAlign.left,
                  style: TextStyle(color: MyApp.Color_text, fontSize: 16),
                ),
              ],
            ),
          ),
          Container(
            margin: EdgeInsets.symmetric(horizontal: 20, vertical: 40),
            padding: EdgeInsets.all(20.0),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              color: MyApp.Color_block,
            ),
            child: Column(
              children: [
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
                      DropdownMenuItem(
                        value: "Украина",
                        child: Text(
                          "Украина",
                        ),
                      ),
                      DropdownMenuItem(
                        value: "Россия",
                        child: Text(
                          "Россия",
                        ),
                      ),
                    ],
                    onChanged: (value) {
                      setState(() {
                        country = value;
                      });
                    },
                    value: country,
                    isExpanded: true,
                    disabledHint: Text("Единицы измерения"),
                  ),
                ),
                TextField(
                  controller: _phone,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                      labelText: 'Мобильный телефон',
                      labelStyle: TextStyle(color: MyApp.Color_text),
                      fillColor: MyApp.Color_text),
                  style: TextStyle(color: MyApp.Color_text),
                ),
              ],
            ),
          ),
          Container(
            margin: const EdgeInsets.symmetric(vertical: 0, horizontal: 20),
            child: RaisedButton(
                color: MyApp.Color_accent,
                textColor: MyApp.Color_text_button,
                padding: const EdgeInsets.symmetric(horizontal: 15.0),
                child: new Text(
                  'Далее',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(18.0)),
                onPressed: () {
                  if (_phone.text.isEmpty) {
                    phone = "";
                  } else {
                    phone = _phone.text;
                  }

                  listIndex = 4;
                  setState(() {
                    list_page();
                  });
                }),
          ),
        ],
      );
    }

    if (listIndex == 4) {
      final TextEditingController _base_weight = new TextEditingController();
      return ListView(
        children: [
          Container(
            margin: EdgeInsets.fromLTRB(20, 40, 20, 0),
            padding: EdgeInsets.all(20.0),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              color: MyApp.Color_block,
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.fromLTRB(0, 0, 10, 0),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(1000.0),
                    child: Image.network('$avatar_url',
                        fit: BoxFit.cover, width: 75, height: 75),
                  ),
                ),
                Text(
                  '$first_name $last_name',
                  textAlign: TextAlign.left,
                  style: TextStyle(color: MyApp.Color_text, fontSize: 16),
                ),
              ],
            ),
          ),
          Container(
            margin: EdgeInsets.symmetric(horizontal: 20, vertical: 40),
            padding: EdgeInsets.all(20.0),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              color: MyApp.Color_block,
            ),
            child: Column(
              children: [
                TextField(
                  controller: _base_weight,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                      labelText: 'Введите Ваш вес',
                      labelStyle: TextStyle(color: MyApp.Color_text),
                      fillColor: MyApp.Color_text),
                  style: TextStyle(color: MyApp.Color_text),
                ),
              ],
            ),
          ),
          Container(
            margin: const EdgeInsets.symmetric(vertical: 0, horizontal: 20),
            child: RaisedButton(
                color: MyApp.Color_accent,
                textColor: MyApp.Color_text_button,
                padding: const EdgeInsets.symmetric(horizontal: 15.0),
                child: new Text(
                  'Далее',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(18.0)),
                onPressed: () {
                  if (_base_weight.text.isEmpty) {
                    base_weight = "";
                  } else {
                    base_weight = _base_weight.text;
                  }

                  listIndex = 5;
                  setState(() {
                    list_page();
                  });
                }),
          ),
        ],
      );
    }

    if (listIndex == 5) {
      return Container(
        margin: const EdgeInsets.symmetric(vertical: 30.0),
        padding: const EdgeInsets.symmetric(horizontal: 20.0),
        child: ListView(
          children: [
            Container(
              margin: const EdgeInsets.symmetric(vertical: 30.0),
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Icon(
                Icons.check,
                color: MyApp.Color_accent,
                size: 120,
              ),
            ),
            Text(
              'Ура!',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: MyApp.Color_accent,
                decoration: TextDecoration.none,
                fontFamily: 'Open Sans',
                fontSize: 32,
              ),
            ),
            Container(
              margin: const EdgeInsets.symmetric(vertical: 30.0),
              child: Text(
                'Спасибо за предоставленную информацию, она поможет нам сформировать более целостную картину о Вашем здоровье.\n\nЕсли какие-то из запрашиваемых данных Вы ввели некорректно, Вы всегда можете изменить их в разделе "Профиль"',
                textAlign: TextAlign.center,
                style: TextStyle(
                    color: MyApp.Color_text,
                    decoration: TextDecoration.none,
                    fontFamily: 'Open Sans',
                    fontSize: 16,
                    fontWeight: FontWeight.normal),
              ),
            ),
            Container(
              child: RaisedButton(
                  color: MyApp.Color_accent,
                  textColor: MyApp.Color_text_button,
                  padding: const EdgeInsets.symmetric(horizontal: 15.0),
                  child: new Text(
                    'Начать пользоваться приложением',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(18.0)),
                  onPressed: () async {
                    String token = await read_storage('token');
                    // print('test: ' +
                    //     birthday.toUtc().toIso8601String() +
                    //     "/" +
                    //     int.parse(base_weight).toString());

                    var data = userInfoToJson(new UserInfo(
                        firstName: first_name,
                        lastName: last_name,
                        birthday: DateTime.now(),
                        baseWeight: int.parse(base_weight),
                        country: country,
                        phone: phone,
                        sex: sex,
                        avatarUrl: avatar_url));
                    var getuser_info = await http.post(
                      MyApp.URL + '/user/info/insert',
                      headers: <String, String>{
                        'Content-Type': 'application/json; charset=UTF-8',
                        'user_token': token
                      },
                      body: data,
                    );
                    Map<String, dynamic> respons;
                    try {
                      respons = jsonDecode(getuser_info.body);
                    } catch (e) {
                      print('Error jsonDecode: ' + e.toString());
                    }
                    try {
                      if (getuser_info.statusCode == 200) {
                        Navigator.pushAndRemoveUntil(
                            context,
                            MaterialPageRoute(
                                builder: (context) => HomePage(0)),
                            ModalRoute.withName("/Home"));
                      }
                      if (getuser_info.statusCode > 299 &&
                          getuser_info.statusCode < 600) {
                        _showErrorDialog('Возникла ошибка', respons["error"]);
                      }
                    } catch (e) {
                      print('Error server' + e.toString());
                    }
                  }),
            ),
          ],
        ),
      );
    }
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
}
