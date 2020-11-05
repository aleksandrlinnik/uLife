import 'package:flutter/material.dart';

import 'package:u_life/pages/login.dart';

import '../main.dart';

class StartAppPage extends StatefulWidget {
  @override
  _StartAppPageState createState() => _StartAppPageState();
}

class _StartAppPageState extends State<StartAppPage> {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 30.0),
      color: MyApp.Color_background,
      child: ListView(
        children: [
          Container(
            margin: const EdgeInsets.symmetric(vertical: 100),
            child: Text(
              'Приветствуем в \nuLife',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: MyApp.Color_accent,
                decoration: TextDecoration.none,
                fontFamily: 'Open Sans',
                fontSize: 42,
              ),
            ),
          ),
          Text(
            'uLife – это уникальное приложение, чтобы просто найти информацию о питательной ценности пищевых продуктов, которые Вы едите, а также легко отслеживать ваши блюда, медицинские показатели и вес.\n\nОсновными функциями приложения являются: ',
            textAlign: TextAlign.left,
            style: TextStyle(
                color: MyApp.Color_text,
                decoration: TextDecoration.none,
                fontFamily: 'Open Sans',
                fontSize: 14,
                fontWeight: FontWeight.normal),
          ),
          Container(
            margin: const EdgeInsets.symmetric(vertical: 15),
            child: Column(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(vertical: 10.0),
                  decoration: BoxDecoration(
                    border: Border(
                        top: BorderSide(color: MyApp.Color_text60, width: 1.0),
                        bottom:
                            BorderSide(color: MyApp.Color_text60, width: 1.0)),
                  ),
                  child: Row(
                    children: [
                      Container(
                        margin: const EdgeInsets.fromLTRB(0, 0, 10, 0),
                        child: Icon(
                          Icons.library_books,
                          color: MyApp.Color_accent,
                        ),
                      ),
                      Text(
                        'Пищевой дневник',
                        style: TextStyle(
                            fontSize: 14,
                            color: MyApp.Color_text,
                            decoration: TextDecoration.none,
                            fontWeight: FontWeight.normal,
                            fontFamily: 'Open Sans'),
                      )
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(vertical: 10.0),
                  decoration: BoxDecoration(
                    border: Border(
                        bottom:
                            BorderSide(color: MyApp.Color_text60, width: 1.0)),
                  ),
                  child: Row(
                    children: [
                      Container(
                        margin: const EdgeInsets.fromLTRB(0, 0, 10, 0),
                        child: Icon(
                          Icons.chat,
                          color: MyApp.Color_accent,
                        ),
                      ),
                      Text(
                        'Общение со специалистами',
                        style: TextStyle(
                            fontSize: 14,
                            color: MyApp.Color_text,
                            decoration: TextDecoration.none,
                            fontWeight: FontWeight.normal,
                            fontFamily: 'Open Sans'),
                      )
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(vertical: 10.0),
                  decoration: BoxDecoration(
                    border: Border(
                        bottom:
                            BorderSide(color: MyApp.Color_text60, width: 1.0)),
                  ),
                  child: Row(
                    children: [
                      Container(
                        margin: const EdgeInsets.fromLTRB(0, 0, 10, 0),
                        child: Icon(
                          Icons.fitness_center,
                          color: MyApp.Color_accent,
                        ),
                      ),
                      Text(
                        'Слежение за весом',
                        style: TextStyle(
                            fontSize: 14,
                            color: MyApp.Color_text,
                            decoration: TextDecoration.none,
                            fontWeight: FontWeight.normal,
                            fontFamily: 'Open Sans'),
                      )
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(vertical: 10.0),
                  decoration: BoxDecoration(
                    border: Border(
                        bottom:
                            BorderSide(color: MyApp.Color_text60, width: 1.0)),
                  ),
                  child: Row(
                    children: [
                      Container(
                        margin: const EdgeInsets.fromLTRB(0, 0, 10, 0),
                        child: Icon(
                          Icons.assistant_photo,
                          color: MyApp.Color_accent,
                        ),
                      ),
                      Text(
                        'Отчётность и цели',
                        style: TextStyle(
                            fontSize: 14,
                            color: MyApp.Color_text,
                            decoration: TextDecoration.none,
                            fontWeight: FontWeight.normal,
                            fontFamily: 'Open Sans'),
                      )
                    ],
                  ),
                )
              ],
            ),
          ),
          Text(
            'Чтобы продолжить, прочтите и примите Условия использования и Условие о конфиденциальности.',
            textAlign: TextAlign.left,
            style: TextStyle(
              color: MyApp.Color_text,
              decoration: TextDecoration.none,
              fontFamily: 'Open Sans',
              fontSize: 14,
            ),
          ),
          Container(
            margin: const EdgeInsets.symmetric(vertical: 20.0),
            child: RaisedButton(
                color: MyApp.Color_accent,
                textColor: MyApp.Color_text_button,
                padding: const EdgeInsets.symmetric(horizontal: 15.0),
                child: new Text(
                  'Принимаю',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(18.0)),
                onPressed: () {
                  Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(builder: (context) => LoginPage()),
                      ModalRoute.withName("/Home"));
                }),
          ),
        ],
      ),
    );
  }
}
