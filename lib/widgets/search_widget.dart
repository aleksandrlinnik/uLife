import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:u_life/models/food_diary.dart';
import 'package:u_life/pages/home.dart';
import 'package:u_life/token.dart';
import 'package:u_life/models/search_products.dart';
import 'package:u_life/widgets/product_widget.dart';
import '../main.dart';

class Search extends StatelessWidget {
  String type;
  List<FoodDiary> selectedFood;
  DateTime date;

  Search(String type, DateTime date) {
    this.date = date;
    this.selectedFood = new List<FoodDiary>();
    this.type = type;
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      initialIndex: 1,
      child: Scaffold(
        appBar: AppBar(
          automaticallyImplyLeading: false,
          iconTheme: IconThemeData(
            color: MyApp.Color_text,
          ),
          backgroundColor: MyApp.Color_background,
          title: Text(
            'Добавить продукт',
            style: TextStyle(color: MyApp.Color_text),
          ),
          actions: [
            Row(
              children: [
                Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(100),
                    color: MyApp.Color_accent,
                  ),
                  padding:
                      const EdgeInsets.symmetric(vertical: 5, horizontal: 10),
                  child: Text(
                    this.selectedFood.length.toString(),
                    style: TextStyle(color: MyApp.Color_text_button),
                  ),
                ),
                FlatButton(
                  child: Icon(
<<<<<<< Updated upstream
                    Icons.check,
=======
                    Icons.arrow_back,
>>>>>>> Stashed changes
                    color: MyApp.Color_text,
                  ),
                  onPressed: () {
                    Navigator.pushAndRemoveUntil(
                        context,
                        MaterialPageRoute(builder: (context) => HomePage(0)),
                        ModalRoute.withName("/Home"));
                  },
                ),
              ],
            ),
          ],
          //bottomOpacity: 0.0,
          elevation: 0.0,
          bottom: TabBar(
            tabs: [
              Tab(
                child: Text(
                  'Избранное',
                  style: TextStyle(color: MyApp.Color_text),
                ),
              ),
              Tab(
                  child: Text(
                'Поиск',
                style: TextStyle(color: MyApp.Color_text),
              )),
              Tab(
                  child: Text(
                'История',
                style: TextStyle(color: MyApp.Color_text),
              )),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            FavoriteList(this.type),
            SearchList(this.type, this.selectedFood, this.date),
            HistoryList(this.type)
          ],
        ),
        backgroundColor: MyApp.Color_background,
      ),
    );
  }
}

String search = '';

class SearchList extends StatefulWidget {
  String type;
  List<FoodDiary> selectedFood;
  DateTime date;
  SearchList(String type, List<FoodDiary> selectedFood, DateTime date) {
    this.date = date;
    this.selectedFood = selectedFood;
    this.type = type;
  }

  @override
  _SearchState createState() => _SearchState(type, selectedFood, date);
}

class _SearchState extends State<SearchList> {
  String type;
  List<FoodDiary> selectedFood;
  DateTime date;
  _SearchState(String type, List<FoodDiary> selectedFood, DateTime date) {
    this.date = date;
    this.selectedFood = selectedFood;
    this.type = type;
  }
  static bool search_true = false;
  static List<Product> product_list = List<Product>();
  int from = 0;
  int to = 100;

  final TextEditingController _search = new TextEditingController();

  bool quick_add;
  var massa = 100;

