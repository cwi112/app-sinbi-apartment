import 'package:app_sinbi_apartment/components/component_main_text.dart';
import 'package:app_sinbi_apartment/components/component_title_design.dart';
import 'package:app_sinbi_apartment/functions/token_lib.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class PageHome extends StatefulWidget {
  const PageHome({Key? key}) : super(key: key);

  @override
  State<PageHome> createState() => _PageHomeState();
}

class _PageHomeState extends State<PageHome> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        scrollDirection: Axis.vertical,
        child: Column(
          children: [
            Row(
              children: const [
                ComponentTitleDesign(title: '그랑시티자이'),
                SizedBox(width: 190),
              ],
            ),
            const SizedBox(height: 100),
            const ComponentMainText(),
          ],
        ),
      ),
      backgroundColor: Colors.white,
    );
  }
}
