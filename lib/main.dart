import 'package:app_sinbi_apartment/pages/example.dart';
import 'package:app_sinbi_apartment/pages/page_index.dart';
import 'package:app_sinbi_apartment/pages/page_login.dart';
import 'package:bot_toast/bot_toast.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';


void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate
      ],
      builder: BotToastInit(),
      navigatorObservers: [
        BotToastNavigatorObserver()
      ],
      theme: ThemeData(

        primarySwatch: Colors.blue,
      ),
      home: const PageLogin(),
    );
  }
}
