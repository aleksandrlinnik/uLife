import 'package:flutter/material.dart';
import 'package:u_life/token.dart';

import '../main.dart';

class EditDiary extends StatefulWidget {
  @override
  _EditDiaryState createState() => _EditDiaryState();
}

class _EditDiaryState extends State<EditDiary> {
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
      body: editDiary(),
      backgroundColor: MyApp.Color_background,
    );
  }

  editDiary() {
    bool viewData;
    bool viewFoodAllInfo;
    bool viewFood;
    bool viewWater;
    bool viewSleep;
    bool viewWeight;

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

    return ListView(
      children: [
        Container(
            margin: EdgeInsets.all(10.0),
            padding: EdgeInsets.all(20.0),
            child: Text(
              'Добавьте или уберите пункты меню, которые необходимы именно Вам.',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: MyApp.Color_text,
              ),
            )),
        Container(
          margin: EdgeInsets.all(10.0),
          padding: EdgeInsets.all(20.0),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            color: MyApp.Color_block,
          ),
          child: Column(
            //mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              Row(
                children: [
                  Checkbox(
                    value: viewData,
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
            ],
          ),
        ),
      ],
    );
  }
}
