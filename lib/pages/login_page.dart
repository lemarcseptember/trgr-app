import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';
import 'package:provider/provider.dart';
import 'package:trgr_app/providers/user_provider.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  bool _isLoading = false;

  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  String? _errorMessage = '';

  Future signIn() async {
    try {
      await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: _emailController.text.trim(),
        password: _passwordController.text.trim(),
      );
      // Load User details to Provider
      await context.read<UserProvider>().loadUser();
      // Navigate on success
      Navigator.pushNamed(context, '/homePage');
    } on FirebaseAuthException catch (e) {
      if (e.code == 'user-not-found') {
        setState(() {
          _errorMessage = "No user found with this email.";
        });
      } else if (e.code == 'wrong-password') {
        setState(() {
          _errorMessage = "Incorrect password. Please try again.";
        });
      } else if (e.code == 'invalid-email') {
        setState(() {
          _errorMessage = "Invalid email format.";
        });
      } else if (e.code == 'invalid-credential') {
        setState(() {
          _errorMessage = "Invalid email or password.";
        });
      } else {
        setState(() {
          _errorMessage = "Something went wrong. Please try again.";
        });
      }
    }
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(
              './lib/assets/login_bg.jpg',
              fit: BoxFit.cover,
              repeat: ImageRepeat.repeat,
            ),
          ),
          Center(
            child: SingleChildScrollView(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // trgr logo
                  Text(
                    'trgr',
                    style: GoogleFonts.dmSerifDisplay(fontSize: 50.0),
                  ),

                  // SizedBox(height: 5.0),
                  if (_errorMessage != null)
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 40.0,
                        // vertical: 6.0,
                      ),
                      child: Column(
                        children: [
                          Text(
                            _errorMessage!,
                            style: const TextStyle(
                              color: Colors.red,
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          SizedBox(height: 5.0),
                        ],
                      ),
                    ),
                  // email address
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 40.0),

                    child: TextField(
                      controller: _emailController,
                      decoration: InputDecoration(
                        enabledBorder: OutlineInputBorder(
                          borderSide: BorderSide(color: Colors.white),
                          borderRadius: BorderRadius.circular(12.0),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderSide: BorderSide(color: Color(0xFFD49A89)),
                          borderRadius: BorderRadius.circular(12.0),
                        ),
                        contentPadding: EdgeInsets.all(12.0),
                        border: InputBorder.none,
                        fillColor: Colors.grey[100],
                        filled: true,
                        hintText: "email address",
                      ),
                    ),
                  ),
                  // password
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 40.0,
                      vertical: 10.0,
                    ),

                    child: TextField(
                      controller: _passwordController,
                      obscureText: true,
                      autocorrect: false,
                      decoration: InputDecoration(
                        enabledBorder: OutlineInputBorder(
                          borderSide: BorderSide(color: Colors.white),
                          borderRadius: BorderRadius.circular(12.0),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderSide: BorderSide(color: Color(0xFFD49A89)),
                          borderRadius: BorderRadius.circular(12.0),
                        ),
                        contentPadding: EdgeInsets.all(12.0),
                        border: InputBorder.none,
                        fillColor: Colors.grey[100],
                        filled: true,

                        hintText: "password",
                      ),
                    ),
                  ),

                  SizedBox(height: 5.0),

                  //login button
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
                      setState(() {
                        _isLoading = true;
                      });
                      signIn();
                    },
                    child: _isLoading
                        ? SizedBox(
                            width: 20, // small circle
                            height: 20,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: Colors.white,
                            ),
                          )
                        : Text(
                            "Login",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                  ),

                  SizedBox(height: 15.0),
                  // not a member? | register
                  RichText(
                    text: TextSpan(
                      text: "Not a member? ",
                      style: TextStyle(color: Colors.black),
                      children: <TextSpan>[
                        TextSpan(
                          recognizer: TapGestureRecognizer()
                            ..onTap = () {
                              Navigator.pushNamed(
                                context,
                                '/createAccountPage',
                              );
                            },
                          text: "Create an Account",
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