  Widget foo() {
    if (product_list.length == 0 || search == '') {
      return Container(
        child: Column(
          children: [
            Container(
              margin: const EdgeInsets.symmetric(vertical: 30.0),
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Icon(
                Icons.search,
                color: MyApp.Color_accent,
                size: 120,
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Text(
                'Начните вводить название продукта для того, чтобы увидеть полный список.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: MyApp.Color_text,
                  fontSize: 21,
                ),
              ),
            )
          ],
        ),
      );
    } else {
<<<<<<< Updated upstream
=======
      bool activ = true;
>>>>>>> Stashed changes
      return Container(
        margin: EdgeInsets.all(10.0),
        padding: EdgeInsets.all(20.0),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color: MyApp.Color_block,
        ),
        child: ListView.builder(
            shrinkWrap: true,
            itemCount: product_list?.length ?? 0,
            physics: NeverScrollableScrollPhysics(),
            itemBuilder: (BuildContext context, int index) {
              if (search_true == true) {
                if (product_list[index].verified == search_true) {
                  return Container(
                    padding: const EdgeInsets.symmetric(vertical: 2.0),
                    decoration: BoxDecoration(
                      border: Border(
                          bottom:
                              BorderSide(color: MyApp.Color_text, width: 1.0)),
                    ),
                    child: Column(
                      children: [
                        FlatButton(
                          padding: const EdgeInsets.all(0),
                          onPressed: () {
                            Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (context) => Product_Page(
                                        null,
                                        null,
                                        product_list[index].uuid,
<<<<<<< Updated upstream
                                        this.type)));
=======
                                        this.type,
                                        this.selectedFood,
                                        this.updateSerchFunc)));
>>>>>>> Stashed changes
                          },
                          child: Row(
                            children: [
                              Checkbox(
                                onChanged: (bool value) {
<<<<<<< Updated upstream
                                  print('Значение $value 1');
                                  quick_add = value;
=======
                                  print('Значение 1$value');
>>>>>>> Stashed changes
                                  if (value) {
                                    setState(() {
                                      this.selectedFood.add(FoodDiary(
                                          date: this.date,
                                          foodType:
                                              new FoodType(name: this.type),
                                          value: product_list[index]));
                                    });
                                  } else {
                                    FoodDiary fd;
                                    for (var val in this.selectedFood) {
                                      if (val.value.uuid ==
                                          product_list[index].uuid) {
                                        fd = val;
                                        break;
                                      }
                                    }

                                    if (fd != null) {
                                      setState(() {
                                        this.selectedFood.remove(fd);
                                      });
                                    }
                                  }
                                },
                                activeColor: MyApp.Color_accent,
                                value: () {
                                  for (var val in this.selectedFood) {
                                    if (val.value.uuid ==
                                        product_list[index].uuid) {
                                      return true;
                                    }
                                  }
                                  return false;
                                }(),
                              ),
                              Container(
                                width: MediaQuery.of(context).size.width * 0.7,
                                child: Text(
                                  '${product_list[index].title}',
                                  style: TextStyle(
                                      fontSize: 14, color: MyApp.Color_text),
                                  textAlign: TextAlign.left,
                                  maxLines: 2,
                                  //overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ],
                          ),
                        ),
<<<<<<< Updated upstream
                        qadd(quick_add),
=======
                        q_prev(activ),
>>>>>>> Stashed changes
                      ],
                    ),
                  );
                }
              } else {
                return Container(
                  padding: const EdgeInsets.symmetric(vertical: 2.0),
                  decoration: BoxDecoration(
                    border: Border(
                        bottom:
                            BorderSide(color: MyApp.Color_text, width: 1.0)),
                  ),
                  child: Column(
                    children: [
                      FlatButton(
                        padding: const EdgeInsets.all(0),
                        onPressed: () {
                          Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => Product_Page(
                                      null,
                                      this.date,
                                      product_list[index].uuid,
<<<<<<< Updated upstream
                                      this.type)));
=======
                                      this.type,
                                      this.selectedFood,
                                      this.updateSerchFunc)));
>>>>>>> Stashed changes
                        },
                        child: Row(
                          children: [
                            Checkbox(
                              onChanged: (bool value) {
<<<<<<< Updated upstream
                                print('Значение $value 2');
                                quick_add = value;

                                if (value) {
                                  setState(() {
                                    this.selectedFood.add(FoodDiary(
                                        date: this.date,
                                        foodType: new FoodType(name: this.type),
                                        value: product_list[index]));
                                  });
=======
                                if (value) {
                                  this.selectedFood.add(FoodDiary(
                                      date: this.date,
                                      foodType: new FoodType(name: this.type),
                                      value: product_list[index]));
>>>>>>> Stashed changes
                                } else {
                                  FoodDiary fd;
                                  for (var val in this.selectedFood) {
                                    if (val.value.uuid ==
                                        product_list[index].uuid) {
                                      fd = val;
                                      break;
                                    }
                                  }
<<<<<<< Updated upstream

                                  if (fd != null) {
                                    setState(() {
                                      this.selectedFood.remove(fd);
                                    });
                                  }
                                }
=======
                                  if (fd != null) {
                                    this.selectedFood.remove(fd);
                                  }
                                }
                                this.updateSerchFunc();
>>>>>>> Stashed changes
                              },
                              activeColor: MyApp.Color_accent,
                              value: () {
                                for (var val in this.selectedFood) {
                                  if (val.value.uuid ==
                                      product_list[index].uuid) {
                                    return true;
                                  }
                                }
                                return false;
                              }(),
                            ),
                            Container(
                              width: MediaQuery.of(context).size.width * 0.7,
                              child: Text(
                                '${product_list[index].title}',
                                style: TextStyle(
                                    fontSize: 14, color: MyApp.Color_text),
                                textAlign: TextAlign.left,
                                maxLines: 2,
                                //overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ],
                        ),
                      ),
<<<<<<< Updated upstream
                      qadd(quick_add),
=======
                      q_prev(activ),
>>>>>>> Stashed changes
                    ],
                  ),
                );
              }
            }),
      );
    }
  }

