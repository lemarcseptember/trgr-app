import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';
import 'package:trgr_app/config.dart';
import 'package:trgr_app/data_models/recent_execution.dart';

class RecentExecsPage extends StatefulWidget {
  const RecentExecsPage({super.key, this.controller});

  final ScrollController? controller;

  @override
  State<RecentExecsPage> createState() => _RecentExecsPageState();
}

class _RecentExecsPageState extends State<RecentExecsPage> {
  List<RecentExecution> _executions = [];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    fetchRecentExecutions();
  }

  Future<void> fetchRecentExecutions() async {
    try {
      final uri = Uri.parse(DB_URL['qa'].toString());
      final response = await http.get(uri);

      if (response.statusCode == 200) {
        final outer = jsonDecode(response.body);
        final inner = jsonDecode(outer['body']);
        final List executions = List<Map<String, dynamic>>.from(inner);

        setState(() {
          _executions = executions
              .map((json) => RecentExecution.fromJson(json))
              .toList();
          // Debug: print parsed executions to verify jobStatus and message
          for (var e in _executions) {
            print(
              'Parsed execution -> name=${e.jobName} status=${e.jobStatus} message=${e.message}',
            );
          }
          _loading = false;
        });
      } else {
        setState(() => _loading = false);
        print("Failed to fetch recent executions");
      }
    } catch (e) {
      setState(() => _loading = false);
      print("Error fetching recent executions: $e");
    }
  }

  String formatTimestamp(String? timestamp) {
    if (timestamp == null) return "Unknown time";

    try {
      DateTime dt = DateTime.parse(
        timestamp,
      ).toUtc().add(const Duration(hours: 4));
      return DateFormat('HH:mm a | dd-MM-yyyy').format(dt);
    } catch (e) {
      return "Invalid date";
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_loading) {
      return const Center(
        child: CircularProgressIndicator(color: Color(0xFFD49A89)),
      );
    }

    return RefreshIndicator(
      color: Colors.white,
      backgroundColor: Color(0xFF557571),
      onRefresh: fetchRecentExecutions,
      child: _executions.isEmpty
          ? ListView(
              children: const [
                SizedBox(height: 200),
                Center(
                  child: Text(
                    "No recent executions",
                    style: TextStyle(fontSize: 14, color: Colors.black54),
                  ),
                ),
              ],
            )
          : ListView.builder(
              controller: widget.controller,
              itemCount: _executions.length,
              padding: const EdgeInsets.symmetric(vertical: 6),
              itemBuilder: (context, index) {
                final exec = _executions[index];

                Color statusColor;
                // Normalize and infer status robustly
                final statusLower = exec.jobStatus.toLowerCase();
                if (statusLower.contains('success') ||
                    statusLower == 'true' ||
                    statusLower == 'ok') {
                  statusColor = Colors.green;
                } else if (statusLower.contains('fail') ||
                    statusLower.contains('error') ||
                    statusLower == 'false' ||
                    statusLower.contains('unhandled')) {
                  statusColor = Colors.red;
                } else if (exec.message != null &&
                    (exec.message!['errorMessage'] != null ||
                        exec.message!['errorType'] != null)) {
                  // If payload contains an error, mark as failure
                  statusColor = Colors.red;
                } else {
                  statusColor = Colors.grey;
                }

                return Container(
                  margin: const EdgeInsets.symmetric(
                    vertical: 5,
                    horizontal: 0,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.03),
                        blurRadius: 2,
                        offset: const Offset(0, 1),
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 5,
                        height: 60,
                        decoration: BoxDecoration(
                          color: statusColor,
                          borderRadius: const BorderRadius.only(
                            topLeft: Radius.circular(12),
                            bottomLeft: Radius.circular(12),
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(vertical: 8),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                exec.jobName,
                                style: const TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold,
                                ),
                                overflow: TextOverflow.ellipsis,
                              ),
                              const SizedBox(height: 4),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    "${exec.userFirstName ?? "Guest"} ${exec.userLastName ?? "User"}",
                                    style: const TextStyle(
                                      fontSize: 11,
                                      color: Colors.black54,
                                    ),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  Text(
                                    " ${formatTimestamp(exec.jobTimeStamp)}",
                                    style: const TextStyle(
                                      fontSize: 11,
                                      color: Colors.black54,
                                      fontWeight: FontWeight.bold,
                                    ),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                    ],
                  ),
                );
              },
            ),
    );
  }
}
