import 'package:flutter/material.dart';
import 'package:client_app/app.dart';
import 'package:client_app/di.dart' as di;

void main() {
  di.init();
  runApp(const App());
}