<<<<<<< Updated upstream
  qadd(bool value) {
    if (value == true) {
      return Container(
        padding: const EdgeInsets.symmetric(vertical: 10.0),
=======
  q_prev(bool value) {
    if (value == true) {
      return Container(
        padding: const EdgeInsets.symmetric(vertical: 2.0),
>>>>>>> Stashed changes
        decoration: BoxDecoration(
          border:
              Border(top: BorderSide(color: MyApp.Color_text60, width: 1.0)),
        ),
<<<<<<< Updated upstream
        child: Row(
          children: [
            Expanded(
              flex: 1,
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(100),
                  color: MyApp.Color_accent,
                ),
                child: FlatButton(
                  padding: const EdgeInsets.all(0),
                  child: Icon(
                    Icons.remove,
                    color: MyApp.Color_text_button,
                  ),
                  onPressed: () {
                    setState(() {
                      if (massa <= 0) {
                      } else {
                        massa -= 50;
                      }
                    });
                  },
                ),
              ),
            ),
            Expanded(
              flex: 5,
              child: Text(
                '$massa гр.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: MyApp.Color_text,
                ),
              ),
            ),
            Expanded(
              flex: 1,
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(100),
                  color: MyApp.Color_accent,
                ),
                child: FlatButton(
                  padding: const EdgeInsets.all(0),
                  child: Icon(
                    Icons.add,
                    color: MyApp.Color_text_button,
                  ),
                  onPressed: () {
                    setState(() {
                      massa += 50;
                    });
                  },
                ),
              ),
=======
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                    flex: 1,
                    child: Text(
                      'ККалл:',
                      style: TextStyle(
                          color: MyApp.Color_text, fontWeight: FontWeight.bold),
                    )),
                Expanded(
                    flex: 1,
                    child: Text(
                      '400',
                      style: TextStyle(color: MyApp.Color_text),
                    )),
                Expanded(
                    flex: 1,
                    child: Text(
                      'Жиры:',
                      style: TextStyle(
                          color: MyApp.Color_text, fontWeight: FontWeight.bold),
                    )),
                Expanded(
                    flex: 1,
                    child: Text(
                      '150 гр.',
                      style: TextStyle(color: MyApp.Color_text),
                    )),
              ],
            ),
            Row(
              children: [
                Expanded(
                    flex: 1,
                    child: Text(
                      'Белки:',
                      style: TextStyle(
                          color: MyApp.Color_text, fontWeight: FontWeight.bold),
                    )),
                Expanded(
                    flex: 1,
                    child: Text(
                      '100 гр.',
                      style: TextStyle(color: MyApp.Color_text),
                    )),
                Expanded(
                    flex: 1,
                    child: Text(
                      'Углеводы:',
                      style: TextStyle(
                          color: MyApp.Color_text, fontWeight: FontWeight.bold),
                    )),
                Expanded(
                    flex: 1,
                    child: Text(
                      '150 гр.',
                      style: TextStyle(color: MyApp.Color_text),
                    )),
              ],
>>>>>>> Stashed changes
            ),
          ],
        ),
      );
    } else {
      return Container();
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        /*начало поля для ввода*/
        Container(
          margin: EdgeInsets.all(10.0),
          padding: EdgeInsets.fromLTRB(20, 10, 20, 20),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            color: MyApp.Color_block,
          ),
          child: Column(
            children: [
              TextField(
                controller: _search,
                onChanged: getsearch_info,
                decoration: InputDecoration(
                    labelText: 'Введите название продукта',
                    labelStyle: TextStyle(color: MyApp.Color_text),
                    fillColor: MyApp.Color_text),
                style: TextStyle(color: MyApp.Color_text),
              ),
              Row(
                children: [
                  Switch(
                      value: search_true,
                      onChanged: (bool _search_true) {
                        setState(() {
                          search_true = _search_true;
                          //getsearch_info(search);
                        });
                      }),
                  Expanded(
                      child: Text(
                    'Только проверенные продукты',
                    style: TextStyle(color: MyApp.Color_text),
                  )),
                ],
              ),
            ],
          ),
        ),
        /*конец поля для ввода*/
        /*начало списка*/
        foo()
        /*конец списка*/
      ],
    );
  }

  Future<void> getsearch_info(String value) async {
    String token = await read_storage('token');
    if (_search.text.isEmpty) {
      search = "";
    } else {
      search = _search.text;
    }
    _SearchState.product_list.clear();

    var g = await http.get(
        MyApp.URL +
            '/products/search' +
            Uri(queryParameters: <String, String>{
              'q': value,
              'from': _SearchState.product_list.length.toString(),
              'to': to.toString()
            }).toString(),
        headers: <String, String>{
          'Content-Type': 'application/json; charset=UTF-8',
          'user_token': token
        });

    var f = productsFromJson(g.body);

    setState(() {
      _SearchState.product_list = f;
    });
  }
}

