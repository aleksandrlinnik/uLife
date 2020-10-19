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
  static List<Item> product_list = List<Item>();

  final TextEditingController _search = new TextEditingController();

  @override
  Widget build(BuildContext context) {
    var textField = TextField(
      controller: _search,
      onChanged: getsearch_info,
      decoration: new InputDecoration(labelText: 'Введите название продукта'),
    );
    //product_list = new List<Item>();
    //getsearch_info("гречка");
    return Container(
        padding: const EdgeInsets.all(15.0),
        child: ListView(children: [
          textField,
          Container(
            child: ListView.builder(
                shrinkWrap: true,
                padding: const EdgeInsets.all(8),
                itemCount: product_list?.length ?? 0,
                itemBuilder: (BuildContext context, int index) {
                  return Container(
                    height: 50,
                    margin: EdgeInsets.all(2),
                    child: Center(
                        child: Text(
                      '${product_list[index].id} (${product_list[index].title})',
                      style: TextStyle(fontSize: 18),
                    )),
                  );
                  /*return Container(
                  height: 50,
                  margin: EdgeInsets.all(2),
                  color: msgCount[index]>=10? Colors.blue[400]:
                    msgCount[index]>3? Colors.blue[100]: Colors.grey,
                  child: Center(
                    child: Text('${names[index]} (${msgCount[index]})',
                      style: TextStyle(fontSize: 18),
                    )
                  ),
                );*/
                }),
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
              'q': value,
            }).toString(),
        headers: <String, String>{
          'Content-Type': 'application/json; charset=UTF-8',
        });

    print('g.body: ' + g.body);
    var f = itemFromJSON(g.body);
    /*for (var i = 0; i < f.length; i++) {
        _SearchState.product_list
            //print(f[i].title);
            product(f[i].title);
      //product(null);
    }*/
    setState(() {
      _SearchState.product_list = f;
    });
  }

  Widget product(String name) {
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
