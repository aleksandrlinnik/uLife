import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:u_life/models/food_diary.dart';
import 'package:u_life/models/search_widget.dart';

import '../main.dart';
import 'edit_diary_widget.dart';

Map<String, String> months = {
  '01': 'января',
  '02': 'февраля',
  '03': 'марта',
  '04': 'апреля',
  '05': 'мая',
  '06': 'июня',
  '07': 'июля',
  '08': 'августа',
  '09': 'сентября',
  '10': 'октября',
  '11': 'ноября',
  '12': 'декабря'
};

class Diary_Widget extends StatefulWidget {
  @override
  _Diary_WidgetState createState() => _Diary_WidgetState();
}

class _Diary_WidgetState extends State<Diary_Widget> {
  List<FoodDiary> foodDiary = new List<FoodDiary>();

  String formattedDateD;
  String formattedDateM;
  String formattedDateY;

  _Diary_WidgetState() {
    DateTime now = DateTime.now();
    this.formattedDateD = DateFormat('dd').format(now);
    this.formattedDateM = DateFormat('MM').format(now);
    formattedDateM = months[formattedDateM];
    this.formattedDateY = DateFormat('yyyy').format(now);
    var str =
        '[{"uuid":"dc96e8fa-3027-11eb-b41d-978a5786b26e","food_type":{"uuid":"c6a91cbc-3026-11eb-b41d-eb74779b88bf","name":"breakfast"},"value":{"uuid":"c768e164-2a77-11eb-8fa7-634c1c241190","user":{"uuid":"edf4a95e-28eb-11eb-86b1-23a49a225707","name":"ulife","user_info":{"uuid":"2494e960-28ec-11eb-86b1-5715fe76f81a","first_name":"ulife","last_name":"ulife","avatar_url":"http://default"},"creation_date":"2020-11-17T15:45:34Z","updated_date":"2020-11-17T15:45:34Z"},"title":"Гречка","verified":false,"content":{"kcal":343,"proteins":13.25,"fats":3.4,"mono":1.04,"poly":1.039,"saturated":0,"carbohydrates":71.5,"saccharide":0,"alimentary_fiber":0},"other":{"cellulose":10,"cholesterol":0,"alcohol":0,"water":0,"salt":0,"sodium":1},"minerals":{"Fe":0,"K":460,"Ca":0,"Mg":0,"Zn":0},"vitamins":{"A":0,"B":0,"B1":0,"B11":0,"B12":0,"B2":0,"B3":0,"B4":0,"B5":0,"B6":0,"B7":0,"C":0,"D":0,"E":0,"K":0},"serving_sizes":null,"is_helpful":false,"standard":100,"equivalent":"г.","creation_date":"2020-11-19T14:59:10Z","updated_date":"2020-11-19T15:06:38Z"},"creation_date":"2020-11-27T00:04:09Z"},';
    str +=
        '{"uuid":"dc96e8fa-3027-11eb-b41d-978a5786b26e","food_type":{"uuid":"c6a91cbc-3026-11eb-b41d-eb74779b88bf","name":"first_snacks"},"value":{"uuid":"c768e164-2a77-11eb-8fa7-634c1c241190","user":{"uuid":"edf4a95e-28eb-11eb-86b1-23a49a225707","name":"ulife","user_info":{"uuid":"2494e960-28ec-11eb-86b1-5715fe76f81a","first_name":"ulife","last_name":"ulife","avatar_url":"http://default"},"creation_date":"2020-11-17T15:45:34Z","updated_date":"2020-11-17T15:45:34Z"},"title":"Гречка","verified":false,"content":{"kcal":343,"proteins":13.25,"fats":3.4,"mono":1.04,"poly":1.039,"saturated":0,"carbohydrates":71.5,"saccharide":0,"alimentary_fiber":0},"other":{"cellulose":10,"cholesterol":0,"alcohol":0,"water":0,"salt":0,"sodium":1},"minerals":{"Fe":0,"K":460,"Ca":0,"Mg":0,"Zn":0},"vitamins":{"A":0,"B":0,"B1":0,"B11":0,"B12":0,"B2":0,"B3":0,"B4":0,"B5":0,"B6":0,"B7":0,"C":0,"D":0,"E":0,"K":0},"serving_sizes":null,"is_helpful":false,"standard":100,"equivalent":"г.","creation_date":"2020-11-19T14:59:10Z","updated_date":"2020-11-19T15:06:38Z"},"creation_date":"2020-11-27T00:04:09Z"},';
    str +=
        '{"uuid":"dc96e8fa-3027-11eb-b41d-978a5786b26e","food_type":{"uuid":"c6a91cbc-3026-11eb-b41d-eb74779b88bf","name":"breakfast"},"value":{"uuid":"c768e164-2a77-11eb-8fa7-634c1c241190","user":{"uuid":"edf4a95e-28eb-11eb-86b1-23a49a225707","name":"ulife","user_info":{"uuid":"2494e960-28ec-11eb-86b1-5715fe76f81a","first_name":"ulife","last_name":"ulife","avatar_url":"http://default"},"creation_date":"2020-11-17T15:45:34Z","updated_date":"2020-11-17T15:45:34Z"},"title":"Гречка","verified":false,"content":{"kcal":343,"proteins":13.25,"fats":3.4,"mono":1.04,"poly":1.039,"saturated":0,"carbohydrates":71.5,"saccharide":0,"alimentary_fiber":0},"other":{"cellulose":10,"cholesterol":0,"alcohol":0,"water":0,"salt":0,"sodium":1},"minerals":{"Fe":0,"K":460,"Ca":0,"Mg":0,"Zn":0},"vitamins":{"A":0,"B":0,"B1":0,"B11":0,"B12":0,"B2":0,"B3":0,"B4":0,"B5":0,"B6":0,"B7":0,"C":0,"D":0,"E":0,"K":0},"serving_sizes":null,"is_helpful":false,"standard":100,"equivalent":"г.","creation_date":"2020-11-19T14:59:10Z","updated_date":"2020-11-19T15:06:38Z"},"creation_date":"2020-11-27T00:04:09Z"},';
    str +=
        '{"uuid":"dc96e8fa-3027-11eb-b41d-978a5786b26e","food_type":{"uuid":"c6a91cbc-3026-11eb-b41d-eb74779b88bf","name":"lunch"},"value":{"uuid":"c768e164-2a77-11eb-8fa7-634c1c241190","user":{"uuid":"edf4a95e-28eb-11eb-86b1-23a49a225707","name":"ulife","user_info":{"uuid":"2494e960-28ec-11eb-86b1-5715fe76f81a","first_name":"ulife","last_name":"ulife","avatar_url":"http://default"},"creation_date":"2020-11-17T15:45:34Z","updated_date":"2020-11-17T15:45:34Z"},"title":"Гречка","verified":false,"content":{"kcal":343,"proteins":13.25,"fats":3.4,"mono":1.04,"poly":1.039,"saturated":0,"carbohydrates":71.5,"saccharide":0,"alimentary_fiber":0},"other":{"cellulose":10,"cholesterol":0,"alcohol":0,"water":0,"salt":0,"sodium":1},"minerals":{"Fe":0,"K":460,"Ca":0,"Mg":0,"Zn":0},"vitamins":{"A":0,"B":0,"B1":0,"B11":0,"B12":0,"B2":0,"B3":0,"B4":0,"B5":0,"B6":0,"B7":0,"C":0,"D":0,"E":0,"K":0},"serving_sizes":null,"is_helpful":false,"standard":100,"equivalent":"г.","creation_date":"2020-11-19T14:59:10Z","updated_date":"2020-11-19T15:06:38Z"},"creation_date":"2020-11-27T00:04:09Z"},';
    str +=
        '{"uuid":"dc96e8fa-3027-11eb-b41d-978a5786b26e","food_type":{"uuid":"c6a91cbc-3026-11eb-b41d-eb74779b88bf","name":"second_snacks"},"value":{"uuid":"c768e164-2a77-11eb-8fa7-634c1c241190","user":{"uuid":"edf4a95e-28eb-11eb-86b1-23a49a225707","name":"ulife","user_info":{"uuid":"2494e960-28ec-11eb-86b1-5715fe76f81a","first_name":"ulife","last_name":"ulife","avatar_url":"http://default"},"creation_date":"2020-11-17T15:45:34Z","updated_date":"2020-11-17T15:45:34Z"},"title":"Гречка","verified":false,"content":{"kcal":343,"proteins":13.25,"fats":3.4,"mono":1.04,"poly":1.039,"saturated":0,"carbohydrates":71.5,"saccharide":0,"alimentary_fiber":0},"other":{"cellulose":10,"cholesterol":0,"alcohol":0,"water":0,"salt":0,"sodium":1},"minerals":{"Fe":0,"K":460,"Ca":0,"Mg":0,"Zn":0},"vitamins":{"A":0,"B":0,"B1":0,"B11":0,"B12":0,"B2":0,"B3":0,"B4":0,"B5":0,"B6":0,"B7":0,"C":0,"D":0,"E":0,"K":0},"serving_sizes":null,"is_helpful":false,"standard":100,"equivalent":"г.","creation_date":"2020-11-19T14:59:10Z","updated_date":"2020-11-19T15:06:38Z"},"creation_date":"2020-11-27T00:04:09Z"},';
    str +=
        '{"uuid":"dc96e8fa-3027-11eb-b41d-978a5786b26e","food_type":{"uuid":"c6a91cbc-3026-11eb-b41d-eb74779b88bf","name":"dinner"},"value":{"uuid":"c768e164-2a77-11eb-8fa7-634c1c241190","user":{"uuid":"edf4a95e-28eb-11eb-86b1-23a49a225707","name":"ulife","user_info":{"uuid":"2494e960-28ec-11eb-86b1-5715fe76f81a","first_name":"ulife","last_name":"ulife","avatar_url":"http://default"},"creation_date":"2020-11-17T15:45:34Z","updated_date":"2020-11-17T15:45:34Z"},"title":"Гречка","verified":false,"content":{"kcal":343,"proteins":13.25,"fats":3.4,"mono":1.04,"poly":1.039,"saturated":0,"carbohydrates":71.5,"saccharide":0,"alimentary_fiber":0},"other":{"cellulose":10,"cholesterol":0,"alcohol":0,"water":0,"salt":0,"sodium":1},"minerals":{"Fe":0,"K":460,"Ca":0,"Mg":0,"Zn":0},"vitamins":{"A":0,"B":0,"B1":0,"B11":0,"B12":0,"B2":0,"B3":0,"B4":0,"B5":0,"B6":0,"B7":0,"C":0,"D":0,"E":0,"K":0},"serving_sizes":null,"is_helpful":false,"standard":100,"equivalent":"г.","creation_date":"2020-11-19T14:59:10Z","updated_date":"2020-11-19T15:06:38Z"},"creation_date":"2020-11-27T00:04:09Z"},';
    str +=
        '{"uuid":"dc96e8fa-3027-11eb-b41d-978a5786b26e","food_type":{"uuid":"c6a91cbc-3026-11eb-b41d-eb74779b88bf","name":"additives"},"value":{"uuid":"c768e164-2a77-11eb-8fa7-634c1c241190","user":{"uuid":"edf4a95e-28eb-11eb-86b1-23a49a225707","name":"ulife","user_info":{"uuid":"2494e960-28ec-11eb-86b1-5715fe76f81a","first_name":"ulife","last_name":"ulife","avatar_url":"http://default"},"creation_date":"2020-11-17T15:45:34Z","updated_date":"2020-11-17T15:45:34Z"},"title":"Гречка","verified":false,"content":{"kcal":343,"proteins":13.25,"fats":3.4,"mono":1.04,"poly":1.039,"saturated":0,"carbohydrates":71.5,"saccharide":0,"alimentary_fiber":0},"other":{"cellulose":10,"cholesterol":0,"alcohol":0,"water":0,"salt":0,"sodium":1},"minerals":{"Fe":0,"K":460,"Ca":0,"Mg":0,"Zn":0},"vitamins":{"A":0,"B":0,"B1":0,"B11":0,"B12":0,"B2":0,"B3":0,"B4":0,"B5":0,"B6":0,"B7":0,"C":0,"D":0,"E":0,"K":0},"serving_sizes":null,"is_helpful":false,"standard":100,"equivalent":"г.","creation_date":"2020-11-19T14:59:10Z","updated_date":"2020-11-19T15:06:38Z"},"creation_date":"2020-11-27T00:04:09Z"}]';
    this.foodDiary = foodsDiaryFromJson(str);
  }

