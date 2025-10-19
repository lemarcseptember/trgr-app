import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';
import 'package:flutter_json_view/flutter_json_view.dart';
import 'package:trgr_app/config.dart';
import 'package:trgr_app/data_models/recent_execution.dart';
import 'package:trgr_app/ui_components/help_sheet.dart';
import 'package:trgr_app/ui_components/nav_bar.dart';

class LogsPage extends StatefulWidget {
  const LogsPage({super.key});

  @override
  State<LogsPage> createState() => _LogsPageState();
}

class _LogsPageState extends State<LogsPage> {
  List<RecentExecution> _executions = [];
  bool _loading = true;
  final Map<int, bool> _expanded = {}; // Track expanded cards

  @override
  void initState() {
    super.initState();
    fetchExecutions();
  }

  Future<void> fetchExecutions() async {
    try {
      final uri = Uri.parse(DB_URL['dev'].toString());
      final response = await http.get(uri);

      if (response.statusCode == 200) {
        final outer = jsonDecode(response.body);
        final inner = jsonDecode(outer['body']);
        final List executions = List<Map<String, dynamic>>.from(inner);

        setState(() {
          _executions = executions
              .map((json) => RecentExecution.fromJson(json))
              .toList();
          _loading = false;
        });
      } else {
        setState(() => _loading = false);
        print("Failed to fetch logs");
      }
    } catch (e) {
      setState(() => _loading = false);
      print("Error fetching logs: $e");
    }
  }

  String formatTimestamp(String? timestamp) {
    if (timestamp == null) return "Unknown time";
    try {
      final dt = DateTime.parse(
        timestamp,
      ).toUtc().add(const Duration(hours: 4));
      return DateFormat('HH:mm a | dd-MM-yyyy').format(dt);
    } catch (e) {
      return "Invalid date";
    }
  }

  Widget _buildMessageView(Map<String, dynamic> message) {
    try {
      // Decode the 'body' field if it exists
      if (message.containsKey('body')) {
        final jsonObject = jsonDecode(message['body']);
        return JsonView.map(
          jsonObject,
          theme: const JsonViewTheme(
            backgroundColor: Colors.white,
            keyStyle: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
            stringStyle: TextStyle(fontSize: 12, color: Colors.green),
            intStyle: TextStyle(fontSize: 12, color: Colors.blue),
          ),
        );
      }

      // Fallback: show the whole message map if no 'body'
      return JsonView.map(
        message,
        theme: const JsonViewTheme(
          backgroundColor: Colors.white,
          keyStyle: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
          stringStyle: TextStyle(fontSize: 12, color: Colors.green),
          intStyle: TextStyle(fontSize: 12, color: Colors.blue),
        ),
      );
    } catch (e) {
      // If decoding fails, show plain text by converting map to string
      return Text(
        message.toString(),
        style: const TextStyle(fontSize: 13, color: Colors.black87),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: const NavBar(selectedIndex: 2),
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
            onPressed: () => HelpSheet(context, 'logs'),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.only(left: 3.0, right: 3.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Title
            Padding(
              padding: const EdgeInsets.only(
                right: 20.0,
                left: 30.0,
                top: 10.0,
                bottom: 10.0,
              ),
              child: Text(
                "View Logs",
                style: const TextStyle(
                  fontSize: 35.0,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),

            // Logs List
            Expanded(
              child: _loading
                  ? const Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: const [
                          CircularProgressIndicator(color: Color(0xFFD49A89)),
                          SizedBox(height: 12),
                          Text(
                            "Fetching logs...",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    )
                  : _executions.isEmpty
                  ? const Center(
                      child: Text(
                        "No logs found",
                        style: TextStyle(color: Colors.black54),
                      ),
                    )
                  : ListView.builder(
                      itemCount: _executions.length,
                      itemBuilder: (context, index) {
                        final exec = _executions[index];
                        final isExpanded = _expanded[index] ?? false;

                        Color statusColor;
                        switch (exec.jobStatus) {
                          case "Success":
                            statusColor = Colors.green;
                            break;
                          case "Failure":
                            statusColor = Colors.red;
                            break;
                          default:
                            statusColor = Colors.grey;
                        }

                        return Card(
                          elevation: 1,
                          margin: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 6,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Column(
                            children: [
                              ListTile(
                                leading: Container(
                                  width: 5,
                                  height: double.infinity,
                                  color: statusColor,
                                ),
                                title: Text(
                                  exec.jobName,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 14,
                                  ),
                                ),
                                subtitle: Text(
                                  "${exec.userFirstName ?? ''} ${exec.userLastName ?? ''} • ${formatTimestamp(exec.jobTimeStamp)}",
                                  style: const TextStyle(fontSize: 12),
                                ),
                                trailing: IconButton(
                                  icon: Icon(
                                    isExpanded
                                        ? Icons.keyboard_arrow_up
                                        : Icons.keyboard_arrow_down,
                                  ),
                                  onPressed: () {
                                    setState(() {
                                      _expanded[index] = !isExpanded;
                                    });
                                  },
                                ),
                              ),
                              if (isExpanded && exec.message != null)
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 12,
                                    vertical: 8,
                                  ),
                                  color: Colors.grey[50],
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      const Text(
                                        "Result Message:",
                                        style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                          color: Colors.black87,
                                        ),
                                      ),
                                      const SizedBox(height: 6),
                                      Container(
                                        padding: const EdgeInsets.all(1),
                                        decoration: BoxDecoration(
                                          color: Colors.white,
                                          borderRadius: BorderRadius.circular(
                                            8,
                                          ),
                                          border: Border.all(
                                            color: Colors.grey[300]!,
                                          ),
                                        ),
                                        child: _buildMessageView(exec.message!),
                                      ),
                                    ],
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
}
