import 'package:flutter/material.dart';

import '../main.dart';

class PremiumPage extends StatefulWidget {
  @override
  _PremiumPageState createState() => _PremiumPageState();
}

class _PremiumPageState extends State<PremiumPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        iconTheme: IconThemeData(
          color: MyApp.Color_text,
        ),
        backgroundColor: MyApp.Color_background,
        title: Text(
          'uLife Premium',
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
          Container(
            margin: const EdgeInsets.symmetric(vertical: 30.0),
            padding: const EdgeInsets.symmetric(horizontal: 20.0),
            child: Icon(
              Icons.assistant,
              color: MyApp.Color_accent,
              size: 120,
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 20.0),
            child: Text(
              'Получи еще больше с Premium',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: MyApp.Color_text,
                fontSize: 32,
              ),
            ),
          ),
          Container(
            margin: const EdgeInsets.symmetric(vertical: 30.0),
            padding: const EdgeInsets.symmetric(horizontal: 20.0),
            child: Text(
              'Описание Premium функций',
              textAlign: TextAlign.center,
              style: TextStyle(
                  color: MyApp.Color_text,
                  fontSize: 21,
                  fontStyle: FontStyle.italic),
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 20.0),
            child: RaisedButton(
                color: MyApp.Color_accent,
                textColor: MyApp.Color_text_button,
                padding: const EdgeInsets.all(15.0),
                child: new Text(
                  'Получить Premium',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 21),
                ),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(18.0)),
                onPressed: () {
                  _showErrorDialog('uLife Premium',
                      'К сожалению оформить подписку Premium временно невозможно. Попробуйте повторить позже.');
                }),
          ),
          Container(
            margin: const EdgeInsets.symmetric(vertical: 30.0),
            padding: const EdgeInsets.symmetric(horizontal: 20.0),
            child: Text(
              'Подписка на Premium взимается через учетную запись Google Play или AppStore в завиимости от используемого устройства и обновляться автоматически. Отказаться от подписки можно не позднее, чем за 24 часа до окончания периода подписки Все изменения вносятся с помощью личного кабинета Google Play или AppStore после оплаты.',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: MyApp.Color_text60,
                fontSize: 12,
              ),
            ),
          ),
        ],
      ),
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
}
