import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:google_fonts/google_fonts.dart';

class TriggerLambdas extends StatefulWidget {
  const TriggerLambdas({super.key});

  @override
  State<TriggerLambdas> createState() => TriggerLambdasState();
}

class TriggerLambdasState extends State<TriggerLambdas> {
  String? _result = '';
  String? _progress = '';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('trgr')),
      body: Padding(
        padding: const EdgeInsets.only(left: 32.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 10),
            Text(
              'Trigger Result:',
              style: TextStyle(fontSize: 32.0, fontWeight: FontWeight.bold),
            ),
            Text(_progress ?? ""),
            Container(
              child: Text(
                _result ?? "Awaiting Result",
                style: GoogleFonts.roboto(fontSize: 24.0),
              ),
              color: Colors.red,
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(onPressed: testTrigger),
    );
  }

  Future<void> testTrigger() async {
    setState(() {
      _progress = 'Lambda Triggered';
    });
    print('Testing Triggers');
    const url = 'https://99uwzkss38.execute-api.eu-west-1.amazonaws.com/dev';
    final uri = Uri.parse(url);
    final response = await http.get(uri);
    final outer = jsonDecode(response.body);
    final statusCode = response.statusCode;
    final inner = jsonDecode(outer['body']);

    print(inner['message']);
    setState(() {
      _result = inner['message'];
      if (statusCode == 200) {
        _progress = 'Success!';
      }
    });
  }
}