class HistoryList extends StatefulWidget {
  String type;
  HistoryList(String type) {
    this.type = type;
  }

  @override
  _HistoryState createState() => _HistoryState(type);
}

class _HistoryState extends State<HistoryList> {
  String type;
  ScrollController _controller;
  List<FoodDiary> product_list;

  _HistoryState(this.type) {
    _getDataForHistory();
  }

  @override
  void initState() {
    this._controller = ScrollController();
    _controller.addListener(_scrollListener);
    super.initState();
  }

  _scrollListener() {
    if (_controller.offset >= _controller.position.maxScrollExtent &&
        !_controller.position.outOfRange) {
      setState(() {
        print("reach the bottom");
      });
    }
    if (_controller.offset <= _controller.position.minScrollExtent &&
        !_controller.position.outOfRange) {
      setState(() {
        print("reach the top");
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (this.product_list == null) {
      return Container(
        child: Column(
          children: [
            Container(
              margin: const EdgeInsets.symmetric(vertical: 30.0),
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Icon(
                Icons.history,
                color: MyApp.Color_accent,
                size: 120,
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Text(
                'Тут будут собраны продукты, которые Вы недавно искали.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: MyApp.Color_text,
                  fontSize: 21,
                ),
              ),
            )
          ],
        ),
      );
    }
    return Container(
        margin: EdgeInsets.all(10.0),
        padding: EdgeInsets.all(20.0),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color: MyApp.Color_block,
        ),
        child: Container(
            child: ListView.builder(
                controller: _controller,
                shrinkWrap: true,
                itemCount: product_list?.length ?? 0,
                //physics: NeverScrollableScrollPhysics(),
                itemBuilder: (BuildContext context, int index) {
                  return Container(
                    padding: const EdgeInsets.symmetric(vertical: 2.0),
                    decoration: BoxDecoration(
                      border: Border(
                          bottom: BorderSide(
                              color: MyApp.Color_text60, width: 1.0)),
                    ),
                    child: FlatButton(
                      child: Container(
                          width: double.infinity,
                          child: Row(children: <Widget>[
                            Expanded(
                              flex: 0,
                              child: Text(
                                product_list[index].value.title.length > 30
                                    ? product_list[index]
                                            .value
                                            .title
                                            .substring(0, 26) +
                                        "..."
                                    : product_list[index].value.title,
                                style: TextStyle(
                                    fontSize: 14, color: MyApp.Color_text),
                                textAlign: TextAlign.left,
                              ),
                            ),
                            Expanded(
                              flex: 1,
                              child: Text(
                                ' ${product_list[index].value.standard} ${product_list[index].value.equivalent}',
                                style: TextStyle(
                                    fontSize: 14,
                                    color: MyApp.Color_text,
                                    fontStyle: FontStyle.italic),
                                textAlign: TextAlign.right,
                              ),
                            ),
                          ])),
                      onPressed: () {
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => Product_Page(
                                    product_list[index].value,
                                    null,
                                    product_list[index].uuid,
                                    this.type)));
                      },
                    ),
                  );
                })));
  }

