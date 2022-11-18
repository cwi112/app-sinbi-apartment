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
      const PageVisitCar(),
      const PageMyHome(),
    ];
    final _kBottmonNavBarItems = <BottomNavigationBarItem>[
      const BottomNavigationBarItem(icon: Icon(Icons.domain, color: Color.fromRGBO(50, 50, 50, 25)), label: 'Home'),
      const BottomNavigationBarItem(icon: Icon(Icons.card_travel, color: Color.fromRGBO(50, 50, 50, 25)), label: 'Resident \nRounge'),
      const BottomNavigationBarItem(icon: Icon(Icons.car_crash_sharp, color: Color.fromRGBO(50, 50, 50, 25)), label: 'Visit Car'),
      const BottomNavigationBarItem(icon: Icon(Icons.people_alt_sharp, color: Color.fromRGBO(50, 50, 50, 25)), label: 'MyPage'),
    ];
    assert(_kTabPages.length == _kBottmonNavBarItems.length);
    final bottomNavBar = BottomNavigationBar(
      unselectedFontSize: 11,
      selectedFontSize: 13,
      selectedItemColor: Color.fromRGBO(50, 50, 50, 25),
      backgroundColor: Color.fromRGBO(225, 243, 255, 100),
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