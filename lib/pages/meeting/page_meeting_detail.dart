import 'package:app_sinbi_apartment/components/component_cupertino.dart';
import 'package:app_sinbi_apartment/components/component_notification.dart';
import 'package:app_sinbi_apartment/model/meeting/meeting_detail_item.dart';
import 'package:app_sinbi_apartment/repository/repo_meeting.dart';
import 'package:bot_toast/bot_toast.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class PageMeetingDetail extends StatefulWidget {
  const PageMeetingDetail({super.key, required this.meetingId});
  final int meetingId;

  @override
  State<PageMeetingDetail> createState() => _PageMeetingDetailState();
}

class _PageMeetingDetailState extends State<PageMeetingDetail> {
  MeetingDetailItem _detailItem = MeetingDetailItem(0, '', '', '', DateTime.now());
  final DateFormat dateFormat = DateFormat('yyyy-MM-dd HH:mm:ss');
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _loadDetail();
  }
  Future<void> _loadDetail() async {
    BotToast.showCustomLoading(toastBuilder: (cancelFunc) {
      return ComponentCupertino(cancelFunc: cancelFunc);
    });

    await RepoMeeting().getMeetingDetail(widget.meetingId).then((res) {
      BotToast.closeAllLoading();

      setState(() {
        _detailItem = res.data;
      });
    }).catchError((err) {
      BotToast.closeAllLoading();

      ComponentNotification(
        success: false,
        title: '상세정보 불러오기 실패',
        subTitle: '네트워크가 원활하지 않거나 \n 데이터가 없습니다.',
      ).call();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: this._scaffoldKey,
      appBar: AppBar(
        title: Text('상세정보 ', style: TextStyle(color: Colors.black)),
        backgroundColor: Colors.white,
        centerTitle: true,
        automaticallyImplyLeading: true,
        iconTheme: IconThemeData(color: Colors.black),
        elevation: 0,
      ),
      body: GestureDetector(
        onTap: () {
          FocusManager.instance.primaryFocus?.unfocus();
        },
        child: SingleChildScrollView(
          scrollDirection: Axis.vertical,
          child: Column(
            children: [
              Container(
                margin: EdgeInsets.fromLTRB(20, 30, 0, 0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('${_detailItem.title}',
                        style: TextStyle(
                            fontSize: 20,
                            letterSpacing: 1.0,
                            fontWeight: FontWeight.w600)),
                  ],
                ),
              ),
              Container(
                margin: EdgeInsets.fromLTRB(20, 5, 0, 0),
                child: Row(
                  children: [
                    Text('${_detailItem.residentFullName}',
                        style: TextStyle(color: Colors.grey))
                  ],
                ),
              ),
              SizedBox(height: 20),
              Container(
                margin: EdgeInsets.fromLTRB(0, 0, 10, 0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Text(dateFormat.format(_detailItem.dateCreate),
                        style: TextStyle(color: Colors.grey, fontSize: 12))
                  ],
                ),
              ),
              SizedBox(height: 50),
              Container(
                margin: EdgeInsets.fromLTRB(20, 0, 0, 0),
                child: Row(
                  children: [
                    Container(
                      width: 300,
                      child: Text('${_detailItem.content}'),
                    )
                  ],
                ),
              ),
              SizedBox(height: 100),
              Container(
                width: 410,
                height: 35,
                decoration: BoxDecoration(
                    border: Border(
                        top: BorderSide(color: Colors.grey),
                        bottom: BorderSide(color: Colors.grey))),
                child: Row(
                  children: [
                    const Text('    댓글 '),
                    // Text('${_totalItemCount}개',
                    //     style: TextStyle(color: Colors.green)),
                    SizedBox(width: 270),
                    // TextButton(
                    //   onPressed: () => this
                    //       ._scaffoldKey
                    //       .currentState
                    //       ?.showBottomSheet((ctx) => _buildBottomSheet(ctx)),
                    //   child: const Text('댓글쓰기'),
                    // ),
                  ],
                ),
              ),
              const SizedBox(height: 5),
              //_buildBody(),
            ],
          ),
        ),
      ),
      backgroundColor: Colors.white,
    );
  }
}
