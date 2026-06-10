import 'package:flutter/material.dart';
import 'package:ite_store/app.dart';
import 'package:ite_store/app/config.dart';

void main() {
  Config().env = 'PROD';
  runApp(App());
}
