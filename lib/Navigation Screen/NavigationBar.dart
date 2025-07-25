import 'package:flutter/material.dart';
import 'package:explorersdials1/Categories Screens/CategoriesScreen.dart';
import 'package:explorersdials1/HomeScreen.dart';
import 'package:explorersdials1/ProfileScreen.dart';
class NavigationbarScreen extends StatefulWidget {
  const NavigationbarScreen({super.key});

  @override
  State<NavigationbarScreen> createState() => _NavigationbarScreenState();
}

class _NavigationbarScreenState extends State<NavigationbarScreen> {
  int _myIndex = 0;
  final List<Widget> widgetlist = [
    myHome(),
    Categoriesscreen(),
    Profilescreen()

  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: widgetlist[_myIndex],
        bottomNavigationBar: BottomNavigationBar(
            onTap:(index){
              setState(() {
                _myIndex = index;
              });

            },
            currentIndex: _myIndex,
            items:const[
          BottomNavigationBarItem(icon:Icon(Icons.home),label: "Home",),
          BottomNavigationBarItem(icon:Icon(Icons.category),label: "Categories",),
              BottomNavigationBarItem(icon:Icon(Icons.person),label: "Profile",),

            ] ),

    );

  }
}
