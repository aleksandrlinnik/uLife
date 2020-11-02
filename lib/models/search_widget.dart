import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:u_life/token.dart';
import 'package:u_life/models/search_products.dart';

import '../main.dart';

class Search extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: const Center(
          child: Text('Добавить продукт'),
        ),
        actions: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
          ),
        ],
      ),
      body: SearchList(),
      backgroundColor: Colors.black,
    );
  }
}

String search = '';

class SearchList extends StatefulWidget {
  @override
  _SearchState createState() => _SearchState();
}

class _SearchState extends State<SearchList> {
  static List<Product> product_list = List<Product>();

  final TextEditingController _search = new TextEditingController();

  Widget foo() {
    if (product_list.length == 0 || search == '') {
      return Container();
    } else {
      return Container(
        margin: EdgeInsets.all(10.0),
        padding: EdgeInsets.all(20.0),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color: Color.fromRGBO(37, 37, 37, 1),
        ),
        child: ListView.builder(
            shrinkWrap: true,
            itemCount: product_list?.length ?? 0,
            physics: NeverScrollableScrollPhysics(),
            itemBuilder: (BuildContext context, int index) {
              return Container(
                padding: const EdgeInsets.symmetric(vertical: 2.0),
                decoration: BoxDecoration(
                  border: Border(
                      bottom: BorderSide(color: Colors.white38, width: 1.0)),
                ),
                child: FlatButton(
                  child: Container(
                    width: double.infinity,
                    child: Text(
                      '${product_list[index].title}',
                      style: TextStyle(fontSize: 14, color: Colors.white),
                      textAlign: TextAlign.left,
                    ),
                  ),
                  onPressed: () {
                    _showErrorDialog('${product_list[index].title}',
                        '${product_list[index].uuid}');
                  },
                ),
              );
            }),
      );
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
            color: Color.fromRGBO(37, 37, 37, 1),
          ),
          child: TextField(
            controller: _search,
            onChanged: getsearch_info,
            decoration: InputDecoration(
                labelText: 'Введите название продукта',
                labelStyle: TextStyle(color: Colors.white),
                fillColor: Colors.white),
            style: TextStyle(color: Colors.white),
          ),
        ),
        /*конец поля для ввода*/
        /*начало списка*/
        foo()
        /*конец списка*/
      ],
    );
  }

  void getsearch_info(String value) async {
    String token = await read_token('token');
    if (_search.text.isEmpty) {
      search = "";
    } else {
      search = _search.text;
    }
    var g = await http.get(
        MyApp.URL +
            '/products/search' +
            Uri(queryParameters: <String, String>{
              'token': token,
              'q': value,
            }).toString(),
        headers: <String, String>{
          'Content-Type': 'application/json; charset=UTF-8',
        });

    var f = productFromJson(g.body);

    setState(() {
      _SearchState.product_list = f;
    });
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