  Future<void> _getDataForHistory() async {
    String token = await read_storage('token');
    Response<dynamic> result;
    try {
      result = await new Dio().get(
          MyApp.URL +
              "/food_diary/history" +
              Uri(queryParameters: <String, String>{'type': this.type})
                  .toString(),
          options: Options(headers: <String, dynamic>{
            "user_token": token,
          }));
    } catch (e) {
      print(e.toString());
      return;
    }

    setState(() {
      this.product_list = List<FoodDiary>.from(result.data.map((x) =>
          FoodDiary.fromJson(
              x))); //= foodsDiaryFromJson(json.encoder.convert(result.data));
    });
  }
}

class FavoriteList extends StatefulWidget {
  String type;
  FavoriteList(String type) {
    this.type = type;
  }

  @override
  _FavoriteState createState() => _FavoriteState(type);
}

class _FavoriteState extends State<FavoriteList> {
  String type;
  ScrollController _controller;
  List<Product> product_list = new List<Product>();

  _FavoriteState(this.type) {
    _getDataForHistory();
  }

  @override
  void initState() {
    this._controller = ScrollController();
    _controller.addListener(_scrollListener);
    super.initState();
  }

  _scrollListener() {
    if (_controller.offset >= _controller.position.maxScrollExtent &&
        !_controller.position.outOfRange) {
      _getDataForHistory();
      setState(() {});
    }
    if (_controller.offset <= _controller.position.minScrollExtent &&
        !_controller.position.outOfRange) {
      setState(() {
        print("reach the top");
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (this.product_list == null) {
      return Container(
        child: Column(
          children: [
            Container(
              margin: const EdgeInsets.symmetric(vertical: 30.0),
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Icon(
                Icons.star_border,
                color: MyApp.Color_accent,
                size: 120,
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Text(
                'Тут будут собраны все продукты, которые Вы отметили как Избранные.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: MyApp.Color_text,
                  fontSize: 21,
                ),
              ),
            )
          ],
        ),
      );
    }
    return Container(
        margin: EdgeInsets.all(10.0),
        padding: EdgeInsets.all(20.0),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color: MyApp.Color_block,
        ),
        child: Container(
            child: ListView.builder(
                controller: _controller,
                shrinkWrap: true,
                itemCount: product_list?.length ?? 0,
                itemBuilder: (BuildContext context, int index) {
                  return Container(
                    padding: const EdgeInsets.symmetric(vertical: 2.0),
                    decoration: BoxDecoration(
                      border: Border(
                          bottom: BorderSide(
                              color: MyApp.Color_text60, width: 1.0)),
                    ),
                    child: FlatButton(
                      padding: const EdgeInsets.all(0),
                      onPressed: () {
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => Product_Page(null, null,
                                    product_list[index].uuid, this.type)));
                      },
                      child: Row(
                        children: [
                          Checkbox(
                            onChanged: (bool value) {
                              if (value) {
                              } else {}
                            },
                            value: true,
                            activeColor: MyApp.Color_accent,
                          ),
                          Container(
                            width: MediaQuery.of(context).size.width * 0.7,
                            child: Text(
                              '${product_list[index].title}',
                              style: TextStyle(
                                  fontSize: 14, color: MyApp.Color_text),
                              textAlign: TextAlign.left,
                              maxLines: 2,
                              //overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                })));
  }

  Future<void> _getDataForHistory() async {
    String token = await read_storage('token');
    Response<dynamic> result;
    try {
      result = await new Dio().get(
          MyApp.URL +
              "/favorite_products" +
              Uri(queryParameters: <String, String>{
                'from': this.product_list.length.toString(),
                'to': 25.toString()
              }).toString(),
          options: Options(headers: <String, dynamic>{
            "user_token": token,
          }));
    } catch (e) {
      print(e.toString());
      return;
    }

    setState(() {
      if (this.product_list.length == 0) {
        this.product_list =
            List<Product>.from(result.data.map((x) => Product.fromJson(x)));
      }
      this.product_list = [
        ...this.product_list,
        ...List<Product>.from(result.data.map((x) => Product.fromJson(x)))
      ];
    });
  }
}
