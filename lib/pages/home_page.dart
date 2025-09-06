import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("trgr", style: GoogleFonts.dmSerifDisplay(fontSize: 26.0)),
        leading: IconButton(
          tooltip: 'Help',
          icon: Icon(Icons.help_outline),
          onPressed: () => {},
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
            icon: Icon(Icons.account_circle),
            onPressed: () => {Navigator.pushNamed(context, '/profilePage')},
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.only(right: 20.0, left: 30.0, top: 10.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 10.0),
            // Greeting
            Text(
              "Hello, Brenda",
              style: TextStyle(fontSize: 35.0, fontWeight: FontWeight.w600),
            ),
            // Message Below Greeting
            Text(
              "What can we trigger today?",
              style: TextStyle(color: Colors.grey[700]),
            ),
            SizedBox(height: 20.0),
            // Three Giant Action Buttons
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // View Logs
                Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadiusGeometry.circular(20.0),
                    color: Color(0xFFF7D1BA),
                  ),
                  height: 350.0,
                  width: 180.0,
                  child: Padding(
                    padding: const EdgeInsets.all(15.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        CircleAvatar(
                          radius: 24.0,
                          backgroundColor: Colors.grey.withValues(alpha: 0.4),
                          child: Icon(Icons.article, color: Colors.grey[200]),
                        ),
                        SizedBox(height: 220.0),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "View Logs",
                              style: TextStyle(fontWeight: FontWeight.w500),
                            ),
                            Text(
                              "See logs from past jobs",
                              style: TextStyle(
                                fontSize: 12.0,
                                color: Colors.grey[700],
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(
                  height: 350.0,
                  width: 180.0,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // Trigger a job
                      Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadiusGeometry.circular(20.0),
                          color: Color(0xFFD49A89),
                        ),
                        height: 165.0,
                        width: 180.0,
                        child: Padding(
                          padding: const EdgeInsets.all(15.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              CircleAvatar(
                                radius: 24.0,
                                backgroundColor: Colors.grey.withValues(
                                  alpha: 0.4,
                                ),
                                child: Icon(
                                  Icons.directions_run,
                                  color: Colors.grey[200],
                                ),
                              ),
                              SizedBox(height: 40.0),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "Trigger Jobs",
                                    style: TextStyle(
                                      fontWeight: FontWeight.w500,
                                      color: Colors.white,
                                    ),
                                  ),
                                  Text(
                                    "Execute or rerun jobs",
                                    style: TextStyle(
                                      fontSize: 12.0,
                                      color: Colors.grey[700],
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                      // Alerts
                      Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadiusGeometry.circular(20.0),
                          color: Color(0xFF557571),
                        ),
                        height: 165.0,
                        width: 180.0,
                        child: Padding(
                          padding: const EdgeInsets.all(15.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              CircleAvatar(
                                radius: 24.0,
                                backgroundColor: Colors.grey.withValues(
                                  alpha: 0.4,
                                ),
                                child: Icon(
                                  Icons.notifications,
                                  color: Colors.grey[200],
                                ),
                              ),
                              SizedBox(height: 40.0),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "View Alerts",
                                    style: TextStyle(
                                      fontWeight: FontWeight.w500,
                                      color: Colors.white,
                                    ),
                                  ),
                                  Text(
                                    "See alerts from jobs",
                                    style: TextStyle(
                                      fontSize: 12.0,
                                      color: Colors.grey[400],
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            SizedBox(height: 30.0),

            // Recent Executions
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Recent Executions",
                  style: TextStyle(fontSize: 18.0, fontWeight: FontWeight.w600),
                ),
                Text(
                  "See All",
                  style: TextStyle(
                    color: Colors.grey[700],
                    fontSize: 18.0,
                    fontWeight: FontWeight.w200,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
