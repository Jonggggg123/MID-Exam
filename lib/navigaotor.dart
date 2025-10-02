import 'package:app_flutter/pages/step_one.dart';
import 'package:app_flutter/pages/step_three.dart';
import 'package:app_flutter/pages/step_two.dart';
import 'package:flutter/material.dart';




class MainNavigationPage extends StatefulWidget {
  @override
  _MainNavigationPageState createState() => _MainNavigationPageState();
}

class _MainNavigationPageState extends State {
  int _selectedIndex = 2;
  PageController _pageController = PageController(initialPage: 1);

  get onPageChanged => null;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView(
        controller: _pageController,

        children: [
          StepOne(), //0
          StepTwo(), //1
          StepThree(), //2
        ],
        onPageChanged: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: _selectedIndex,
        onTap: _onTabTapped,
        selectedItemColor: Colors.green,
        unselectedItemColor: Colors.white,
        elevation: 8.0,
        backgroundColor: Colors.black,


        items: [
          BottomNavigationBarItem(icon: Icon(Icons.computer), label: 'Step 1'),
          BottomNavigationBarItem(icon: Icon(Icons.account_balance), label: 'Step 2'),
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Step 3'),

        ],
      ),
    );
  }

  void _onTabTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
    _pageController.animateToPage(
      index,
      duration: Duration(milliseconds: 300),
      curve: Curves.bounceInOut,
    );
  }

  @override
  void dispose(){
    _pageController.dispose();
    super.dispose();

  }
}
