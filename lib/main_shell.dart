import 'package:development/app_screens/history_page.dart';
import 'package:development/app_screens/home_page.dart';
import 'package:development/app_screens/settings_page.dart';
import 'package:development/app_screens/stats_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {

  int _selectedIndex = 0;

  void _onItemTapped (int index) {
    setState(() {
      _selectedIndex = index;
    });
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _selectedIndex,
        children: [
          HomePage(),
          HistoryPage(),
          StatsPage(),
          SettingsPage(),
        ],
      ),

      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.white,
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        items: [
          //home page icon
          BottomNavigationBarItem(
            icon: (_selectedIndex == 0) ?
                SvgPicture.asset("assets/images/home_selected.svg")
                : SvgPicture.asset('assets/images/home_unselected.svg'),
            label: '',
          ),

          //history page icon
          BottomNavigationBarItem(
            icon: (_selectedIndex == 1) ?
            SvgPicture.asset("assets/images/history_selected.svg")
                : SvgPicture.asset('assets/images/history_unselected.svg'),
            label: '',
          ),

          //stats page
          BottomNavigationBarItem(
            icon: (_selectedIndex == 2) ?
            SvgPicture.asset("assets/images/stats_selected.svg")
                : SvgPicture.asset('assets/images/stats_unselected.svg'),
            label: '',
          ),

          //settings page
          BottomNavigationBarItem(
            icon: (_selectedIndex == 3) ?
            SvgPicture.asset("assets/images/settings_selected.svg")
                : SvgPicture.asset('assets/images/settings_unselected.svg'),
            label: '',
          ),
        ],
      ),
    );
  }
}
