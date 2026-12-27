import 'package:flutter/material.dart';
import 'package:studie/screens/home/libary_screen.dart';
import 'package:studie/screens/home/setting_screen.dart';

class navbar extends StatefulWidget {
  @override
  State<navbar> createState() => _navbarState();
}

class _navbarState extends State<navbar> {
  int screenindex = 0;

  List pages = [LibaryScreen(), SettingScreen()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[screenindex],

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: screenindex,
        onTap: (value) {
          setState(() {
            screenindex = value;
          });
        },
        items: [
          BottomNavigationBarItem(
            activeIcon: ImageIcon(AssetImage('assets/images/icon.png')),
            icon: ImageIcon(AssetImage('assets/images/notactivelibicon.png')),
            label: 'Libary',
          ),
          BottomNavigationBarItem(
             activeIcon: ImageIcon(
              AssetImage('assets/images/activesettingicon.png'),
            ),
            icon: ImageIcon(AssetImage('assets/images/setting icon.png')),
            label: 'Settings',
          ),
        ],
      ),

      floatingActionButton: FloatingActionButton(
        backgroundColor: Color(0xff3457D5),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadiusGeometry.circular(9999),
          side: BorderSide(color: Colors.black26),
        ),
        onPressed: null,
        child: Icon(Icons.add, color: Colors.white, size: 32, weight: 13),
      ),
    );
  }
}
