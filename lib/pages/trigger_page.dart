import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:google_fonts/google_fonts.dart';

class TriggerPage extends StatefulWidget {
  const TriggerPage({super.key});

  @override
  State<TriggerPage> createState() => TriggerLambdasState();
}

class TriggerLambdasState extends State<TriggerPage> {
  List<Map<String, dynamic>>? _result = [];

  @override
  void initState() {
    super.initState();
    testTrigger();
  }

  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("trgr", style: GoogleFonts.dmSerifDisplay(fontSize: 26.0)),
        leading: IconButton(
          tooltip: 'Back',
          icon: Icon(Icons.arrow_back),
          onPressed: () => {Navigator.pop(context)},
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
            onPressed: () => {},
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.only(left: 32.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: ListView.builder(
                itemCount: _result?.length,
                itemBuilder: (context, index) {
                  final String functionName = _result?[index]['FunctionName'];
                  if (functionName != 'listLambdas') {
                    return Card(child: ListTile(title: Text(functionName)));
                  }
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> testTrigger() async {
    print('Fetching list of lambdas');
    const url = 'https://99uwzkss38.execute-api.eu-west-1.amazonaws.com/dev';
    final uri = Uri.parse(url);
    final response = await http.get(uri);
    final outer = jsonDecode(response.body);
    final statusCode = response.statusCode;
    final inner = jsonDecode(outer['body']);

    print(inner);
    setState(() {
      if (statusCode == 200) {
        _result = List<Map<String, dynamic>>.from(inner);
      }
    });
  }
}