  var size;
  var breakfast = MyApp.size_list;
  var lunch = MyApp.size_list;
  var supper = MyApp.size_list;
  var snack1 = MyApp.size_list;
  var snack2 = MyApp.size_list;
  var additives = MyApp.size_list;
  double water = 0;

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        _viewData(),
        _viewFoodAllInfo(),
        _viewFood(),
        _viewWater(),
        _viewSleep(),
        _viewWeight(),
        _viewResults(),
        FlatButton(
          child: Text('Управление элементами главного экрана',
              style: TextStyle(color: MyApp.Color_text60)),
          onPressed: () {
            Navigator.push(
                context, MaterialPageRoute(builder: (context) => EditDiary()));
          },
        ),
      ],
    );
  }

  _viewData() {
    if (MyApp.viewData == 1 || MyApp.viewData == null) {
      return Container(
        margin: EdgeInsets.all(10.0),
        padding: EdgeInsets.all(20.0),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color: MyApp.Color_block,
        ),
        child: Row(
          children: [
            Expanded(
              flex: 1,
              child: FlatButton(
                  child: Icon(
                    Icons.chevron_left,
                    color: MyApp.Color_text,
                  ),
                  padding: const EdgeInsets.all(0),
                  onPressed: () {
                    _showErrorDialog('ОЙ...',
                        'К сожалению эта функция еще недоступна. Мы делаем всё, что бы она появилась в близжайшее время.');
                  }),
            ),
            Expanded(
              flex: 5,
              child: Text(
                '$formattedDateD $formattedDateM $formattedDateY г.',
                style: TextStyle(
                    color: MyApp.Color_text, fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
            ),
            Expanded(
              flex: 1,
              child: FlatButton(
                  child: Icon(
                    Icons.chevron_right,
                    color: MyApp.Color_text,
                  ),
                  padding: const EdgeInsets.all(0),
                  onPressed: () {
                    _showErrorDialog('ОЙ...',
                        'К сожалению эта функция еще недоступна. Мы делаем всё, что бы она появилась в близжайшее время.');
                  }),
            ),
          ],
        ),
      );
    } else {
      return Container();
    }
  }

  _viewFoodAllInfo() {
    if (MyApp.viewFoodAllInfo == 1 || MyApp.viewFoodAllInfo == null) {
      return Container(
          margin: EdgeInsets.all(10.0),
          padding: EdgeInsets.all(20.0),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            color: MyApp.Color_block,
          ),
          child: Column(
            children: [
              Container(
                width: 200,
                height: 200,
                margin: const EdgeInsets.fromLTRB(0, 0, 0, 30),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10000),
                  color: MyApp.Color_block,
                  border: Border.all(color: MyApp.Color_accent, width: 7.0),
                ),
                child: Center(
                  child: Text(
                    '1500\nКАЛОРИЙ ОСТАЛОСЬ',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: MyApp.Color_text,
                      fontSize: 21,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              Column(
                children: [
                  Row(
                    children: [
                      Expanded(
                        flex: 2,
                        child: Text(
                          'ОСТАЛОСЬ\nБЕЛКОВ',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: MyApp.Color_text,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      Expanded(
                        flex: 2,
                        child: Text(
                          'ОСТАЛОСЬ\nЖИРОВ',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: MyApp.Color_text,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      Expanded(
                        flex: 2,
                        child: Text(
                          'ОСТАЛОСЬ\nУГЛЕВОДОВ',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: MyApp.Color_text,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Expanded(
                        flex: 2,
                        child: Text(
                          '-',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: MyApp.Color_accent,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      Expanded(
                        flex: 2,
                        child: Text(
                          '-',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: MyApp.Color_accent,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      Expanded(
                        flex: 2,
                        child: Text(
                          '-',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: MyApp.Color_accent,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Expanded(
                        flex: 2,
                        child: Text(
                          '20 гр.',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: MyApp.Color_text,
                            fontSize: 16,
                          ),
                        ),
                      ),
                      Expanded(
                        flex: 2,
                        child: Text(
                          '10 гр.',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: MyApp.Color_text,
                            fontSize: 16,
                          ),
                        ),
                      ),
                      Expanded(
                        flex: 2,
                        child: Text(
                          '50 гр.',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: MyApp.Color_text,
                            fontSize: 16,
                          ),
                        ),
                      ),
                    ],
                  )
                ],
              ),
            ],
          ));
    } else {
      return Container();
    }
  }

  _viewFood() {
    if (MyApp.viewFood == 1 || MyApp.viewFood == null) {
      return Container(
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
                  Container(
                    margin: const EdgeInsets.fromLTRB(0, 0, 10, 0),
                    child: Icon(
                      Icons.fastfood,
                      color: MyApp.Color_accent,
                    ),
                  ),
                  Text(
                    'Еда',
                    style: TextStyle(
                        fontSize: 21,
                        color: MyApp.Color_text,
                        fontWeight: FontWeight.bold),
                  )
                ],
              ),
              //начало описание таблицы
              Container(
                padding: const EdgeInsets.symmetric(vertical: 10.0),
                decoration: BoxDecoration(
                  border: Border(
                      bottom:
                          BorderSide(color: MyApp.Color_text60, width: 1.0)),
                ),
                child: Row(
                  children: [
                    Expanded(
                      flex: 1,
                      child: Text(
                        'Кол-во',
                        textAlign: TextAlign.center,
                        style:
                            TextStyle(fontSize: 12, color: MyApp.Color_text60),
                      ),
                    ),
                    Expanded(
                      flex: 1,
                      child: Text(
                        'Белки',
                        textAlign: TextAlign.center,
                        style:
                            TextStyle(fontSize: 12, color: MyApp.Color_text60),
                      ),
                    ),
                    Expanded(
                      flex: 1,
                      child: Text(
                        'Жиры',
                        textAlign: TextAlign.center,
                        style:
                            TextStyle(fontSize: 12, color: MyApp.Color_text60),
                      ),
                    ),
                    Expanded(
                      flex: 1,
                      child: Text(
                        'Углеводы',
                        textAlign: TextAlign.center,
                        style:
                            TextStyle(fontSize: 12, color: MyApp.Color_text60),
                      ),
                    ),
                    Expanded(
                      flex: 1,
                      child: Text(
                        'ККалл',
                        textAlign: TextAlign.center,
                        style:
                            TextStyle(fontSize: 12, color: MyApp.Color_text60),
                      ),
                    ),
                  ],
                ),
              ),
              //Конец описания таблицы
              //Начало завтрака
              Container(
                  margin: const EdgeInsets.fromLTRB(0, 20, 0, 0),
                  decoration: BoxDecoration(
                    border: Border(
                        bottom:
                            BorderSide(color: MyApp.Color_text, width: 2.0)),
                  ),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Expanded(
                            flex: 4,
                            child: FlatButton(
                              padding: const EdgeInsets.all(0),
                              child: Container(
                                width: double.infinity,
                                child: Row(
                                  children: [
                                    Icon(
                                      Icons.expand_more,
                                      color: MyApp.Color_text,
                                    ),
                                    Text(
                                      'Завтрак (с 8:00)',
                                      textAlign: TextAlign.left,
                                      style: TextStyle(
                                          fontSize: 16,
                                          color: MyApp.Color_text,
                                          fontWeight: FontWeight.bold),
                                    ),
                                  ],
                                ),
                              ),
                              onPressed: () {
                                setState(() {
                                  if (breakfast == "max") {
                                    breakfast = "min";
                                  } else {
                                    breakfast = "max";
                                  }
                                });
                              },
                            ),
                          ),
                          Expanded(
                            flex: 2,
                            child: RaisedButton(
                                color: MyApp.Color_accent,
                                textColor: MyApp.Color_text_button,
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 15.0),
                                child: Text(
                                  'Добавить',
                                  style: TextStyle(fontWeight: FontWeight.bold),
                                ),
                                shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(18.0)),
                                onPressed: () {
                                  Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                          builder: (context) => Search()));
                                }),
                          )
                        ],
                      ),
                      Container(
                        padding: const EdgeInsets.fromLTRB(0, 10, 0, 10),
                        decoration: BoxDecoration(
                          border: Border(
                              top: BorderSide(
                                  color: MyApp.Color_text, width: 1.0)),
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              flex: 1,
                              child: Text(
                                '8 ед.',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 12,
                                  color: MyApp.Color_text,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            Expanded(
                              flex: 1,
                              child: Text(
                                '2.7',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 12,
                                  color: MyApp.Color_text,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            Expanded(
                              flex: 1,
                              child: Text(
                                '0.1',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 12,
                                  color: MyApp.Color_text,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            Expanded(
                              flex: 1,
                              child: Text(
                                '2.1',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 12,
                                  color: MyApp.Color_text,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            Expanded(
                              flex: 1,
                              child: Text(
                                '36',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 12,
                                  color: MyApp.Color_text,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  )),
              ListView.builder(
                  shrinkWrap: true,
                  itemCount: this.foodDiary?.length ?? 0,
                  physics: NeverScrollableScrollPhysics(),
                  itemBuilder: (BuildContext context, int index) {
                    if (this.foodDiary[index].foodType.name == "breakfast") {
                      return printDiaryFood(this.foodDiary[index], breakfast);
                    }
                    return Container();
                  }),
              //Конец завтрака
              //Начало перекуса 1
              Container(
                  margin: const EdgeInsets.fromLTRB(0, 20, 0, 0),
                  decoration: BoxDecoration(
                    border: Border(
                        bottom:
                            BorderSide(color: MyApp.Color_text, width: 2.0)),
                  ),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Expanded(
                            flex: 4,
                            child: FlatButton(
                              padding: const EdgeInsets.all(0),
                              child: Container(
                                width: double.infinity,
                                child: Row(
                                  children: [
                                    Icon(
                                      Icons.expand_more,
                                      color: MyApp.Color_text,
                                    ),
                                    Text(
                                      'Первый перекус (с 10:30)',
                                      textAlign: TextAlign.left,
                                      style: TextStyle(
                                          fontSize: 16,
                                          color: MyApp.Color_text,
                                          fontWeight: FontWeight.bold),
                                    ),
                                  ],
                                ),
                              ),
                              onPressed: () {
                                setState(() {
                                  if (snack1 == "max") {
                                    snack1 = "min";
                                  } else {
                                    snack1 = "max";
                                  }
                                });
                              },
                            ),
                          ),
                          Expanded(
                            flex: 2,
                            child: RaisedButton(
                                color: MyApp.Color_accent,
                                textColor: MyApp.Color_text_button,
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 15.0),
                                child: Text(
                                  'Добавить',
                                  style: TextStyle(fontWeight: FontWeight.bold),
                                ),
                                shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(18.0)),
                                onPressed: () {
                                  Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                          builder: (context) => Search()));
                                }),
                          )
                        ],
                      ),
                      Container(
                        padding: const EdgeInsets.fromLTRB(0, 10, 0, 10),
                        decoration: BoxDecoration(
                          border: Border(
                              top: BorderSide(
                                  color: MyApp.Color_text, width: 1.0)),
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              flex: 1,
                              child: Text(
                                '1 ед.',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 12,
                                  color: MyApp.Color_text,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            Expanded(
                              flex: 1,
                              child: Text(
                                '2.7',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 12,
                                  color: MyApp.Color_text,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            Expanded(
                              flex: 1,
                              child: Text(
                                '0.1',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 12,
                                  color: MyApp.Color_text,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            Expanded(
                              flex: 1,
                              child: Text(
                                '2.1',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 12,
                                  color: MyApp.Color_text,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            Expanded(
                              flex: 1,
                              child: Text(
                                '36',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 12,
                                  color: MyApp.Color_text,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  )),
              ListView.builder(
                  shrinkWrap: true,
                  itemCount: this.foodDiary?.length ?? 0,
                  physics: NeverScrollableScrollPhysics(),
                  itemBuilder: (BuildContext context, int index) {
                    if (this.foodDiary[index].foodType.name == "first_snacks") {
                      return printDiaryFood(this.foodDiary[index], snack1);
                    }
                    return Container();
                  }),
              // food(snack1),
              //Конец перекуса 1
              //Начало обеда
              Container(
                  margin: const EdgeInsets.fromLTRB(0, 20, 0, 0),
                  decoration: BoxDecoration(
                    border: Border(
                        bottom:
                            BorderSide(color: MyApp.Color_text, width: 2.0)),
                  ),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Expanded(
                            flex: 4,
                            child: FlatButton(
                              padding: const EdgeInsets.all(0),
                              child: Container(
                                width: double.infinity,
                                child: Row(
                                  children: [
                                    Icon(
                                      Icons.expand_more,
                                      color: MyApp.Color_text,
                                    ),
                                    Text(
                                      'Обед (с 13:00)',
                                      textAlign: TextAlign.left,
                                      style: TextStyle(
                                          fontSize: 16,
                                          color: MyApp.Color_text,
                                          fontWeight: FontWeight.bold),
                                    ),
                                  ],
                                ),
                              ),
                              onPressed: () {
                                setState(() {
                                  if (lunch == "max") {
                                    lunch = "min";
                                  } else {
                                    lunch = "max";
                                  }
                                });
                              },
                            ),
                          ),
                          Expanded(
                            flex: 2,
                            child: RaisedButton(
                                color: MyApp.Color_accent,
                                textColor: MyApp.Color_text_button,
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 15.0),
                                child: Text(
                                  'Добавить',
                                  style: TextStyle(fontWeight: FontWeight.bold),
                                ),
                                shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(18.0)),
                                onPressed: () {
                                  Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                          builder: (context) => Search()));
                                }),
                          )
                        ],
                      ),
                      Container(
                        padding: const EdgeInsets.fromLTRB(0, 10, 0, 10),
                        decoration: BoxDecoration(
                          border: Border(
                              top: BorderSide(
                                  color: MyApp.Color_text, width: 1.0)),
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              flex: 1,
                              child: Text(
                                '6 ед.',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 12,
                                  color: MyApp.Color_text,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            Expanded(
                              flex: 1,
                              child: Text(
                                '2.7',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 12,
                                  color: MyApp.Color_text,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            Expanded(
                              flex: 1,
                              child: Text(
                                '0.1',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 12,
                                  color: MyApp.Color_text,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            Expanded(
                              flex: 1,
                              child: Text(
                                '2.1',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 12,
                                  color: MyApp.Color_text,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            Expanded(
                              flex: 1,
                              child: Text(
                                '36',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 12,
                                  color: MyApp.Color_text,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  )),
              ListView.builder(
                  shrinkWrap: true,
                  itemCount: this.foodDiary?.length ?? 0,
                  physics: NeverScrollableScrollPhysics(),
                  itemBuilder: (BuildContext context, int index) {
                    if (this.foodDiary[index].foodType.name == "lunch") {
                      return printDiaryFood(this.foodDiary[index], lunch);
                    }
                    return Container();
                  }),
              // //Конец обеда
              //Начало перекуса 2
              Container(
                  margin: const EdgeInsets.fromLTRB(0, 20, 0, 0),
                  decoration: BoxDecoration(
                    border: Border(
                        bottom:
                            BorderSide(color: MyApp.Color_text, width: 2.0)),
                  ),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Expanded(
                            flex: 4,
                            child: FlatButton(
                              padding: const EdgeInsets.all(0),
                              child: Container(
                                width: double.infinity,
                                child: Row(
                                  children: [
                                    Icon(
                                      Icons.expand_more,
                                      color: MyApp.Color_text,
                                    ),
                                    Text(
                                      'Второй перекус (с 15:30)',
                                      textAlign: TextAlign.left,
                                      style: TextStyle(
                                          fontSize: 16,
                                          color: MyApp.Color_text,
                                          fontWeight: FontWeight.bold),
                                    ),
                                  ],
                                ),
                              ),
                              onPressed: () {
                                setState(() {
                                  if (snack2 == "max") {
                                    snack2 = "min";
                                  } else {
                                    snack2 = "max";
                                  }
                                });
                              },
                            ),
                          ),
                          Expanded(
                            flex: 2,
                            child: RaisedButton(
                                color: MyApp.Color_accent,
                                textColor: MyApp.Color_text_button,
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 15.0),
                                child: Text(
                                  'Добавить',
                                  style: TextStyle(fontWeight: FontWeight.bold),
                                ),
                                shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(18.0)),
                                onPressed: () {
                                  Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                          builder: (context) => Search()));
                                }),
                          )
                        ],
                      ),
                      Container(
                        padding: const EdgeInsets.fromLTRB(0, 10, 0, 10),
                        decoration: BoxDecoration(
                          border: Border(
                              top: BorderSide(
                                  color: MyApp.Color_text, width: 1.0)),
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              flex: 1,
                              child: Text(
                                '1 ед.',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 12,
                                  color: MyApp.Color_text,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            Expanded(
                              flex: 1,
                              child: Text(
                                '2.7',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 12,
                                  color: MyApp.Color_text,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            Expanded(
                              flex: 1,
                              child: Text(
                                '0.1',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 12,
                                  color: MyApp.Color_text,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            Expanded(
                              flex: 1,
                              child: Text(
                                '2.1',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 12,
                                  color: MyApp.Color_text,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            Expanded(
                              flex: 1,
                              child: Text(
                                '36',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 12,
                                  color: MyApp.Color_text,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  )),
              ListView.builder(
                  shrinkWrap: true,
                  itemCount: this.foodDiary?.length ?? 0,
                  physics: NeverScrollableScrollPhysics(),
                  itemBuilder: (BuildContext context, int index) {
                    if (this.foodDiary[index].foodType.name ==
                        "second_snacks") {
                      return printDiaryFood(this.foodDiary[index], snack2);
                    }
                    return Container();
                  }),
              // food(snack2),
              //Конец перекуса 2
              //Начало ужина
              Container(
                  margin: const EdgeInsets.fromLTRB(0, 20, 0, 0),
                  decoration: BoxDecoration(
                    border: Border(
                        bottom:
                            BorderSide(color: MyApp.Color_text, width: 2.0)),
                  ),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Expanded(
                            flex: 4,
                            child: FlatButton(
                              padding: const EdgeInsets.all(0),
                              child: Container(
                                width: double.infinity,
                                child: Row(
                                  children: [
                                    Icon(
                                      Icons.expand_more,
                                      color: MyApp.Color_text,
                                    ),
                                    Text(
                                      'Ужин (с 18:00)',
                                      textAlign: TextAlign.left,
                                      style: TextStyle(
                                          fontSize: 16,
                                          color: MyApp.Color_text,
                                          fontWeight: FontWeight.bold),
                                    ),
                                  ],
                                ),
                              ),
                              onPressed: () {
                                setState(() {
                                  if (supper == "max") {
                                    supper = "min";
                                  } else {
                                    supper = "max";
                                  }
                                });
                              },
                            ),
                          ),
                          Expanded(
                            flex: 2,
                            child: RaisedButton(
                                color: MyApp.Color_accent,
                                textColor: MyApp.Color_text_button,
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 15.0),
                                child: Text(
                                  'Добавить',
                                  style: TextStyle(fontWeight: FontWeight.bold),
                                ),
                                shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(18.0)),
                                onPressed: () {
                                  Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                          builder: (context) => Search()));
                                }),
                          )
                        ],
                      ),
                      Container(
                        padding: const EdgeInsets.fromLTRB(0, 10, 0, 10),
                        decoration: BoxDecoration(
                          border: Border(
                              top: BorderSide(
                                  color: MyApp.Color_text, width: 1.0)),
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              flex: 1,
                              child: Text(
                                '4 ед.',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 12,
                                  color: MyApp.Color_text,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            Expanded(
                              flex: 1,
                              child: Text(
                                '2.7',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 12,
                                  color: MyApp.Color_text,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            Expanded(
                              flex: 1,
                              child: Text(
                                '0.1',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 12,
                                  color: MyApp.Color_text,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            Expanded(
                              flex: 1,
                              child: Text(
                                '2.1',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 12,
                                  color: MyApp.Color_text,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            Expanded(
                              flex: 1,
                              child: Text(
                                '36',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 12,
                                  color: MyApp.Color_text,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  )),
              ListView.builder(
                  shrinkWrap: true,
                  itemCount: this.foodDiary?.length ?? 0,
                  physics: NeverScrollableScrollPhysics(),
                  itemBuilder: (BuildContext context, int index) {
                    if (this.foodDiary[index].foodType.name == "dinner") {
                      return printDiaryFood(this.foodDiary[index], supper);
                    }
                    return Container();
                  }),
              // //за день
              // food(supper),
              // food(supper),
              // food(supper),
              // food(supper),
              //Конец ужина
              //Начало перекуса 1
              Container(
                  margin: const EdgeInsets.fromLTRB(0, 20, 0, 0),
                  decoration: BoxDecoration(
                    border: Border(
                        bottom:
                            BorderSide(color: MyApp.Color_text, width: 2.0)),
                  ),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Expanded(
                            flex: 4,
                            child: FlatButton(
                              padding: const EdgeInsets.all(0),
                              child: Container(
                                width: double.infinity,
                                child: Row(
                                  children: [
                                    Icon(
                                      Icons.expand_more,
                                      color: MyApp.Color_text,
                                    ),
                                    Text(
                                      'Пищевые добавки',
                                      textAlign: TextAlign.left,
                                      style: TextStyle(
                                          fontSize: 16,
                                          color: MyApp.Color_text,
                                          fontWeight: FontWeight.bold),
                                    ),
                                  ],
                                ),
                              ),
                              onPressed: () {
                                setState(() {
                                  if (additives == "max") {
                                    additives = "min";
                                  } else {
                                    additives = "max";
                                  }
                                });
                              },
                            ),
                          ),
                          Expanded(
                            flex: 2,
                            child: RaisedButton(
                                color: MyApp.Color_accent,
                                textColor: MyApp.Color_text_button,
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 15.0),
                                child: Text(
                                  'Добавить',
                                  style: TextStyle(fontWeight: FontWeight.bold),
                                ),
                                shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(18.0)),
                                onPressed: () {
                                  Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                          builder: (context) => Search()));
                                }),
                          )
                        ],
                      ),
                      Container(
                        padding: const EdgeInsets.fromLTRB(0, 10, 0, 10),
                        decoration: BoxDecoration(
                          border: Border(
                              top: BorderSide(
                                  color: MyApp.Color_text, width: 1.0)),
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              flex: 1,
                              child: Text(
                                '1 ед.',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 12,
                                  color: MyApp.Color_text,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            /*Expanded(
                              flex: 1,
                              child: Text(
                                '2.7',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 12,
                                  color: MyApp.Color_text,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            Expanded(
                              flex: 1,
                              child: Text(
                                '0.1',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 12,
                                  color: MyApp.Color_text,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            Expanded(
                              flex: 1,
                              child: Text(
                                '2.1',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 12,
                                  color: MyApp.Color_text,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            Expanded(
                              flex: 1,
                              child: Text(
                                '36',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 12,
                                  color: MyApp.Color_text,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),*/
                          ],
                        ),
                      ),
                    ],
                  )),
              ListView.builder(
                  shrinkWrap: true,
                  itemCount: this.foodDiary?.length ?? 0,
                  physics: NeverScrollableScrollPhysics(),
                  itemBuilder: (BuildContext context, int index) {
                    if (this.foodDiary[index].foodType.name == "additives") {
                      return printDiaryFood(this.foodDiary[index], additives);
                    }
                    return Container();
                  }),
            ],
          ));
    } else {
      return Container();
    }
  }

  _viewWater() {
    if (MyApp.viewWater == 1 || MyApp.viewWater == null) {
      return Container(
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
                  Container(
                    margin: const EdgeInsets.fromLTRB(0, 0, 10, 0),
                    child: Icon(
                      Icons.free_breakfast,
                      color: MyApp.Color_accent,
                    ),
                  ),
                  Text(
                    'Вода',
                    style: TextStyle(
                        fontSize: 21,
                        color: MyApp.Color_text,
                        fontWeight: FontWeight.bold),
                  )
                ],
              ),
              Container(
                margin: const EdgeInsets.fromLTRB(0, 10, 0, 0),
                child: Row(
                  children: [
                    Expanded(
                      flex: 3,
                      child: Text(
                        '$water л.',
                        style: TextStyle(fontSize: 18, color: MyApp.Color_text),
                      ),
                    ),
                    Expanded(
                      flex: 1,
                      child: Container(
                        margin: const EdgeInsets.symmetric(horizontal: 5),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(100),
                          color: MyApp.Color_accent,
                        ),
                        child: FlatButton(
                          child: Icon(
                            Icons.remove,
                            color: MyApp.Color_text_button,
                          ),
                          onPressed: () {
                            setState(() {
                              if (water <= 0) {
                                _showErrorDialog('Внимание',
                                    'Минимальное допустимое значение 0 литров за день.');
                              } else {
                                water -= 0.250;
                              }
                            });
                          },
                        ),
                      ),
                    ),
                    Expanded(
                      flex: 1,
                      child: Container(
                        margin: const EdgeInsets.symmetric(horizontal: 5),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(100),
                          color: MyApp.Color_accent,
                        ),
                        child: FlatButton(
                          child: Icon(
                            Icons.add,
                            color: MyApp.Color_text_button,
                          ),
                          onPressed: () {
                            setState(() {
                              water += 0.250;
                            });
                          },
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ));
    } else {
      return Container();
    }
  }

  _viewSleep() {
    if (MyApp.viewSleep == 1 || MyApp.viewSleep == null) {
      return Container(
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
                  Container(
                    margin: const EdgeInsets.fromLTRB(0, 0, 10, 0),
                    child: Icon(
                      Icons.airline_seat_individual_suite,
                      color: MyApp.Color_accent,
                    ),
                  ),
                  Text(
                    'Сон',
                    style: TextStyle(
                        fontSize: 21,
                        color: MyApp.Color_text,
                        fontWeight: FontWeight.bold),
                  )
                ],
              ),
              Container(
                margin: const EdgeInsets.fromLTRB(0, 10, 0, 0),
                child: Row(
                  children: [
                    Expanded(
                      flex: 2,
                      child: Text(
                        'Как спалось?',
                        style: TextStyle(fontSize: 18, color: MyApp.Color_text),
                      ),
                    ),
                    Expanded(
                      flex: 1,
                      child: Container(
                        //margin: const EdgeInsets.symmetric(horizontal: 5),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(100),
                          color: MyApp.Color_accent,
                        ),
                        child: FlatButton(
                          child: Text(
                            'Записать',
                            textAlign: TextAlign.center,
                            style: TextStyle(color: MyApp.Color_text_button),
                          ),
                          onPressed: () {
                            _showErrorDialog('ОЙ...',
                                'К сожалению эта функция еще недоступна. Мы делаем всё, что бы она появилась в близжайшее время.');
                          },
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ));
    } else {
      return Container();
    }
  }

  _viewWeight() {
    if (MyApp.viewWeight == 1 || MyApp.viewWeight == null) {
      return Container(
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
                  Container(
                    margin: const EdgeInsets.fromLTRB(0, 0, 10, 0),
                    child: Icon(
                      Icons.fitness_center,
                      color: MyApp.Color_accent,
                    ),
                  ),
                  Text(
                    'Вес',
                    style: TextStyle(
                        fontSize: 21,
                        color: MyApp.Color_text,
                        fontWeight: FontWeight.bold),
                  )
                ],
              ),
              Container(
                margin: const EdgeInsets.fromLTRB(0, 10, 0, 0),
                child: Row(
                  children: [
                    Expanded(
                      flex: 2,
                      child: Text(
                        '-- кг',
                        style: TextStyle(fontSize: 18, color: MyApp.Color_text),
                      ),
                    ),
                    Expanded(
                      flex: 1,
                      child: Container(
                        //margin: const EdgeInsets.symmetric(horizontal: 5),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(100),
                          color: MyApp.Color_accent,
                        ),
                        child: FlatButton(
                          child: Text(
                            'Записать',
                            textAlign: TextAlign.center,
                            style: TextStyle(color: MyApp.Color_text_button),
                          ),
                          onPressed: () {
                            _showErrorDialog('ОЙ...',
                                'К сожалению эта функция еще недоступна. Мы делаем всё, что бы она появилась в близжайшее время.');
                          },
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ));
    } else {
      return Container();
    }
  }

  _viewResults() {
    if (MyApp.viewResults == 1 || MyApp.viewResults == null) {
      return Container(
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
                  Container(
                    margin: const EdgeInsets.fromLTRB(0, 0, 10, 0),
                    child: Icon(
                      Icons.donut_small,
                      color: MyApp.Color_accent,
                    ),
                  ),
                  Text(
                    'Итоги дня',
                    style: TextStyle(
                        fontSize: 21,
                        color: MyApp.Color_text,
                        fontWeight: FontWeight.bold),
                  ),
                ],
              ),
              Container(
                  margin: const EdgeInsets.fromLTRB(0, 10, 0, 0),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Expanded(
                            flex: 2,
                            child: Text(
                              'Калории',
                              style: TextStyle(
                                  color: MyApp.Color_text,
                                  fontWeight: FontWeight.bold),
                              textAlign: TextAlign.left,
                            ),
                          ),
                          Expanded(
                            flex: 1,
                            child: Text('-- ККал',
                                style: TextStyle(color: MyApp.Color_text),
                                textAlign: TextAlign.right),
                          ),
                        ],
                      ),
                      Container(
                        height: 10,
                      ),
                      Row(
                        children: [
                          Expanded(
                            flex: 2,
                            child: Text(
                              'Белки',
                              style: TextStyle(
                                  color: MyApp.Color_text,
                                  fontWeight: FontWeight.bold),
                              textAlign: TextAlign.left,
                            ),
                          ),
                          Expanded(
                            flex: 1,
                            child: Text('-- г.',
                                style: TextStyle(color: MyApp.Color_text),
                                textAlign: TextAlign.right),
                          ),
                        ],
                      ),
                      Container(
                        height: 10,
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
                              textAlign: TextAlign.left,
                            ),
                          ),
                          Expanded(
                            flex: 1,
                            child: Text('-- г.',
                                style: TextStyle(color: MyApp.Color_text),
                                textAlign: TextAlign.right),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          Expanded(
                            flex: 2,
                            child: Text(
                              'Пищевые волокна',
                              style: TextStyle(color: MyApp.Color_text),
                              textAlign: TextAlign.left,
                            ),
                          ),
                          Expanded(
                            flex: 1,
                            child: Text('-- г.',
                                style: TextStyle(color: MyApp.Color_text),
                                textAlign: TextAlign.right),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          Expanded(
                            flex: 2,
                            child: Text(
                              'Сахара',
                              style: TextStyle(color: MyApp.Color_text),
                              textAlign: TextAlign.left,
                            ),
                          ),
                          Expanded(
                            flex: 1,
                            child: Text('-- г.',
                                style: TextStyle(color: MyApp.Color_text),
                                textAlign: TextAlign.right),
                          ),
                        ],
                      ),
                      Container(
                        height: 10,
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
                              textAlign: TextAlign.left,
                            ),
                          ),
                          Expanded(
                            flex: 1,
                            child: Text('-- г.',
                                style: TextStyle(color: MyApp.Color_text),
                                textAlign: TextAlign.right),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          Expanded(
                            flex: 2,
                            child: Text(
                              'Насыщенные жиры',
                              style: TextStyle(color: MyApp.Color_text),
                              textAlign: TextAlign.left,
                            ),
                          ),
                          Expanded(
                            flex: 1,
                            child: Text('-- г.',
                                style: TextStyle(color: MyApp.Color_text),
                                textAlign: TextAlign.right),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          Expanded(
                            flex: 2,
                            child: Text(
                              'Мононенасыщенные жиры',
                              style: TextStyle(color: MyApp.Color_text),
                              textAlign: TextAlign.left,
                            ),
                          ),
                          Expanded(
                            flex: 1,
                            child: Text('-- г.',
                                style: TextStyle(color: MyApp.Color_text),
                                textAlign: TextAlign.right),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          Expanded(
                            flex: 2,
                            child: Text(
                              'Полиненасыщенные жиры',
                              style: TextStyle(color: MyApp.Color_text),
                              textAlign: TextAlign.left,
                            ),
                          ),
                          Expanded(
                            flex: 1,
                            child: Text('-- г.',
                                style: TextStyle(color: MyApp.Color_text),
                                textAlign: TextAlign.right),
                          ),
                        ],
                      ),
                      Container(
                        height: 10,
                      ),
                      Row(
                        children: [
                          Expanded(
                            flex: 2,
                            child: Text(
                              'Другое',
                              style: TextStyle(
                                  color: MyApp.Color_text,
                                  fontWeight: FontWeight.bold),
                              textAlign: TextAlign.left,
                            ),
                          ),
                          Expanded(flex: 1, child: Container()),
                        ],
                      ),
                      Row(
                        children: [
                          Expanded(
                            flex: 2,
                            child: Text(
                              'Холестерин',
                              style: TextStyle(color: MyApp.Color_text),
                              textAlign: TextAlign.left,
                            ),
                          ),
                          Expanded(
                            flex: 1,
                            child: Text('-- г.',
                                style: TextStyle(color: MyApp.Color_text),
                                textAlign: TextAlign.right),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          Expanded(
                            flex: 2,
                            child: Text(
                              'Натрий',
                              style: TextStyle(color: MyApp.Color_text),
                              textAlign: TextAlign.left,
                            ),
                          ),
                          Expanded(
                            flex: 1,
                            child: Text('-- г.',
                                style: TextStyle(color: MyApp.Color_text),
                                textAlign: TextAlign.right),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          Expanded(
                            flex: 2,
                            child: Text(
                              'Соль',
                              style: TextStyle(color: MyApp.Color_text),
                              textAlign: TextAlign.left,
                            ),
                          ),
                          Expanded(
                            flex: 1,
                            child: Text('-- г.',
                                style: TextStyle(color: MyApp.Color_text),
                                textAlign: TextAlign.right),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          Expanded(
                            flex: 2,
                            child: Text(
                              'Вода',
                              style: TextStyle(color: MyApp.Color_text),
                              textAlign: TextAlign.left,
                            ),
                          ),
                          Expanded(
                            flex: 1,
                            child: Text('-- г.',
                                style: TextStyle(color: MyApp.Color_text),
                                textAlign: TextAlign.right),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          Expanded(
                            flex: 2,
                            child: Text(
                              'Алкоголь',
                              style: TextStyle(color: MyApp.Color_text),
                              textAlign: TextAlign.left,
                            ),
                          ),
                          Expanded(
                            flex: 1,
                            child: Text('-- г.',
                                style: TextStyle(color: MyApp.Color_text),
                                textAlign: TextAlign.right),
                          ),
                        ],
                      ),
                      Container(
                        height: 10,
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
                              textAlign: TextAlign.left,
                            ),
                          ),
                          Expanded(flex: 1, child: Container()),
                        ],
                      ),
                      Row(
                        children: [
                          Expanded(
                            flex: 2,
                            child: Text(
                              'Витамин A',
                              style: TextStyle(color: MyApp.Color_text),
                              textAlign: TextAlign.left,
                            ),
                          ),
                          Expanded(
                            flex: 1,
                            child: Text('-- г.',
                                style: TextStyle(color: MyApp.Color_text),
                                textAlign: TextAlign.right),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          Expanded(
                            flex: 2,
                            child: Text(
                              'Витамин В',
                              style: TextStyle(color: MyApp.Color_text),
                              textAlign: TextAlign.left,
                            ),
                          ),
                          Expanded(
                            flex: 1,
                            child: Text('-- г.',
                                style: TextStyle(color: MyApp.Color_text),
                                textAlign: TextAlign.right),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          Expanded(
                            flex: 2,
                            child: Text(
                              'Витамин В1',
                              style: TextStyle(color: MyApp.Color_text),
                              textAlign: TextAlign.left,
                            ),
                          ),
                          Expanded(
                            flex: 1,
                            child: Text('-- г.',
                                style: TextStyle(color: MyApp.Color_text),
                                textAlign: TextAlign.right),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          Expanded(
                            flex: 2,
                            child: Text(
                              'Витамин В11',
                              style: TextStyle(color: MyApp.Color_text),
                              textAlign: TextAlign.left,
                            ),
                          ),
                          Expanded(
                            flex: 1,
                            child: Text('-- г.',
                                style: TextStyle(color: MyApp.Color_text),
                                textAlign: TextAlign.right),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          Expanded(
                            flex: 2,
                            child: Text(
                              'Витамин В12',
                              style: TextStyle(color: MyApp.Color_text),
                              textAlign: TextAlign.left,
                            ),
                          ),
                          Expanded(
                            flex: 1,
                            child: Text('-- г.',
                                style: TextStyle(color: MyApp.Color_text),
                                textAlign: TextAlign.right),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          Expanded(
                            flex: 2,
                            child: Text(
                              'Витамин В2',
                              style: TextStyle(color: MyApp.Color_text),
                              textAlign: TextAlign.left,
                            ),
                          ),
                          Expanded(
                            flex: 1,
                            child: Text('-- г.',
                                style: TextStyle(color: MyApp.Color_text),
                                textAlign: TextAlign.right),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          Expanded(
                            flex: 2,
                            child: Text(
                              'Витамин В3',
                              style: TextStyle(color: MyApp.Color_text),
                              textAlign: TextAlign.left,
                            ),
                          ),
                          Expanded(
                            flex: 1,
                            child: Text('-- г.',
                                style: TextStyle(color: MyApp.Color_text),
                                textAlign: TextAlign.right),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          Expanded(
                            flex: 2,
                            child: Text(
                              'Витамин В4',
                              style: TextStyle(color: MyApp.Color_text),
                              textAlign: TextAlign.left,
                            ),
                          ),
                          Expanded(
                            flex: 1,
                            child: Text('-- г.',
                                style: TextStyle(color: MyApp.Color_text),
                                textAlign: TextAlign.right),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          Expanded(
                            flex: 2,
                            child: Text(
                              'Витамин В5',
                              style: TextStyle(color: MyApp.Color_text),
                              textAlign: TextAlign.left,
                            ),
                          ),
                          Expanded(
                            flex: 1,
                            child: Text('-- г.',
                                style: TextStyle(color: MyApp.Color_text),
                                textAlign: TextAlign.right),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          Expanded(
                            flex: 2,
                            child: Text(
                              'Витамин В6',
                              style: TextStyle(color: MyApp.Color_text),
                              textAlign: TextAlign.left,
                            ),
                          ),
                          Expanded(
                            flex: 1,
                            child: Text('-- г.',
                                style: TextStyle(color: MyApp.Color_text),
                                textAlign: TextAlign.right),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          Expanded(
                            flex: 2,
                            child: Text(
                              'Витамин В7',
                              style: TextStyle(color: MyApp.Color_text),
                              textAlign: TextAlign.left,
                            ),
                          ),
                          Expanded(
                            flex: 1,
                            child: Text('-- г.',
                                style: TextStyle(color: MyApp.Color_text),
                                textAlign: TextAlign.right),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          Expanded(
                            flex: 2,
                            child: Text(
                              'Витамин С',
                              style: TextStyle(color: MyApp.Color_text),
                              textAlign: TextAlign.left,
                            ),
                          ),
                          Expanded(
                            flex: 1,
                            child: Text('-- г.',
                                style: TextStyle(color: MyApp.Color_text),
                                textAlign: TextAlign.right),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          Expanded(
                            flex: 2,
                            child: Text(
                              'Витамин D',
                              style: TextStyle(color: MyApp.Color_text),
                              textAlign: TextAlign.left,
                            ),
                          ),
                          Expanded(
                            flex: 1,
                            child: Text('-- г.',
                                style: TextStyle(color: MyApp.Color_text),
                                textAlign: TextAlign.right),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          Expanded(
                            flex: 2,
                            child: Text(
                              'Витамин Е',
                              style: TextStyle(color: MyApp.Color_text),
                              textAlign: TextAlign.left,
                            ),
                          ),
                          Expanded(
                            flex: 1,
                            child: Text('-- г.',
                                style: TextStyle(color: MyApp.Color_text),
                                textAlign: TextAlign.right),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          Expanded(
                            flex: 2,
                            child: Text(
                              'Витамин К',
                              style: TextStyle(color: MyApp.Color_text),
                              textAlign: TextAlign.left,
                            ),
                          ),
                          Expanded(
                            flex: 1,
                            child: Text('-- г.',
                                style: TextStyle(color: MyApp.Color_text),
                                textAlign: TextAlign.right),
                          ),
                        ],
                      ),
                      Container(
                        height: 10,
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
                              textAlign: TextAlign.left,
                            ),
                          ),
                          Expanded(flex: 1, child: Container()),
                        ],
                      ),
                      Row(
                        children: [
                          Expanded(
                            flex: 2,
                            child: Text(
                              'Железо',
                              style: TextStyle(color: MyApp.Color_text),
                              textAlign: TextAlign.left,
                            ),
                          ),
                          Expanded(
                            flex: 1,
                            child: Text('-- г.',
                                style: TextStyle(color: MyApp.Color_text),
                                textAlign: TextAlign.right),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          Expanded(
                            flex: 2,
                            child: Text(
                              'Калий',
                              style: TextStyle(color: MyApp.Color_text),
                              textAlign: TextAlign.left,
                            ),
                          ),
                          Expanded(
                            flex: 1,
                            child: Text('-- г.',
                                style: TextStyle(color: MyApp.Color_text),
                                textAlign: TextAlign.right),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          Expanded(
                            flex: 2,
                            child: Text(
                              'Кальций',
                              style: TextStyle(color: MyApp.Color_text),
                              textAlign: TextAlign.left,
                            ),
                          ),
                          Expanded(
                            flex: 1,
                            child: Text('-- г.',
                                style: TextStyle(color: MyApp.Color_text),
                                textAlign: TextAlign.right),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          Expanded(
                            flex: 2,
                            child: Text(
                              'Магний',
                              style: TextStyle(color: MyApp.Color_text),
                              textAlign: TextAlign.left,
                            ),
                          ),
                          Expanded(
                            flex: 1,
                            child: Text('-- г.',
                                style: TextStyle(color: MyApp.Color_text),
                                textAlign: TextAlign.right),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          Expanded(
                            flex: 2,
                            child: Text(
                              'Цинк',
                              style: TextStyle(color: MyApp.Color_text),
                              textAlign: TextAlign.left,
                            ),
                          ),
                          Expanded(
                            flex: 1,
                            child: Text('-- г.',
                                style: TextStyle(color: MyApp.Color_text),
                                textAlign: TextAlign.right),
                          ),
                        ],
                      ),
                    ],
                  )),
            ],
          ));
    } else {
      return Container();
    }
  }

  Widget printDiaryFood(FoodDiary fd, String size) {
    if (size == "max" || size == null) {
      return Container(
        padding: const EdgeInsets.fromLTRB(0, 0, 0, 10),
        decoration: BoxDecoration(
          border:
              Border(bottom: BorderSide(color: MyApp.Color_text, width: 1.0)),
        ),
        child: Column(
          children: [
            Container(
                width: double.infinity,
                padding: const EdgeInsets.fromLTRB(0, 10, 0, 10),
                decoration: BoxDecoration(
                  border: Border(
                      bottom:
                          BorderSide(color: MyApp.Color_text60, width: 1.0)),
                ),
                child: Text(
                  fd.value.title,
                  style: TextStyle(color: MyApp.Color_text),
                  textAlign: TextAlign.left,
                )),
            Container(
              padding: const EdgeInsets.fromLTRB(0, 10, 0, 0),
              child: Row(
                children: [
                  Expanded(
                    flex: 1,
                    child: Text(
                      fd.value.standard.toString() + " " + fd.value.equivalent,
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 12, color: MyApp.Color_text60),
                    ),
                  ),
                  Expanded(
                    flex: 1,
                    child: Text(
                      fd.value.content.proteins.toString(),
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 12, color: MyApp.Color_text60),
                    ),
                  ),
                  Expanded(
                    flex: 1,
                    child: Text(
                      fd.value.content.fats.toString(),
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 12, color: MyApp.Color_text60),
                    ),
                  ),
                  Expanded(
                    flex: 1,
                    child: Text(
                      fd.value.content.carbohydrates.toString(),
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 12, color: MyApp.Color_text60),
                    ),
                  ),
                  Expanded(
                    flex: 1,
                    child: Text(
                      fd.value.content.kcal.toString(),
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 12, color: MyApp.Color_text60),
                    ),
                  ),
                ],
              ),
            )
          ],
        ),
      );
    } else {
      return Container();
    }
  }

  food(String size) {
    if (size == "max" || size == null) {
      return Container(
        padding: const EdgeInsets.fromLTRB(0, 0, 0, 10),
        decoration: BoxDecoration(
          border:
              Border(bottom: BorderSide(color: MyApp.Color_text, width: 1.0)),
        ),
        child: Column(
          children: [
            Container(
                width: double.infinity,
                padding: const EdgeInsets.fromLTRB(0, 10, 0, 10),
                decoration: BoxDecoration(
                  border: Border(
                      bottom:
                          BorderSide(color: MyApp.Color_text60, width: 1.0)),
                ),
                child: Text(
                  'Гречка',
                  style: TextStyle(color: MyApp.Color_text),
                  textAlign: TextAlign.left,
                )),
            Container(
              padding: const EdgeInsets.fromLTRB(0, 10, 0, 0),
              child: Row(
                children: [
                  Expanded(
                    flex: 1,
                    child: Text(
                      '100 гр.',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 12, color: MyApp.Color_text60),
                    ),
                  ),
                  Expanded(
                    flex: 1,
                    child: Text(
                      '2.7',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 12, color: MyApp.Color_text60),
                    ),
                  ),
                  Expanded(
                    flex: 1,
                    child: Text(
                      '0.1',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 12, color: MyApp.Color_text60),
                    ),
                  ),
                  Expanded(
                    flex: 1,
                    child: Text(
                      '2.1',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 12, color: MyApp.Color_text60),
                    ),
                  ),
                  Expanded(
                    flex: 1,
                    child: Text(
                      '36',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 12, color: MyApp.Color_text60),
                    ),
                  ),
                ],
              ),
            )
          ],
        ),
      );
    } else {
      return Container();
    }
  }

  Future<void> _showErrorDialog(String title, String text) async {
    return showDialog<void>(
      context: context,
      barrierDismissible: false, // user must tap button!
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: MyApp.Color_block,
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
