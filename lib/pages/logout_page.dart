import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';
import 'package:provider/provider.dart';
import 'package:trgr_app/providers/user_provider.dart';
import 'package:trgr_app/ui_components/help_sheet.dart';

class LogoutPage extends StatefulWidget {
  const LogoutPage({super.key});

  @override
  State<LogoutPage> createState() => _LogoutPageState();
}

class _LogoutPageState extends State<LogoutPage> {
  @override
  Widget build(BuildContext context) {
    var user = context.watch<UserProvider>().user;
    return Scaffold(
      appBar: AppBar(
        forceMaterialTransparency: true,
        title: Text("trgr", style: GoogleFonts.dmSerifDisplay(fontSize: 26.0)),
        leading: IconButton(
          tooltip: 'Back',
          icon: Icon(Icons.arrow_back),
          onPressed: () => {
            Navigator.pushReplacementNamed(context, '/homePage'),
          },
          style: IconButton.styleFrom(
            padding: EdgeInsetsGeometry.only(left: 20.0),
          ),
        ),
        actions: [
          IconButton(
            style: IconButton.styleFrom(
              shape: CircleBorder(),
              foregroundColor: Colors.black,
              padding: EdgeInsetsGeometry.only(right: 20.0),
            ),
            icon: Icon(Icons.help_outline),
            onPressed: () => {HelpSheet(context, "home")},
          ),
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Lottie.asset(
              './lib/assets/profile_page.json',
              width: 200,
              height: 200,
            ),
            Text(
              "${user?.first_name ?? 'Guest'} ${user?.last_name ?? 'User'}",
              style: TextStyle(fontSize: 30.0, fontWeight: FontWeight.w600),
            ),
            Text(
              user?.email_address ?? 'guestuser@trgr.com',
              style: TextStyle(
                color: Colors.grey[500],
                fontSize: 20.0,
                fontWeight: FontWeight.w400,
              ),
            ),
            SizedBox(height: 20.0),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFD49A89),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                padding: const EdgeInsets.symmetric(
                  horizontal: 40,
                  vertical: 14,
                ),
                elevation: 1,
              ),
              onPressed: () {
                FirebaseAuth.instance.signOut;
                context.read<UserProvider>().clearUser();
                Navigator.pushNamed(context, '/loginPage');
              },
              child: const Text(
                "Logout",
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
            SizedBox(height: 200.0),
            Text('created by Le Marc © 2025'),
          ],
        ),
      ),
    );
  }
}
