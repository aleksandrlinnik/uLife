import 'package:flutter/material.dart';
import 'package:u_life/pages/home.dart';
import 'package:u_life/token.dart';

import '../main.dart';

class EditDiary extends StatefulWidget {
  @override
  _EditDiaryState createState() => _EditDiaryState();
}

class _EditDiaryState extends State<EditDiary> {
  bool viewData;
  bool viewFoodAllInfo;
  bool viewFood;
  bool viewWater;
  bool viewSleep;
  bool viewWeight;
  bool viewResults;
  bool size_list;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        iconTheme: IconThemeData(
          color: MyApp.Color_text,
        ),
        backgroundColor: MyApp.Color_background,
        title: Text(
          'Управление элементами главного экрана',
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
      body: ListView(
        children: [
          editDiary(),
          editList(),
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
                onPressed: () {
                  Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(builder: (context) => HomePage(0)),
                      ModalRoute.withName("/Home"));
                },
              ))
        ],
      ),
      backgroundColor: MyApp.Color_background,
    );
  }

  editDiary() {
    if (MyApp.viewData == 1 || MyApp.viewData == null) {
      viewData = true;
    } else {
      viewData = false;
    }

    if (MyApp.viewFoodAllInfo == 1 || MyApp.viewFoodAllInfo == null) {
      viewFoodAllInfo = true;
    } else {
      viewFoodAllInfo = false;
    }

    if (MyApp.viewFood == 1 || MyApp.viewFood == null) {
      viewFood = true;
    } else {
      viewFood = false;
    }

    if (MyApp.viewWater == 1 || MyApp.viewWater == null) {
      viewWater = true;
    } else {
      viewWater = false;
    }

    if (MyApp.viewSleep == 1 || MyApp.viewData == null) {
      viewSleep = true;
    } else {
      viewSleep = false;
    }

    if (MyApp.viewWeight == 1 || MyApp.viewWeight == null) {
      viewWeight = true;
    } else {
      viewWeight = false;
    }

    if (MyApp.viewResults == 1 || MyApp.viewResults == null) {
      viewResults = true;
    } else {
      viewResults = false;
    }

    return Container(
      margin: EdgeInsets.all(10.0),
      padding: EdgeInsets.all(20.0),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: MyApp.Color_block,
      ),
      child: Column(
        //mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Container(
              margin: const EdgeInsets.fromLTRB(0, 0, 0, 15),
              child: Text(
                'Настройка дневника',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: MyApp.Color_text,
                ),
              )),
          Row(
            children: [
              Checkbox(
                value: viewData,
                activeColor: MyApp.Color_accent,
                onChanged: (bool _viewData) {
                  if (_viewData == true) {
                    delete_storage('viewData');
                    MyApp.viewData = 1;
                  } else {
                    write_storage('viewData', '0');
                    MyApp.viewData = 0;
                  }
                  setState(() {
                    viewData = _viewData;
                    print('Конфигуратор даты: $viewData');
                  });
                },
              ),
              Expanded(
                  child: Text(
                'Конфигуратор даты',
                style: TextStyle(color: MyApp.Color_text),
              )),
            ],
          ),
          Row(
            children: [
              Checkbox(
                value: viewFoodAllInfo,
                activeColor: MyApp.Color_accent,
                onChanged: (bool _viewFoodAllInfo) {
                  if (_viewFoodAllInfo == true) {
                    delete_storage('viewFoodAllInfo');
                    MyApp.viewFoodAllInfo = 1;
                  } else {
                    write_storage('viewFoodAllInfo', '0');
                    MyApp.viewFoodAllInfo = 0;
                  }
                  setState(() {
                    viewFoodAllInfo = _viewFoodAllInfo;
                    print('Общие сведенья за день: $viewFoodAllInfo');
                  });
                },
              ),
              Expanded(
                  child: Text(
                'Общие сведенья за день',
                style: TextStyle(color: MyApp.Color_text),
              )),
            ],
          ),
          Row(
            children: [
              Checkbox(
                value: viewFood,
                activeColor: MyApp.Color_accent,
                onChanged: (bool _viewFood) {
                  if (_viewFood == true) {
                    delete_storage('viewFood');
                    MyApp.viewFood = 1;
                  } else {
                    write_storage('viewFood', '0');
                    MyApp.viewFood = 0;
                  }
                  setState(() {
                    viewFood = _viewFood;
                    print('Раздел "Еда": $viewFood');
                  });
                },
              ),
              Expanded(
                  child: Text(
                'Раздел "Еда"',
                style: TextStyle(color: MyApp.Color_text),
              )),
            ],
          ),
          Row(
            children: [
              Checkbox(
                value: viewWater,
                activeColor: MyApp.Color_accent,
                onChanged: (bool _viewWater) {
                  if (_viewWater == true) {
                    delete_storage('viewWater');
                    MyApp.viewWater = 1;
                  } else {
                    write_storage('viewWater', '0');
                    MyApp.viewWater = 0;
                  }
                  setState(() {
                    viewWater = _viewWater;
                    print('Раздел "Вода": $viewWater');
                  });
                },
              ),
              Expanded(
                  child: Text(
                'Раздел "Вода"',
                style: TextStyle(color: MyApp.Color_text),
              )),
            ],
          ),
          Row(
            children: [
              Checkbox(
                value: viewSleep,
                activeColor: MyApp.Color_accent,
                onChanged: (bool _viewSleep) {
                  if (_viewSleep == true) {
                    delete_storage('viewSleep');
                    MyApp.viewSleep = 1;
                  } else {
                    write_storage('viewSleep', '0');
                    MyApp.viewSleep = 0;
                  }
                  setState(() {
                    viewSleep = _viewSleep;
                    print('Раздел "Сон": $viewSleep');
                  });
                },
              ),
              Expanded(
                  child: Text(
                'Раздел "Сон"',
                style: TextStyle(color: MyApp.Color_text),
              )),
            ],
          ),
          Row(
            children: [
              Checkbox(
                value: viewWeight,
                activeColor: MyApp.Color_accent,
                onChanged: (bool _viewWeight) {
                  if (_viewWeight == true) {
                    delete_storage('viewWeight');
                    MyApp.viewWeight = 1;
                  } else {
                    write_storage('viewWeight', '0');
                    MyApp.viewWeight = 0;
                  }
                  setState(() {
                    viewWeight = _viewWeight;
                    print('Раздел "Вес": $viewWeight');
                  });
                },
              ),
              Expanded(
                  child: Text(
                'Раздел "Вес"',
                style: TextStyle(color: MyApp.Color_text),
              )),
            ],
          ),
          Row(
            children: [
              Checkbox(
                value: viewResults,
                activeColor: MyApp.Color_accent,
                onChanged: (bool _viewResults) {
                  if (_viewResults == true) {
                    delete_storage('viewResults');
                    MyApp.viewResults = 1;
                  } else {
                    write_storage('viewResults', '0');
                    MyApp.viewResults = 0;
                  }
                  setState(() {
                    viewResults = _viewResults;
                    print('Раздел "Итоги дня": $viewWeight');
                  });
                },
              ),
              Expanded(
                  child: Text(
                'Раздел "Итоги дня"',
                style: TextStyle(color: MyApp.Color_text),
              )),
            ],
          ),
        ],
      ),
    );
  }

  editList() {
    if (MyApp.size_list == 'max' || MyApp.size_list == null) {
      size_list = true;
    } else {
      size_list = false;
    }

    return Container(
      margin: EdgeInsets.all(10.0),
      padding: EdgeInsets.all(20.0),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: MyApp.Color_block,
      ),
      child: Column(
        //mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Container(
              margin: const EdgeInsets.fromLTRB(0, 0, 0, 15),
              child: Text(
                'Дополнительно',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: MyApp.Color_text,
                ),
              )),
          Row(
            children: [
              Switch(
                  value: size_list,
                  activeColor: MyApp.Color_accent,
                  onChanged: (bool _size_list) {
                    if (_size_list == true) {
                      delete_storage('size_list');
                      MyApp.size_list = 'max';
                    } else {
                      write_storage('size_list', 'min');
                      MyApp.size_list = 'min';
                    }
                    setState(() {
                      size_list = _size_list;
                      print(
                          'Предоставлять полный объем информации: $size_list');
                    });
                  }),
              Expanded(
                  child: Text(
                'Предоставлять полный объем информации',
                style: TextStyle(color: MyApp.Color_text),
              )),
            ],
          ),
        ],
      ),
    );
  }
}
