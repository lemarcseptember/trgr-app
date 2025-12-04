import 'dart:convert';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:trgr_app/config.dart';
import 'package:trgr_app/data_models/trigger_response.dart';
import 'package:trgr_app/providers/user_provider.dart';
import 'package:trgr_app/ui_components/help_sheet.dart';
import 'package:trgr_app/ui_components/nav_bar.dart';

class TriggerPage extends StatefulWidget {
  const TriggerPage({super.key});

  @override
  State<TriggerPage> createState() => TriggerLambdasState();
}

class TriggerLambdasState extends State<TriggerPage> {
  List<Map<String, dynamic>>? _result = [];
  List<Map<String, dynamic>>? _filteredResult = [];
  final Map<String, String> _triggerStatus = {};
  final TextEditingController _searchController = TextEditingController();
  final FocusNode _searchFocusNode = FocusNode();
  bool _isLoading = true; // Tracks fetching jobs

  @override
  void initState() {
    super.initState();
    ListLambdas();
    _searchController.addListener(_filterJobs);
    // Ensure the search field does not hold an active input connection on first build
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _searchFocusNode.unfocus();
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    _searchFocusNode.dispose();
    super.dispose();
  }

  void _filterJobs() {
    final query = _searchController.text.toLowerCase();
    if (!mounted) return;

    setState(() {
      if (query.isEmpty) {
        _filteredResult = _result;
      } else {
        _filteredResult = _result
            ?.where(
              (job) =>
                  job['FunctionName']?.toString().toLowerCase().contains(
                    query,
                  ) ??
                  false,
            )
            .toList();
      }
    });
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
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pushReplacementNamed(context, '/homePage'),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.help_outline_rounded),
            onPressed: () => HelpSheet(context, 'trgr'),
          ),
        ],
      ),
      bottomNavigationBar: const NavBar(selectedIndex: 1),
      body: Padding(
        padding: const EdgeInsets.only(left: 3.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Title
            const Padding(
              padding: EdgeInsets.only(
                right: 20.0,
                left: 30.0,
                top: 10.0,
                bottom: 6.0,
              ),
              child: Text(
                "Trigger a Job",
                style: TextStyle(fontSize: 35.0, fontWeight: FontWeight.w600),
              ),
            ),

            // Search bar
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: TextField(
                focusNode: _searchFocusNode,
                controller: _searchController,
                decoration: InputDecoration(
                  hintText: "Search jobs...",
                  prefixIcon: const Icon(Icons.search),
                  filled: true,
                  fillColor: Colors.white,
                  contentPadding: const EdgeInsets.symmetric(
                    vertical: 0,
                    horizontal: 16,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 10),

            // Job list / Loading indicator
            Expanded(
              child: _isLoading
                  ? Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: const [
                          CircularProgressIndicator(color: Color(0xFFD49A89)),
                          SizedBox(height: 12),
                          Text(
                            "Fetching jobs...",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    )
                  : _filteredResult == null || _filteredResult!.isEmpty
                  ? const Center(child: Text("No jobs found"))
                  : ListView.builder(
                      itemCount: _filteredResult?.length ?? 0,
                      itemBuilder: (context, index) {
                        final functionName =
                            _filteredResult?[index]['FunctionName'] ?? '';
                        final status = _triggerStatus[functionName] ?? "";
                        Color statusColor;
                        switch (status) {
                          case "Running":
                            statusColor = const Color(0xFFD49A89);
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
                            color: Colors.grey[50],
                            borderRadius: BorderRadius.circular(14),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withAlpha(30),
                                blurRadius: 2,
                                offset: const Offset(0, 1),
                              ),
                            ],
                          ),
                          child: Row(
                            children: [
                              Container(
                                width: 6,
                                height: 40,
                                decoration: BoxDecoration(
                                  color: statusColor,
                                  borderRadius: BorderRadius.circular(3),
                                ),
                              ),
                              const SizedBox(width: 12),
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
                                      status.isEmpty
                                          ? "Tap to trigger"
                                          : status,
                                      style: TextStyle(
                                        fontSize: 13,
                                        fontWeight: FontWeight.w500,
                                        color: statusColor,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              ElevatedButton(
                                onPressed: status == "Running"
                                    ? null
                                    : () async {
                                        if (!mounted) return;
                                        setState(() {
                                          _triggerStatus[functionName] =
                                              'Running';
                                        });
                                        try {
                                          final res = await TriggerLambdas(
                                            functionName: functionName,
                                            payload: {"days": 7},
                                            firstName: firstName,
                                            lastName: lastName,
                                            uid: uid,
                                          );

                                          if (!mounted) return;

                                          final wasSuccess =
                                              res.success == true;

                                          setState(() {
                                            _triggerStatus[functionName] =
                                                wasSuccess
                                                ? 'Success'
                                                : 'Failure';
                                          });

                                          if (mounted) {
                                            ScaffoldMessenger.of(
                                              context,
                                            ).showSnackBar(
                                              SnackBar(
                                                duration: const Duration(
                                                  seconds: 10,
                                                ),
                                                backgroundColor: wasSuccess
                                                    ? Colors.green
                                                    : Colors.red,
                                                content: Text(
                                                  wasSuccess
                                                      ? 'Success: \'${res.functionName}\' returned: \n${res.message ?? "Done"}'
                                                      : 'Failure: \'${res.functionName}\' returned: \n${res.message ?? res.error ?? "Check logs"}',
                                                ),
                                              ),
                                            );
                                          }
                                        } catch (e) {
                                          if (!mounted) return;
                                          setState(() {
                                            _triggerStatus[functionName] =
                                                'Failure';
                                          });

                                          if (mounted) {
                                            ScaffoldMessenger.of(
                                              context,
                                            ).showSnackBar(
                                              SnackBar(
                                                duration: const Duration(
                                                  seconds: 10,
                                                ),
                                                backgroundColor: Colors.red,
                                                content: Text(
                                                  'Error: Function $functionName failed: \n$e',
                                                ),
                                              ),
                                            );
                                          }
                                        }
                                      },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: status == "Running"
                                      ? Colors.grey[200]
                                      : const Color(0xFFD49A89),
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
    setState(() {
      _isLoading = true; // show loading
    });

    try {
      print('Fetching list of lambdas');
      final url = List_Lambdas_Url['qa'].toString();
      final uri = Uri.parse(url);
      final response = await http.get(uri);

      if (!mounted) return;

      final outer = jsonDecode(response.body);
      final statusCode = response.statusCode;
      final inner = jsonDecode(outer['body']);

      if (statusCode == 200) {
        setState(() {
          _result = List<Map<String, dynamic>>.from(inner);
          _filteredResult = _result; // initialize filtered list
          _isLoading = false; // hide loading
        });
      } else {
        setState(() {
          _isLoading = false;
        });
        throw Exception("Failed to fetch lambdas: ${response.body}");
      }
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _isLoading = false;
      });
      print("Error fetching lambdas: $e");
    }
  }

  Future<TriggerResponse> TriggerLambdas({
    required String functionName,
    Map<String, dynamic> payload = const {},
    String? firstName,
    String? lastName,
    String? uid,
  }) async {
    final url = API_URL['qa'].toString();
    final uri = Uri.parse(url);
    print(uri);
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
    print(response.body);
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
