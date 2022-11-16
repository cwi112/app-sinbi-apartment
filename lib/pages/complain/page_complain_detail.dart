import 'package:app_sinbi_apartment/components/component_cupertino.dart';
import 'package:app_sinbi_apartment/components/component_detail_comments.dart';
import 'package:app_sinbi_apartment/components/component_notification.dart';
import 'package:app_sinbi_apartment/model/complain/complain_comments_item.dart';
import 'package:app_sinbi_apartment/model/complain/complain_detail_item.dart';
import 'package:app_sinbi_apartment/repository/repo_complain.dart';
import 'package:app_sinbi_apartment/repository/repo_complain_comments.dart';
import 'package:bot_toast/bot_toast.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class PageComplainDetail extends StatefulWidget {
  const PageComplainDetail({super.key, required this.complainId});

  final int complainId;
  @override
  State<PageComplainDetail> createState() => _PageComplainDetailState();
}

class _PageComplainDetailState extends State<PageComplainDetail> {
  ComplainDetailItem _item = ComplainDetailItem(0, '', '', '', DateTime.now());
  List<ComplainCommentsItem> _listComments = [];
  final _scrollController = ScrollController();
  int _totalItemCount = 0;

  final DateFormat dateFormat = DateFormat('yyyy-MM-dd HH:mm:ss');

  @override
  void initState() {
    super.initState();
    _loadComments();
    _loadDetail();
  }

  Future<void> _loadComments() async {
    BotToast.showCustomLoading(toastBuilder: (cancelFunc) {
      return ComponentCupertino(cancelFunc: cancelFunc);
    });

    await RepoComplainComments().getComments(widget.complainId).then((res) {
      BotToast.closeAllLoading();

      setState(() {
        _listComments = res.list;
        _totalItemCount = res.totalItemCount;
      });

    }).catchError((err) {
      BotToast.closeAllLoading();

      ComponentNotification(
        success: false,
        title: '불러오기 실패',
        subTitle: '네트워크가 원활하지 않거나 \n 데이터가 없습니다.',
      ).call();
    });

  }

  Future<void> _loadDetail() async {
    BotToast.showCustomLoading(toastBuilder: (cancelFunc) {
      return ComponentCupertino(cancelFunc: cancelFunc);
    });

    await RepoComplain().getDetail(widget.complainId).then((res) {
      BotToast.closeAllLoading();

      setState(() {
        _item = res.data;
      });

    }).catchError((err) {
      BotToast.closeAllLoading();

      ComponentNotification(
        success: false,
        title: '불러오기 실패',
        subTitle: '네트워크가 원활하지 않거나 \n 데이터가 없습니다.',
      ).call();

    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('민원창구', style: TextStyle(color: Colors.black),),
        backgroundColor: Colors.white,
        centerTitle: true,
        automaticallyImplyLeading: true,
        iconTheme: IconThemeData(color: Colors.black),
        elevation: 0,
      ),
      body: ListView(
        controller: _scrollController,
        children: [
          Column(
            children: [
              Container(
                margin: EdgeInsets.fromLTRB(20, 30, 0, 0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('${_item.title}', style: TextStyle(fontSize: 20, letterSpacing: 1.0, fontWeight: FontWeight.w600)),
                  ],
                ),
              ),
              Container(
                margin: EdgeInsets.fromLTRB(20, 5, 0, 0),
                child: Row(
                  children: [
                    Text('${_item.residentFullName}', style: TextStyle(color: Colors.grey))
                  ],
                ),
              ),
              SizedBox(height: 20),
              Container(
                margin: EdgeInsets.fromLTRB(0, 0, 10, 0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Text(dateFormat.format(_item.dateCreate), style: TextStyle(color: Colors.grey))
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
                      child: Text('${_item.content}'),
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
                          top: BorderSide(color : Colors.grey),
                          bottom: BorderSide(color : Colors.grey)
                      )
                  ),
                  child: Row(
                    children: [
                      const Text('    댓글 '),
                      Text(
                        '${_totalItemCount}개',
                        style: TextStyle(color: Colors.green),)
                    ],
                  ),
              ),
              _buildBody()
            ],
          ),
        ],
      ),
      backgroundColor: Colors.white,
    );
  }

  Widget _buildBody() {
    return SingleChildScrollView(
      child: Column(
        children: [
          ListView.builder(
              physics: NeverScrollableScrollPhysics(),
              shrinkWrap: true,
              itemCount: _listComments.length,
              itemBuilder: (_, index) => ComponentDetailComments(
                  commentsItem: _listComments[index],
              )
          ),
        ],
      ),
    );
  }
}
