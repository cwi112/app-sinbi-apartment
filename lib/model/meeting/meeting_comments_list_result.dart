import 'package:app_sinbi_apartment/model/meeting/meeting_comments_list_item.dart';

class MeetingCommentsListResult {
  bool isSuccess;
  int code;
  String msg;
  int totalItemCount;
  int totalPage;
  int currentPage;
  List<MeetingCommentsListItem> list;

  MeetingCommentsListResult(
      this.isSuccess,
      this.code,
      this.msg,
      this.totalItemCount,
      this.totalPage,
      this.currentPage,
      this.list
      );

  factory MeetingCommentsListResult.fromJson(Map<String, dynamic> json) {
    return MeetingCommentsListResult(
        json['isSuccess'],
        json['code'],
        json['msg'],
        json['totalItemCount'],
        json['totalPage'],
        json['currentPage'],
        json['list'] == null ? [] : (json['list'] as List).map((e) => MeetingCommentsListItem.fromJson(e)).toList()
    );
  }
}