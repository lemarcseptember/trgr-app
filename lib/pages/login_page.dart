import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          children: [
            SizedBox(height: 270.0),
            // trgr logo
            Text('trgr', style: GoogleFonts.dmSerifDisplay(fontSize: 50.0)),
            // email address
            Padding(
              padding: const EdgeInsets.fromLTRB(40.0, 15.0, 40.0, 15.0),
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border.all(
                    color: const Color.fromARGB(255, 182, 175, 175),
                  ),
                  borderRadius: BorderRadius.circular(12),
                ),

                child: TextField(
                  decoration: InputDecoration(
                    contentPadding: EdgeInsets.all(12.0),
                    border: InputBorder.none,
                    hintText: "email address",
                  ),
                ),
              ),
            ),
            // password
            Padding(
              padding: const EdgeInsets.fromLTRB(40.0, 0.0, 40.0, 15.0),
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border.all(
                    color: const Color.fromARGB(255, 182, 175, 175),
                  ),
                  borderRadius: BorderRadius.circular(12),
                ),

                child: TextField(
                  obscureText: true,
                  decoration: InputDecoration(
                    contentPadding: EdgeInsets.all(12.0),
                    border: InputBorder.none,
                    hintText: "password",
                  ),
                ),
              ),
            ),
            //login button

            // forgot password | register
          ],
        ),
      ),
    );
  }
}
