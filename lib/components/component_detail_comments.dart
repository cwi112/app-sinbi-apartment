import 'package:app_sinbi_apartment/config/config_color.dart';
import 'package:app_sinbi_apartment/model/complain/complain_comments_item.dart';
import 'package:flutter/material.dart';


class ComponentDetailComments extends StatelessWidget {
  const ComponentDetailComments({super.key, required this.commentsItem});

  final ComplainCommentsItem commentsItem;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          height: 55,
          margin: EdgeInsets.fromLTRB(5, 0, 5, 0),
          child: ListTile(
            title: Text('${commentsItem.content}', style: TextStyle(fontSize: 15), textAlign: TextAlign.start,),
            subtitle: Text('${commentsItem.residentFullName}', style: TextStyle(color: Colors.grey, fontSize: 12), textAlign: TextAlign.start),
          ),
        ),
        Divider(thickness: 0.5)
      ],
    );
  }
}
