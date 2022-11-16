import 'package:app_sinbi_apartment/components/component_title_design.dart';
import 'package:flutter/material.dart';

class PageNews extends StatefulWidget {
  const PageNews({Key? key}) : super(key: key);

  @override
  State<PageNews> createState() => _PageNewsState();
}

class _PageNewsState extends State<PageNews> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            ComponentTitleDesign(title: '아파트 소식'),
            SizedBox(height: 15),
            Container(
              margin: EdgeInsets.fromLTRB(20, 0, 0, 0),
              child: Row(
                children: [
                  Icon(Icons.info_outline_rounded, size: 12, color: Colors.blue),
                  SizedBox(width: 5),
                  Text('우리아파트의 다양한 소식들을 놓치지 말고 확인하세요.', style: TextStyle(color: Colors.grey, fontSize: 12),),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
