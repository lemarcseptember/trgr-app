import 'dart:convert';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:trgr_app/config.dart';
import 'package:trgr_app/data_models/trigger_response.dart';
import 'package:trgr_app/providers/user_provider.dart';
import 'package:trgr_app/ui_components/nav_bar.dart';

class TriggerPage extends StatefulWidget {
  const TriggerPage({super.key});

  @override
  State<TriggerPage> createState() => TriggerLambdasState();
}

class TriggerLambdasState extends State<TriggerPage> {
  List<Map<String, dynamic>>? _result = [];
  final Map<String, String> _triggerStatus = {};

  @override
  void initState() {
    super.initState();
    ListLambdas();
  }

  @override
  Widget build(BuildContext context) {
    final user = context.watch<UserProvider>().user;
    final firstName = user?.first_name ?? 'Guest';
    final lastName = user?.last_name ?? 'User';
    final uid = FirebaseAuth.instance.currentUser?.uid;
    return Scaffold(
      appBar: AppBar(
        forceMaterialTransparency: true,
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
            icon: Icon(Icons.refresh),
            onPressed: () => {ListLambdas()},
          ),
        ],
      ),
      bottomNavigationBar: NavBar(selectedIndex: 2),
      body: Padding(
        padding: const EdgeInsets.only(left: 3.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.only(
                right: 20.0,
                left: 30.0,
                top: 10.0,
                bottom: 10.0,
              ),
              child: Text(
                "Jobs",
                style: TextStyle(fontSize: 35.0, fontWeight: FontWeight.w600),
              ),
            ),
            Expanded(
              child: ListView.builder(
                itemCount: _result?.length ?? 0,
                itemBuilder: (context, index) {
                  final String functionName =
                      _result?[index]['FunctionName'] ?? '';
                  final status = _triggerStatus[functionName] ?? "";
                  Color statusColor;
                  switch (status) {
                    case "Running":
                      statusColor = Colors.orange;
                      break;
                    case "Success":
                      statusColor = Colors.green;
                      break;
                    case "Failure":
                      statusColor = Colors.red;
                      break;
                    default:
                      statusColor = Colors.grey[500]!;
                  }

                  return Container(
                    margin: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 6,
                    ),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 12,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.grey[50], // very light neutral background
                      borderRadius: BorderRadius.circular(14),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withAlpha(
                            300,
                          ), // super subtle shadow
                          blurRadius: 4,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        // Status indicator strip
                        Container(
                          width: 6,
                          height: 40,
                          decoration: BoxDecoration(
                            color: statusColor,
                            borderRadius: BorderRadius.circular(3),
                          ),
                        ),
                        const SizedBox(width: 12),
                        // Function info
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                functionName,
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                status.isEmpty ? "Tap to trigger" : status,
                                style: TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w500,
                                  color: statusColor,
                                ),
                              ),
                            ],
                          ),
                        ),
                        // Trigger button
                        ElevatedButton(
                          onPressed:
                              status ==
                                  "Running" //if running - disable button so we can't trigger multiple runs while one is running
                              ? null
                              : () async {
                                  setState(() {
                                    _triggerStatus[functionName] = 'Running';
                                  });
                                  try {
                                    final res = await TriggerLambdas(
                                      functionName: functionName,
                                      payload: {"days": 7},
                                      firstName: firstName ?? 'Guest',
                                      lastName: lastName ?? 'User',
                                      uid: uid,
                                    );
                                    setState(() {
                                      _triggerStatus[functionName] =
                                          res.statusCode == 200
                                          ? 'Success'
                                          : 'Failure';
                                    });
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        duration: const Duration(seconds: 10),
                                        backgroundColor: Colors.green,
                                        content: Text(
                                          'Success: \'${res.functionName}\' returned: \n${res.message ?? "Done"}',
                                        ),
                                      ),
                                    );
                                  } catch (e) {
                                    setState(() {
                                      _triggerStatus[functionName] = 'Failure';
                                    });
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        duration: const Duration(seconds: 10),
                                        backgroundColor: Colors.red,
                                        content: Text(
                                          'Error: Function $functionName failed: \n$e',
                                        ),
                                      ),
                                    );
                                  }
                                },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: status == "Running"
                                ? Colors.grey[200]
                                : Color(0xFFD49A89),
                            padding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 8,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                          child: const Text(
                            "Trigger",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Color.fromARGB(255, 243, 239, 239),
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> ListLambdas() async {
    print('Fetching list of lambdas');
    final url = List_Lambdas_API_URL;
    final uri = Uri.parse(url);
    final response = await http.get(uri);
    final outer = jsonDecode(response.body);
    final statusCode = response.statusCode;
    final inner = jsonDecode(outer['body']);

    setState(() {
      if (statusCode == 200) {
        _result = List<Map<String, dynamic>>.from(inner);
      }
    });
  }

  Future<TriggerResponse> TriggerLambdas({
    required String functionName,
    Map<String, dynamic> payload = const {},
    String? firstName,
    String? lastName,
    String? uid,
  }) async {
    final url = API_URL;
    final uri = Uri.parse(url);
    final response = await http.post(
      uri,
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({
        "functionName": functionName,
        "payload": payload,
        "firstName": firstName,
        "lastName": lastName,
        "uid": uid,
      }),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return TriggerResponse.fromJson(data);
    } else {
      throw Exception(
        "API call failed: ${response.statusCode} ${response.body}",
      );
    }
  }
}
