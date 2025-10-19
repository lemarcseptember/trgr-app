import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:trgr_app/config.dart';
import 'package:trgr_app/data_models/trigger_response.dart';
import 'package:trgr_app/providers/user_provider.dart';
import 'package:trgr_app/ui_components/help_sheet.dart';
import 'package:trgr_app/ui_components/nav_bar.dart';
import 'package:http/http.dart' as http;

enum JobStatus { idle, running, success, failed }

class ChainsPage extends StatefulWidget {
  const ChainsPage({super.key});

  @override
  State<ChainsPage> createState() => _ChainsPageState();
}

class _ChainsPageState extends State<ChainsPage> {
  List<Map<String, dynamic>> lambdas = [];
  List<String> selectedJobs = [];
  List<JobStatus> jobStatuses = [];
  bool isRunning = false;

  TextEditingController searchController = TextEditingController();
  List<String> filteredJobs = [];

  final ScrollController availableJobsController = ScrollController();
  final ScrollController selectedJobsController = ScrollController();

  @override
  void initState() {
    super.initState();
    fetchLambdas();
  }

  @override
  void dispose() {
    searchController.dispose();
    availableJobsController.dispose();
    selectedJobsController.dispose();
    super.dispose();
  }

  Future<void> fetchLambdas() async {
    try {
      final response = await http.get(
        Uri.parse(List_Lambdas_Url['dev'].toString()),
      );
      final outer = jsonDecode(response.body);
      final inner = jsonDecode(outer['body']);
      if (!mounted) return;
      setState(() {
        lambdas = List<Map<String, dynamic>>.from(inner);
        filteredJobs = lambdas.map((e) => e['FunctionName'] as String).toList();
      });
    } catch (e) {
      if (!mounted) return;
      print('Error fetching lambdas: $e');
    }
  }

  void filterJobs(String query) {
    if (!mounted) return;
    setState(() {
      filteredJobs = lambdas
          .map((e) => e['FunctionName'] as String)
          .where(
            (job) =>
                job.toLowerCase().contains(query.toLowerCase()) &&
                !selectedJobs.contains(job),
          )
          .toList();
    });
  }

  void addJob(String jobName) {
    if (!selectedJobs.contains(jobName)) {
      if (!mounted) return;
      setState(() {
        selectedJobs.add(jobName);
        jobStatuses.add(JobStatus.idle);
        searchController.clear();
        filterJobs('');
      });
    }
  }

  int? get currentRunningIndex =>
      jobStatuses.indexWhere((status) => status == JobStatus.running);

  Future<void> runChain(UserProvider userProvider) async {
    if (selectedJobs.isEmpty) return;

    final user = userProvider.user;
    final firstName = user?.first_name ?? 'Guest';
    final lastName = user?.last_name ?? 'User';
    final uid = FirebaseAuth.instance.currentUser?.uid;

    if (!mounted) return;
    setState(() {
      isRunning = true;
      jobStatuses = List<JobStatus>.filled(
        selectedJobs.length,
        JobStatus.idle,
        growable: true,
      );
    });

    for (int i = 0; i < selectedJobs.length; i++) {
      if (!mounted) return;
      setState(() => jobStatuses[i] = JobStatus.running);

      try {
        final res = await triggerLambda(
          functionName: selectedJobs[i],
          payload: {},
          firstName: firstName,
          lastName: lastName,
          uid: uid,
        );

        if (!mounted) return;
        setState(() {
          jobStatuses[i] = res.statusCode == 200
              ? JobStatus.success
              : JobStatus.failed;
        });

        if (res.statusCode != 200) break;
      } catch (e) {
        if (!mounted) return;
        setState(() => jobStatuses[i] = JobStatus.failed);
        break;
      }
    }

    if (!mounted) return;
    setState(() => isRunning = false);
  }

  Future<TriggerResponse> triggerLambda({
    required String functionName,
    Map<String, dynamic> payload = const {},
    String? firstName,
    String? lastName,
    String? uid,
  }) async {
    final response = await http.post(
      Uri.parse(API_URL['dev'].toString()),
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
      return TriggerResponse.fromJson(jsonDecode(response.body));
    } else {
      throw Exception(
        "API call failed: ${response.statusCode} ${response.body}",
      );
    }
  }

