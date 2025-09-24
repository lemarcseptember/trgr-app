import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:google_nav_bar/google_nav_bar.dart';
import 'package:provider/provider.dart';
import 'package:trgr_app/providers/user_provider.dart';
import 'package:trgr_app/ui_components/help_sheet.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final user = context.watch<UserProvider>().user;

    return Scaffold(
      appBar: AppBar(
        title: Text("trgr", style: GoogleFonts.dmSerifDisplay(fontSize: 26.0)),
        leading: IconButton(
          tooltip: 'Help',
          icon: Icon(Icons.help_outline),
          onPressed: () {
            HelpSheet(context);
          },
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.exit_to_app),
            onPressed: () => Navigator.pushNamed(context, '/logoutPage'),
          ),
        ],
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(15.0),
        child: GNav(
          activeColor: Color(0xFFD49A89),
          gap: 8.0,
          tabs: const [
            GButton(icon: Icons.home, text: 'Home'),
            GButton(icon: Icons.article, text: 'Logs'),
            GButton(icon: Icons.directions_run, text: 'Trigger'),
            GButton(icon: Icons.notifications, text: 'Alerts'),
          ],
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.only(right: 20.0, left: 30.0, top: 10.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 10.0),
            // Greeting
            Text(
              "Hello, ${user?.first_name ?? 'Guest'}",
              style: TextStyle(fontSize: 35.0, fontWeight: FontWeight.w600),
            ),
            Text(
              "What can we trigger today?",
              style: TextStyle(color: Colors.grey[700]),
            ),
            SizedBox(height: 20.0),

            // Action Buttons Row
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // View Logs
                Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20.0),
                    color: Color(0xFFF7D1BA),
                  ),
                  height: 350.0,
                  width: 180.0,
                  child: Padding(
                    padding: const EdgeInsets.all(15.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CircleAvatar(
                          radius: 24.0,
                          backgroundColor: Colors.grey.withOpacity(0.4),
                          child: Icon(Icons.article, color: Colors.grey[200]),
                        ),
                        SizedBox(height: 220.0),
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
                  ),
                ),

                // Trigger + Alerts Column
                Column(
                  children: [
                    GestureDetector(
                      onTap: () => Navigator.pushNamed(context, '/triggerPage'),
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20.0),
                          color: Color(0xFFD49A89),
                        ),
                        height: 165.0,
                        width: 180.0,
                        child: Padding(
                          padding: const EdgeInsets.all(15.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              CircleAvatar(
                                radius: 24.0,
                                backgroundColor: Colors.grey.withOpacity(0.4),
                                child: Icon(
                                  Icons.directions_run,
                                  color: Colors.grey[200],
                                ),
                              ),
                              SizedBox(height: 40.0),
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
                        ),
                      ),
                    ),
                    SizedBox(height: 20.0),
                    Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20.0),
                        color: Color(0xFF557571),
                      ),
                      height: 165.0,
                      width: 180.0,
                      child: Padding(
                        padding: const EdgeInsets.all(15.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            CircleAvatar(
                              radius: 24.0,
                              backgroundColor: Colors.grey.withOpacity(0.4),
                              child: Icon(
                                Icons.notifications,
                                color: Colors.grey[200],
                              ),
                            ),
                            SizedBox(height: 40.0),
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
                      ),
                    ),
                  ],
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
                IconButton(
                  onPressed: () => print('Refreshed Recent Executions List'),
                  icon: Icon(Icons.refresh),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
