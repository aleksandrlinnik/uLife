import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

// ignore: non_constant_identifier_names
void write_storage(String key, String value) async {
  final storage = new FlutterSecureStorage();
  await storage.write(key: key, value: value);
}

// ignore: non_constant_identifier_names
Future<String> read_storage(String key) async {
  String s;
  try {
    final storage = new FlutterSecureStorage();
    s = await storage.read(key: key);
  } catch (e) {
    print(e);
  }
  return s;
}

// ignore: non_constant_identifier_names
void delete_storage(String key) async {
  final storage = new FlutterSecureStorage();
  await storage.delete(key: key);
}