  Color getJobColor(JobStatus status) {
    switch (status) {
      case JobStatus.idle:
        return Colors.grey.shade300;
      case JobStatus.running:
        return Colors.orange.shade300;
      case JobStatus.success:
        return Colors.green.shade300;
      case JobStatus.failed:
        return Colors.red.shade300;
    }
  }

  @override
  Widget build(BuildContext context) {
    final userProvider = context.watch<UserProvider>();
    final runningIndex = currentRunningIndex ?? -1;

    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        forceMaterialTransparency: true,
        title: Text("trgr", style: GoogleFonts.dmSerifDisplay(fontSize: 26.0)),
        actions: [
          IconButton(
            icon: const Icon(Icons.help_outline_rounded),
            onPressed: () {
              HelpSheet(context, 'chains');
            },
          ),
        ],
        leading: IconButton(
          tooltip: 'Back',
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pushReplacementNamed(context, '/homePage'),
        ),
      ),
      bottomNavigationBar: const NavBar(selectedIndex: 3),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Build a Chain",
                style: TextStyle(fontSize: 32, fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 6),
              Text(
                "Search jobs and assemble a chain to trigger.",
                style: TextStyle(color: Colors.grey[700]),
              ),
              const SizedBox(height: 16),

              // Search input
              TextField(
                controller: searchController,
                decoration: InputDecoration(
                  hintText: "Search jobs...",
                  prefixIcon: const Icon(Icons.search),
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                    borderSide: BorderSide.none,
                  ),
                ),
                onChanged: filterJobs,
              ),
              const SizedBox(height: 12),

              // Available jobs
              SizedBox(
                height: 122,
                child: Scrollbar(
                  controller: availableJobsController,
                  thumbVisibility: true,
                  child: ListView.builder(
                    controller: availableJobsController,
                    padding: EdgeInsets.zero,
                    itemCount: filteredJobs.length,
                    itemBuilder: (context, index) {
                      final job = filteredJobs[index];
                      return ListTile(
                        dense: true,
                        title: Text(job),
                        trailing: const Icon(Icons.add),
                        onTap: isRunning ? null : () => addJob(job),
                      );
                    },
                  ),
                ),
              ),
              const SizedBox(height: 16),

              // Selected jobs
              SizedBox(
                height: 200,
                child: Scrollbar(
                  controller: selectedJobsController,
                  thumbVisibility: true,
                  child: ListView.builder(
                    controller: selectedJobsController,
                    itemCount: selectedJobs.length,
                    itemBuilder: (context, index) {
                      final job = selectedJobs[index];
                      final status = jobStatuses[index];
                      final isRunningJob = index == runningIndex;

                      return Container(
                        margin: const EdgeInsets.only(bottom: 8),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 12,
                        ),
                        decoration: BoxDecoration(
                          color: getJobColor(status),
                          borderRadius: BorderRadius.circular(20),
                          border: isRunningJob
                              ? Border.all(color: Colors.orange, width: 2)
                              : null,
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              job,
                              style: const TextStyle(
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            if (!isRunning)
                              GestureDetector(
                                onTap: () {
                                  if (!mounted) return;
                                  setState(() {
                                    selectedJobs.removeAt(index);
                                    jobStatuses.removeAt(index);
                                  });
                                },
                                child: const Icon(Icons.close, size: 16),
                              ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
              ),
              const SizedBox(height: 20),

              // Progress bar
              if (selectedJobs.isNotEmpty)
                Row(
                  children: List.generate(selectedJobs.length, (i) {
                    return Expanded(
                      child: Container(
                        margin: const EdgeInsets.symmetric(horizontal: 2),
                        height: 6,
                        decoration: BoxDecoration(
                          color: getJobColor(jobStatuses[i]),
                          borderRadius: BorderRadius.circular(3),
                        ),
                      ),
                    );
                  }),
                ),
              const SizedBox(height: 20),

              // Run button
              Center(
                child: SizedBox(
                  width: 200,
                  child: ElevatedButton(
                    onPressed: isRunning ? null : () => runChain(userProvider),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFD49A89),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                      elevation: 0,
                    ),
                    child: Text(
                      isRunning ? "Running..." : "Run Chain",
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
