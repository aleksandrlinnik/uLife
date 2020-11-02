import 'package:flutter/material.dart';

import 'package:u_life/pages/login.dart';

class StartAppPage extends StatefulWidget {
  @override
  _StartAppPageState createState() => _StartAppPageState();
}

class _StartAppPageState extends State<StartAppPage> {
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 30.0),
      color: Colors.black,
      child: ListView(
        children: [
          Container(
            margin: const EdgeInsets.symmetric(vertical: 100),
            child: Text(
              'Приветствуем в \nuLife',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.green,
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
                color: Colors.white,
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
                        top: BorderSide(color: Colors.white38, width: 1.0),
                        bottom: BorderSide(color: Colors.white38, width: 1.0)),
                  ),
                  child: Row(
                    children: [
                      Container(
                        margin: const EdgeInsets.fromLTRB(0, 0, 10, 0),
                        child: Icon(
                          Icons.library_books,
                          color: Colors.green,
                        ),
                      ),
                      Text(
                        'Пищевой дневник',
                        style: TextStyle(
                            fontSize: 14,
                            color: Colors.white,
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
                        bottom: BorderSide(color: Colors.white38, width: 1.0)),
                  ),
                  child: Row(
                    children: [
                      Container(
                        margin: const EdgeInsets.fromLTRB(0, 0, 10, 0),
                        child: Icon(
                          Icons.chat,
                          color: Colors.green,
                        ),
                      ),
                      Text(
                        'Общение со специалистами',
                        style: TextStyle(
                            fontSize: 14,
                            color: Colors.white,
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
                        bottom: BorderSide(color: Colors.white38, width: 1.0)),
                  ),
                  child: Row(
                    children: [
                      Container(
                        margin: const EdgeInsets.fromLTRB(0, 0, 10, 0),
                        child: Icon(
                          Icons.fitness_center,
                          color: Colors.green,
                        ),
                      ),
                      Text(
                        'Слежение за весом',
                        style: TextStyle(
                            fontSize: 14,
                            color: Colors.white,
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
                        bottom: BorderSide(color: Colors.white38, width: 1.0)),
                  ),
                  child: Row(
                    children: [
                      Container(
                        margin: const EdgeInsets.fromLTRB(0, 0, 10, 0),
                        child: Icon(
                          Icons.assistant_photo,
                          color: Colors.green,
                        ),
                      ),
                      Text(
                        'Отчётность и цели',
                        style: TextStyle(
                            fontSize: 14,
                            color: Colors.white,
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
              color: Colors.white,
              decoration: TextDecoration.none,
              fontFamily: 'Open Sans',
              fontSize: 14,
            ),
          ),
          Container(
            margin: const EdgeInsets.symmetric(vertical: 20.0),
            child: RaisedButton(
                color: Color.fromRGBO(59, 213, 91, 1),
                textColor: Colors.white,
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
