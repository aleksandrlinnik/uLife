import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:u_life/token.dart';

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
  final TextEditingController _search = new TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Container(
        padding: const EdgeInsets.all(15.0),
        child: ListView(children: [
          TextField(
            controller: _search,
            onChanged: getsearch_info(),
            decoration:
                new InputDecoration(labelText: 'Введите название продукта'),
          ),
        ]));
  }

  Future getsearch_info() async {
    String token = await read_token('token');
    if (_search.text.isEmpty) {
      search = "";
    } else {
      search = _search.text;
    }
    search = Uri.encodeQueryComponent(search);

    var g = await http.get(
        MyApp.URL +
            '/' +
            Uri(queryParameters: <String, String>{
              'token': token,
              'q': search,
            }).toString(),
        headers: <String, String>{
          'Content-Type': 'application/json; charset=UTF-8',
        });
  }
}
