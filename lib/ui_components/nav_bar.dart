import 'package:flutter/material.dart';
import 'package:google_nav_bar/google_nav_bar.dart';

class NavBar extends StatelessWidget {
  final int selectedIndex;

  const NavBar({Key? key, required this.selectedIndex}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(15.0, 0.0, 15.0, 15.0),
      child: GNav(
        selectedIndex: selectedIndex,
        activeColor: Color(0xFFD49A89),
        gap: 8.0,
        tabs: [
          GButton(
            icon: Icons.home,
            text: 'Home',
            onPressed: () {
              Navigator.pushReplacementNamed(context, '/homePage');
            },
          ),
          GButton(
            icon: Icons.rocket_launch_rounded,
            text: 'Trigger',
            onPressed: () {
              Navigator.pushReplacementNamed(context, '/triggerPage');
            },
          ),
          GButton(
            icon: Icons.article,
            text: 'Logs',
            onPressed: () {
              Navigator.pushReplacementNamed(context, '/logsPage');
            },
          ),
          GButton(
            icon: Icons.insights,
            text: 'Chains',
            onPressed: () {
              Navigator.pushReplacementNamed(context, '/chainsPage');
            },
          ),
        ],
      ),
    );
  }
}
