import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:trgr_app/pages/create_account_page.dart';
import 'package:trgr_app/pages/home_page.dart';
import 'package:trgr_app/pages/alerts_page.dart';
import 'package:trgr_app/pages/help_page.dart';
import 'package:trgr_app/pages/login_page.dart';
import 'package:trgr_app/pages/logs_page.dart';
import 'package:trgr_app/pages/main_page.dart';
import 'package:trgr_app/pages/logout_page.dart';
// import 'package:trgr_app/pages/recent_execs_page.dart';
import 'package:trgr_app/pages/trigger_page.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:trgr_app/providers/user_provider.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  runApp(
    ChangeNotifierProvider(create: (_) => UserProvider(), child: const MyApp()),
  );
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'trgr',
      debugShowCheckedModeBanner: false,
      home: MainPage(),
      theme: ThemeData(
        fontFamily: GoogleFonts.poppins().fontFamily,
        scaffoldBackgroundColor: Color(0xFFF4F2F0),
      ),
      routes: {
        '/loginPage': (context) => LoginPage(),
        '/createAccountPage': (context) => CreateAccountPage(),
        '/homePage': (context) => HomePage(),
        '/logsPage': (context) => LogsPage(),
        '/triggerPage': (context) => TriggerPage(),
        '/alertsPage': (context) => AlertsPage(),
        // '/recentExecutionsPage': (context) => RecentExecsPage(),
        '/helpPage': (context) => HelpPage(),
        '/logoutPage': (context) => LogoutPage(),
      },
    );
  }
}
