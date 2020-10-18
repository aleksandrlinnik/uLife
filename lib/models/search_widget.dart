import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:u_life/token.dart';
import 'package:u_life/models/search_item.dart';

import '../main.dart';

class Search extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: const Center(
            child: Text('Добавить продукт'),
          ),
          actions: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
            ),
          ],
          backgroundColor: Colors.green,
        ),
        body: SearchList());
  }
}

String search = '';

class SearchList extends StatefulWidget {
  @override
  _SearchState createState() => _SearchState();
}

class _SearchState extends State<SearchList> {
  static ListView product_list;

  final TextEditingController _search = new TextEditingController();

  @override
  Widget build(BuildContext context) {
    var textField = TextField(
      controller: _search,
      onChanged: getsearch_info,
      decoration: new InputDecoration(labelText: 'Введите название продукта'),
    );
    return Container(
        padding: const EdgeInsets.all(15.0),
        child: ListView(children: [
          textField,
          Container(
            child: product_list,
          )
        ]));
  }

  void getsearch_info(String value) async {
    String token = await read_token('token');
    if (_search.text.isEmpty) {
      search = "";
    } else {
      search = _search.text;
    }
    print('search: ' + search);
    var g = await http.get(
        MyApp.URL +
            '/items/search' +
            Uri(queryParameters: <String, String>{
              'token': token,
              'q': search,
            }).toString(),
        headers: <String, String>{
          'Content-Type': 'application/json; charset=UTF-8',
        });

    print('g.body: ' + g.body);
    var f = itemFromJSON(g.body);
    ListView(
      children: [
        for (var i = 0; i < f.length; i++) {
          //print(f[i].title);
          product(f[i].title);
        }
      ],
    );
    //product(null);
  }

  product(String name) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 15.0),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(color: Colors.green, width: 1.0),
        ),
      ),
      child: Text(name),
    );
  }
}

class Item {
  final String id;
  final String title;

  Item(this.title, this.id);

  Item.fromJson(Map<String, dynamic> json)
      : id = json['id'],
        title = json['title'];

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
      };
}
