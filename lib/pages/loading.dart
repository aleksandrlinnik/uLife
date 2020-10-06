import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:u_life/pages/login.dart';
import 'package:u_life/pages/home.dart';

class LoadingPage extends StatefulWidget {
  @override
  _LoadingPageState createState() => _LoadingPageState();
}

class _LoadingPageState extends State<LoadingPage> {
  @override
  Widget build(BuildContext context) {
    //var dj = createAlbum('quidem molestiae enim');
    //print(dj);
    //createAlbum(null);
    //storeg();
    return Container(
      color: Colors.green,
      child: Center(
        child: Image.network(
          'https://static.tildacdn.com/tild3336-6630-4333-a430-333438343232/-PL-.png',
          fit: BoxFit.cover,
          height: 100,
        ),
      ),
    );
  }
}

/*storeg() async {
  final storage = new FlutterSecureStorage();
  await storage.write(key: '1', value: 'hello');
  print(await storage.read(key: '1'));
}*/

//var name = Uri.encodeQueryComponent('John');
/*Future createAlbum(String title) async {
  var g = await http.post(
    'https://jsonplaceholder.typicode.com/albums',
    headers: <String, String>{
      'Content-Type': 'application/json; charset=UTF-8',
    },
    body: jsonEncode(<String, String>{
      'title': title,
    }),
  );

  print(g.body);
}*/
