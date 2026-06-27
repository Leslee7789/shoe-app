import 'package:flutter/material.dart';
import 'package:google_nav_bar/google_nav_bar.dart';
import 'package:sneaker_hub/settings_page.dart';
import 'package:sneaker_hub/shop_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;
void navigateBottomBar(int index){
  setState(() {
    _selectedIndex = index;
  });
}


  final List<Widget> _pages =  [
    ShopPage(),
    CartPage(),

    
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: Container(
        child: GNav(
          onTabChange: (index) => navigateBottomBar(index) ,
          mainAxisAlignment: MainAxisAlignment.center,
          activeColor: Colors.grey.shade700,
          tabs: [
           GButton(icon:  Icons.home, text: 'Shop'),
GButton(icon:Icons.settings, text: 'Settings'),
          ],
        ),

      ) ,
      body:  _pages[_selectedIndex],
    );
  }
}