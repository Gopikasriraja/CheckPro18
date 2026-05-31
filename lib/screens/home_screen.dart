import 'package:flutter/material.dart';

import 'checklist_screen.dart';
import 'reports_screen.dart';
import 'profile_screen.dart';

class HomeScreen extends StatefulWidget {

  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() =>
      _HomeScreenState();
}

class _HomeScreenState
    extends State<HomeScreen> {

  int currentIndex = 0;

  final List<Widget> screens = [

    const ChecklistScreen(),

    const ReportsScreen(),

    const ProfileScreen(),
  ];

  final List<String> titles = [

    "Checklists",

    "Reports",

    "Profile",
  ];

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor:
          const Color(0xff121212),

      appBar: AppBar(

        backgroundColor:
            const Color(0xff1e1e2f),

        elevation: 0,

        centerTitle: true,

        title: Text(

          titles[currentIndex],

          style: const TextStyle(

            color: Colors.white,

            fontWeight:
                FontWeight.bold,
          ),
        ),
      ),

      body: AnimatedSwitcher(

        duration:
            const Duration(milliseconds: 300),

        child: screens[currentIndex],
      ),

      bottomNavigationBar: Container(

        decoration: const BoxDecoration(

          color: Color(0xff1e1e2f),

          borderRadius:
              BorderRadius.only(

            topLeft:
                Radius.circular(20),

            topRight:
                Radius.circular(20),
          ),
        ),

        child: BottomNavigationBar(

          currentIndex:
              currentIndex,

          backgroundColor:
              const Color(0xff1e1e2f),

          selectedItemColor:
              Colors.deepPurpleAccent,

          unselectedItemColor:
              Colors.white54,

          type:
              BottomNavigationBarType.fixed,

          elevation: 0,

          onTap: (index) {

            setState(() {

              currentIndex = index;
            });
          },

          items: const [

            BottomNavigationBarItem(

              icon: Icon(
                Icons.check_circle,
              ),

              label: "Checklists",
            ),

            BottomNavigationBarItem(

              icon: Icon(
                Icons.analytics,
              ),

              label: "Reports",
            ),

            BottomNavigationBarItem(

              icon: Icon(
                Icons.person,
              ),

              label: "Profile",
            ),
          ],
        ),
      ),
    );
  }
}