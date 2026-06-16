import 'package:flutter/material.dart';
import 'package:flutter_application/async_module/api_app.dart';
import 'gridStyle_logic.dart';
import 'dark_logic.dart';
import 'package:provider/provider.dart';

Widget apiProvider() {
  return MultiProvider(
    providers: [
      ChangeNotifierProvider(create: (_) => GridStyleLogic()),
      ChangeNotifierProvider(create: (_) => DarkLogic()),
    ],
    child: ApiApp(),
  );
}