import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Expanded(
        child: Stack(
          children: [
            Positioned.fill(
              child: Lottie.asset(
                'lib/assets/background_login.json',
                fit: BoxFit.cover, // makes it stretch like a background
                repeat: true,
              ),
            ),
            Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // trgr logo
                  GestureDetector(
                    onTap: () {
                      Navigator.pushNamed(context, '/homePage');
                    },
                    child: Text(
                      'trgr',
                      style: GoogleFonts.dmSerifDisplay(fontSize: 50.0),
                    ),
                  ),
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

                  SizedBox(height: 10.0),
                  //login button
                  Padding(
                    padding: const EdgeInsets.fromLTRB(40.0, 0.0, 40.0, 15.0),
                    child: Container(
                      width: 100.0,
                      height: 40.0,
                      decoration: BoxDecoration(
                        color: Color(0xFFD49A89),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Center(
                        child: Text(
                          "Login",
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ),
                  // forgot password | register
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
