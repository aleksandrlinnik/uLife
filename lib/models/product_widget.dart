import 'package:flutter/material.dart';

class Product_Page extends StatefulWidget {
  @override
  _Product_PageState createState() => _Product_PageState();
}

class _Product_PageState extends State<Product_Page> {
  var _value = '9';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: const Center(
          child: Text('Задать размер порции'),
        ),
        actions: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
          ),
        ],
      ),
      body: ListView(
        children: [
          Container(
            margin: EdgeInsets.all(10.0),
            padding: EdgeInsets.all(20.0),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              color: Color.fromRGBO(37, 37, 37, 1),
            ),
            child: Row(
              children: [
                Expanded(
                  flex: 10,
                  child: Text(
                    'Название продукта',
                    style: TextStyle(color: Colors.white, fontSize: 18),
                  ),
                ),
                Expanded(
                  flex: 1,
                  child: FlatButton(
                    padding: const EdgeInsets.all(0),
                    child: Icon(
                      Icons.star_border,
                      color: Colors.white,
                    ),
                    onPressed: () {
                      _showErrorDialog('ОЙ...',
                          'К сожалению эта функция еще недоступна. Мы делаем всё, что бы она появилась в близжайшее время.');
                    },
                  ),
                )
              ],
            ),
          ),
          Container(
              margin: EdgeInsets.all(10.0),
              padding: EdgeInsets.all(20.0),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                color: Color.fromRGBO(37, 37, 37, 1),
              ),
              child: Column(
                children: [
                  TextField(
                    controller: null,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                        labelText: 'Размер порции',
                        labelStyle: TextStyle(color: Colors.white),
                        fillColor: Colors.white),
                    style: TextStyle(color: Colors.white),
                  ),
                  Theme(
                    data: Theme.of(context).copyWith(
                      canvasColor: Color.fromRGBO(37, 37, 37, 1),
                    ),
                    child: DropdownButton(
                      style: TextStyle(
                        color: Colors.white,
                        fontFamily: 'Open Sans',
                      ),
                      items: [
                        DropdownMenuItem(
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
                        ),
                        DropdownMenuItem(
                          value: "9",
                          child: Text(
                            "грамм",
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
                  color: Color.fromRGBO(59, 213, 91, 1),
                  textColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 15.0),
                  child: new Text(
                    'Сохранить',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(18.0)),
                  onPressed: () {
                    _showErrorDialog('ОЙ...',
                        'К сожалению эта функция еще недоступна. Мы делаем всё, что бы она появилась в близжайшее время.');
                  })),
          Container(
            margin: EdgeInsets.all(10.0),
            padding: EdgeInsets.all(20.0),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              color: Color.fromRGBO(37, 37, 37, 1),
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
                            style: TextStyle(color: Colors.white),
                          ),
                          Text(
                            '68',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                                color: Colors.green,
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
                            style: TextStyle(color: Colors.white),
                          ),
                          Text(
                            '4,65',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                                color: Colors.green,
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
                            style: TextStyle(color: Colors.white),
                          ),
                          Text(
                            '0,49',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                                color: Colors.green,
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
                            style: TextStyle(color: Colors.white),
                          ),
                          Text(
                            '5,51',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                                color: Colors.green,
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
              color: Color.fromRGBO(37, 37, 37, 1),
            ),
            child: Column(
              children: [
                Container(
                  margin: const EdgeInsets.fromLTRB(0, 0, 0, 20),
                  child: Text(
                    'Питательные ценности',
                    textAlign: TextAlign.left,
                    style: TextStyle(color: Colors.white, fontSize: 18),
                  ),
                ),
                Row(
                  children: [
                    Expanded(
                      flex: 2,
                      child: Text(
                        'Размер порции',
                        style: TextStyle(
                            color: Colors.white, fontWeight: FontWeight.bold),
                      ),
                    ),
                    Expanded(
                      flex: 1,
                      child: Text(
                        '100 грамм',
                        textAlign: TextAlign.right,
                        style: TextStyle(color: Colors.white),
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
                        'Энергитическая ценность',
                        style: TextStyle(
                            color: Colors.white, fontWeight: FontWeight.bold),
                      ),
                    ),
                    Expanded(
                      flex: 1,
                      child: Text(
                        '68 ККал',
                        textAlign: TextAlign.right,
                        style: TextStyle(color: Colors.white),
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
                            color: Colors.white, fontWeight: FontWeight.bold),
                      ),
                    ),
                    Expanded(
                      flex: 1,
                      child: Text(
                        '4,65 гр.',
                        textAlign: TextAlign.right,
                        style: TextStyle(color: Colors.white),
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
                            color: Colors.white, fontStyle: FontStyle.italic),
                      ),
                    ),
                    Expanded(
                      flex: 1,
                      child: Text(
                        '1,432 гр.',
                        textAlign: TextAlign.right,
                        style: TextStyle(color: Colors.white),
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
                            color: Colors.white, fontStyle: FontStyle.italic),
                      ),
                    ),
                    Expanded(
                      flex: 1,
                      child: Text(
                        '1,787 гр.',
                        textAlign: TextAlign.right,
                        style: TextStyle(color: Colors.white),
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
                            color: Colors.white, fontStyle: FontStyle.italic),
                      ),
                    ),
                    Expanded(
                      flex: 1,
                      child: Text(
                        '0,620 гр.',
                        textAlign: TextAlign.right,
                        style: TextStyle(color: Colors.white),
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
                            color: Colors.white, fontWeight: FontWeight.bold),
                      ),
                    ),
                    Expanded(
                      flex: 1,
                      child: Text(
                        '0,49 гр.',
                        textAlign: TextAlign.right,
                        style: TextStyle(color: Colors.white),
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
                            color: Colors.white, fontWeight: FontWeight.bold),
                      ),
                    ),
                    Expanded(
                      flex: 1,
                      child: Text(
                        '0 гр.',
                        textAlign: TextAlign.right,
                        style: TextStyle(color: Colors.white),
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
                            color: Colors.white, fontWeight: FontWeight.bold),
                      ),
                    ),
                    Expanded(
                      flex: 1,
                      child: Text(
                        '5,51 гр.',
                        textAlign: TextAlign.right,
                        style: TextStyle(color: Colors.white),
                      ),
                    )
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
      backgroundColor: Colors.black,
    );
  }

  Future<void> _showErrorDialog(String title, String text) async {
    return showDialog<void>(
      context: context,
      barrierDismissible: false, // user must tap button!
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: Color.fromRGBO(37, 37, 37, 1),
          title: Text(
            title,
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
          ),
          content: SingleChildScrollView(
            child: ListBody(
              children: <Widget>[
                Text(text, style: TextStyle(color: Colors.white)),
              ],
            ),
          ),
          actions: <Widget>[
            FlatButton(
              textColor: Colors.green,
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
