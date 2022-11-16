import 'package:app_sinbi_apartment/pages/complain/page_complain.dart';
import 'package:app_sinbi_apartment/pages/myhome/page_my_home.dart';
import 'package:app_sinbi_apartment/pages/page_home.dart';
import 'package:app_sinbi_apartment/pages/visitcar/page_visit_car.dart';
import 'package:flutter/material.dart';


class PageIndex extends StatefulWidget {
  const PageIndex({Key? key}) : super(key: key);

  @override
  State<StatefulWidget> createState() => _PageIndexState();
}

class _PageIndexState extends State<PageIndex> {
  int _currentTabIndex = 0;

  @override
  Widget build(BuildContext context) {
    final _kTabPages = <Widget>[
      const PageHome(),
      const Text('asd'),
      const Text('asd'),
      const PageVisitCar(),
      const PageMyHome(),
    ];
    final _kBottmonNavBarItems = <BottomNavigationBarItem>[
      const BottomNavigationBarItem(icon: Icon(Icons.home_outlined, color: Colors.white), label: '우리아파트'),
      const BottomNavigationBarItem(icon: Icon(Icons.alarm, color: Colors.white), label: '입주민\n라운지'),
      const BottomNavigationBarItem(icon: Icon(Icons.trip_origin, color: Colors.white), label: '전자투표'),
      const BottomNavigationBarItem(icon: Icon(Icons.person_outline, color: Colors.white), label: '방문차량'),
      const BottomNavigationBarItem(icon: Icon(Icons.person_outline, color: Colors.white), label: '우리집'),
    ];
    assert(_kTabPages.length == _kBottmonNavBarItems.length);
    final bottomNavBar = BottomNavigationBar(
      backgroundColor: Colors.blueGrey,
      elevation: 0,
      items: _kBottmonNavBarItems,
      currentIndex: _currentTabIndex,
      type: BottomNavigationBarType.fixed,
      onTap: (int index) {
        setState(() {
          _currentTabIndex = index;
        });
      },
    );
    return Scaffold(
      body: _kTabPages[_currentTabIndex],
      bottomNavigationBar: bottomNavBar,
    );
  }
}