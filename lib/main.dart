import 'package:flutter/material.dart';
import 'ui_components/recent_executions_card.dart';
import 'data_models/recent_executions_model.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});
  // Inside your StatefulWidget

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  final List<RecentExecutionsModel> _records = [
    RecentExecutionsModel(
      jobName: "Retrieve New Movies",
      jobTimeStamp: "14 Aug 2025 20:16",
      jobStatus: "Success",
    ),
    RecentExecutionsModel(
      jobName: "Sync Data to S3",
      jobTimeStamp: "14 Aug 2025 19:30",
      jobStatus: "Failed",
    ),
    RecentExecutionsModel(
      jobName: "Update User Profiles",
      jobTimeStamp: "14 Aug 2025 18:45",
      jobStatus: "Success",
    ),
    RecentExecutionsModel(
      jobName: "Generate Monthly Report",
      jobTimeStamp: "14 Aug 2025 17:20",
      jobStatus: "Success",
    ),
    RecentExecutionsModel(
      jobName: "Clean Temporary Files",
      jobTimeStamp: "14 Aug 2025 16:50",
      jobStatus: "Failed",
    ),
    RecentExecutionsModel(
      jobName: "Email Notifications",
      jobTimeStamp: "14 Aug 2025 16:10",
      jobStatus: "Success",
    ),
    RecentExecutionsModel(
      jobName: "Backup Database",
      jobTimeStamp: "14 Aug 2025 15:40",
      jobStatus: "Success",
    ),
    RecentExecutionsModel(
      jobName: "Process Payments",
      jobTimeStamp: "14 Aug 2025 15:00",
      jobStatus: "Failed",
    ),
    RecentExecutionsModel(
      jobName: "Sync Analytics Data",
      jobTimeStamp: "14 Aug 2025 14:30",
      jobStatus: "Success",
    ),
    RecentExecutionsModel(
      jobName: "Purge Old Logs",
      jobTimeStamp: "14 Aug 2025 14:00",
      jobStatus: "Success",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'trgr',
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: Text("trgr"), forceMaterialTransparency: true),
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Recent Executions",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 30.0,
                      letterSpacing: -1.0,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 3.0),
            Expanded(
              child: ListView.builder(
                itemCount: _records.length,
                itemBuilder: (context, index) {
                  return RecentExecutionsCard(
                    record: _records[index],
                    onRetry: () {
                      print('Retrying $_records[index][0]');
                    },
                  );
                },
              ),
            ),
          ],
        ),
        bottomNavigationBar: NavigationBar(
          destinations: [
            NavigationDestination(icon: Icon(Icons.home), label: "Home"),
            NavigationDestination(icon: Icon(Icons.cloud), label: "Cloud"),
            NavigationDestination(
              icon: Icon(Icons.settings),
              label: "Settings",
            ),
          ],
          onDestinationSelected: (int value) {},
          selectedIndex: 0,
        ),
        drawer: Drawer(backgroundColor: Colors.grey[300]),
      ),
    );
  }
}
