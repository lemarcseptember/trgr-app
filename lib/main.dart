import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:trgr_app/pages/home_page.dart';
import 'package:trgr_app/pages/alerts_page.dart';
import 'package:trgr_app/pages/help_page.dart';
import 'package:trgr_app/pages/logs_page.dart';
import 'package:trgr_app/pages/profile_page.dart';
import 'package:trgr_app/pages/recent_execs_page.dart';
import 'package:trgr_app/pages/trigger_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});
  // Inside your StatefulWidget

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'trgr',
      debugShowCheckedModeBanner: false,
      home: HomePage(),
      theme: ThemeData(fontFamily: GoogleFonts.poppins().fontFamily),
      routes: {
        '/logsPage': (context) => LogsPage(),
        '/triggerPage': (context) => TriggerPage(),
        '/alertsPage': (context) => AlertsPage(),
        '/recentExecutionsPage': (context) => RecentExecsPage(),
        '/helpPage': (context) => HelpPage(),
        '/profilePage': (context) => ProfilePage(),
      },
    );
  }
}
