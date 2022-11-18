import 'package:app_sinbi_apartment/components/component_complain_list.dart';
import 'package:app_sinbi_apartment/components/component_count_title.dart';
import 'package:app_sinbi_apartment/components/component_cupertino.dart';
import 'package:app_sinbi_apartment/components/component_notification.dart';
import 'package:app_sinbi_apartment/components/component_refresh_button.dart';
import 'package:app_sinbi_apartment/components/component_title_design.dart';
import 'package:app_sinbi_apartment/config/config_color.dart';
import 'package:app_sinbi_apartment/model/complain/complain_list_item.dart';
import 'package:app_sinbi_apartment/pages/complain/page_complain_detail.dart';
import 'package:app_sinbi_apartment/pages/complain/page_set_complain.dart';
import 'package:app_sinbi_apartment/pages/complain/page_tab_view_complete.dart';
import 'package:app_sinbi_apartment/pages/complain/page_tab_view_ongoing.dart';
import 'package:app_sinbi_apartment/pages/complain/page_tab_view_received.dart';
import 'package:app_sinbi_apartment/repository/repo_complain.dart';
import 'package:flutter/material.dart';
import 'package:bot_toast/bot_toast.dart';

class PageComplain extends StatefulWidget {
  const PageComplain({super.key});


  @override
  State<PageComplain> createState() => _PageComplainState();
}

class _PageComplainState extends State<PageComplain> with SingleTickerProviderStateMixin {
  final _scrollController = ScrollController();
  List<ComplainListItem> _list = [];
  late TabController _tabController;
  int _totalItemCount = 0;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
    _loadList();
  }

  Future<void> _loadList() async {
    BotToast.showCustomLoading(toastBuilder: (cancelFunc) {
      return ComponentCupertino(cancelFunc: cancelFunc);
    });

    await RepoComplain().getList().then((res) {
      BotToast.closeAllLoading();

      setState(() {
        _list = res.list;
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        //scrollDirection: Axis.vertical,
        child: Column(
            children: [
              ComponentTitleDesign(title: '민원창구'),
              SizedBox(height: 15),
              Container(
                margin: EdgeInsets.fromLTRB(10, 0, 0, 0),
                child: Row(
                  children: [
                    Icon(Icons.info_outline_rounded, size: 12, color: Colors.blue),
                    SizedBox(width: 5),
                    Text('민원창구 게시판 입니다. 아파트 민원만 작성해 주세요.', style: TextStyle(color: Colors.grey, fontSize: 12),),
                  ],
                ),
              ),
          DefaultTabController(
                length: 4, // length of tabs
                initialIndex: 0,
                child: Column(
                    children: <Widget>[
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          TextButton(
                              onPressed: () async {
                                await Navigator.push(
                                    context,
                                    MaterialPageRoute(builder:
                                        (context) => PageSetComplain())).then((value) => {
                                          setState(() {
                                            _loadList();
                                          })
                                });
                              },
                              child: Text('글쓰기')
                          )
                        ],
                      ),
                      Container(
                        color: Colors.white,
                        margin: const EdgeInsets.fromLTRB(10, 0, 10, 0),
                        child: TabBar(
                          labelColor: Colors.black,
                          unselectedLabelColor: Colors.grey,
                          indicatorColor: Colors.blue,
                          tabs: [
                            Tab(text: '모든민원'),
                            Tab(text: '접수'),
                            Tab(text: '진행'),
                            Tab(text: '완료'),
                          ],
                        ),
                      ),
                      Container(
                          margin: const EdgeInsets.fromLTRB(10, 0, 10, 0),
                          height: 700, //height of TabBarView
                          child: TabBarView(
                            physics: NeverScrollableScrollPhysics(),
                              children: [
                            _buildAllList(),
                            PageTabViewReceived(),
                            PageTabViewOngoing(),
                            PageTabViewComplete(),
                          ]
                          )
                      ),
                    ])),
        ]),
      ),
      backgroundColor: Colors.white,
    );
  }

  Widget _buildAllList() {
    return SingleChildScrollView(
      child: Column(
        children: [
          Container(
            child: ComponentCountTitle(icon: Icons.account_box, count: _totalItemCount, unitName: '건', itemName: '민원'),
          ),
          ListView.builder(
                  controller: _scrollController,
                  physics: NeverScrollableScrollPhysics(),
                  shrinkWrap: true,
                  itemCount: _list.length,
                  itemBuilder: (_, index) => ComponentComplainList(
                      complainListItem: _list[index],
                      callback: () async {
                        await Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => PageComplainDetail(
                                    complainId: _list[index].complainId)));
                      })),
        ],
      ),
    );
  }
}

