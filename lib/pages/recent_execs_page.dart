// import 'dart:convert';

// import 'package:flutter/material.dart';
// import 'package:http/http.dart' as http;
// import 'package:trgr_app/config.dart';

// class RecentExecsPage extends StatefulWidget {
//   const RecentExecsPage({super.key});

//   @override
//   State<RecentExecsPage> createState() => _RecentExecsPageState();
// }

// class _RecentExecsPageState extends State<RecentExecsPage> {
//   @override
//   Widget build(BuildContext context) {
//     return const Placeholder();
//   }

//   Future<void> ListRecentExecs() async {
//     print('Fetching list of 10 last executions');
//     final url = DB_URL;
//     final uri = Uri.parse(url);
//     final response = await http.get(uri);
//     final outer = jsonDecode(response.body);
//     final functionName = outer['jobName'];
//     final timest
//     final inner = jsonDecode(outer['body']);

//     setState(() {
//       if (statusCode == 200) {
//         _result = List<Map<String, dynamic>>.from(inner);
//       }
//     });
//   }
// }
