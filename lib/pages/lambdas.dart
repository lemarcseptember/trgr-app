import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class TriggerLambdas extends StatefulWidget {
  const TriggerLambdas({super.key});

  @override
  State<TriggerLambdas> createState() => TriggerLambdasState();
}

class TriggerLambdasState extends State<TriggerLambdas> {
  String _result = '';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('trgr')),
      body: Padding(
        padding: const EdgeInsets.all(32.0),
        child: Column(
          children: [
            SizedBox(height: 30),
            Text('Trigger Result:', style: TextStyle(fontSize: 32.0)),
            Text(_result),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(onPressed: testTrigger),
    );
  }

  Future<void> testTrigger() async {
    print('Testing Triggers');
    const url = 'https://99uwzkss38.execute-api.eu-west-1.amazonaws.com/dev';
    final uri = Uri.parse(url);
    final response = await http.get(uri);
    final outer = jsonDecode(response.body);
    final inner = jsonDecode(outer['body']);
    print(inner['message']);
    setState(() {
      _result = inner['message'];
    });
  }
}
