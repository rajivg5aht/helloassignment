import 'package:assignment5/screens/arithmetic_screen.dart';
import 'package:assignment5/screens/image_screen.dart';
import 'package:assignment5/screens/pallindrom_screen.dart';
import 'package:assignment5/screens/simple_interest_screen.dart';
import 'package:flutter/material.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int _selectedIndex = 0;
  List<Widget> Screens = [
    const ArithmeticScreen(),
    const ImageScreen(),
    const PallindromScreen(),
    const SimpleInterestScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Dashboard Screen",
      style: TextStyle(
      fontFamily: 'OpenSans-Italic',
      fontSize: 20),
      ),
      ),
      body: Screens[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.calculate),
            label: "Arithmetic",
          ),
          BottomNavigationBarItem(icon: Icon(Icons.image), label: "Image"),
          BottomNavigationBarItem(icon: Icon(Icons.margin), label: "Pallindro"),
          BottomNavigationBarItem(
            icon: Icon(Icons.money),
            label: "Simple Interest",
          ),
        ],
        backgroundColor: const Color.fromARGB(255, 58, 70, 79),
        unselectedItemColor: Colors.yellow,
        selectedItemColor: Colors.green,
        currentIndex: _selectedIndex,

        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
      ),
    );
  }
}
