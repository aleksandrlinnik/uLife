import 'package:flutter/material.dart';
/*import 'package:u_life/pages/login.dart';
import 'package:u_life/pages/home.dart';*/

class LoadingPage extends StatefulWidget {
  @override
  _LoadingPageState createState() => _LoadingPageState();
}

class _LoadingPageState extends State<LoadingPage> {
  @override
  Widget build(BuildContext context) {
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
