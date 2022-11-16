import 'package:app_sinbi_apartment/components/component_main_text.dart';
import 'package:app_sinbi_apartment/components/component_title_design.dart';
import 'package:app_sinbi_apartment/functions/token_lib.dart';
import 'package:flutter/material.dart';

class PageHome extends StatefulWidget {
  const PageHome({Key? key}) : super(key: key);

  @override
  State<PageHome> createState() => _PageHomeState();
}

class _PageHomeState extends State<PageHome> {
  Future<void> _logout(BuildContext context) async {
    // functions/token_lib.dart 에서 만든 로그아웃 기능 호출
    TokenLib.logout(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        scrollDirection: Axis.vertical,
        child: Column(
          children: [
            Row(
              children: [
                ComponentTitleDesign(title: '그랑시티자이'),
                SizedBox(width: 190),
                Container(
                  margin: EdgeInsets.fromLTRB(0, 50, 0, 0),
                  child: IconButton(
                      onPressed: () {
                        _logout(context);
                      },
                      icon: Icon(Icons.logout_rounded)
                  ),
                )
              ],
            ),
            SizedBox(height: 100),
            ComponentMainText(),
          ],
        ),
      ),
      backgroundColor: Colors.white,
    );
  }
}
