import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

void HelpSheet(BuildContext context, String page) {
  String? information;
  String pageTitle;

  switch (page) {
    case "home":
      information = home;
      pageTitle = "Home";
      break;
    case "logs":
      information = logs;
      pageTitle = "Logs";
      break;
    case "trgr":
      information = trgr;
      pageTitle = "Trigger Jobs";
      break;
    case "chains":
      information = chains;
      pageTitle = "Chains";
      break;
    default:
      information = home;
      pageTitle = "Home";
  }

  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.white,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    builder: (_) => Padding(
      padding: const EdgeInsets.all(20.0),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Drag handle
            Center(
              child: Container(
                width: 50,
                height: 5,
                margin: const EdgeInsets.only(bottom: 20),
                decoration: BoxDecoration(
                  color: Colors.grey[300],
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
            // Page title
            Text(
              pageTitle,
              style: GoogleFonts.dmSerifDisplay(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: const Color(0xFFD49A89),
              ),
            ),
            const SizedBox(height: 12),
            // Main content
            Text(
              information ?? "",
              style: const TextStyle(fontSize: 16, height: 1.5),
            ),
            const SizedBox(height: 20),
            // Got it button
            Align(
              alignment: Alignment.centerRight,
              child: ElevatedButton(
                onPressed: () => Navigator.pop(context),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFD49A89),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 12,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text(
                  "Got it",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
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

// Example content strings
String home =
    "Take control of your automation jobs wherever you are.\n\n"
    "• Trigger AWS jobs instantly from your phone.\n"
    "• View detailed logs of jobs you’ve run.\n"
    "• Run multiple jobs in sequence using Chains.\n"
    "• See a history of the last triggered jobs — including who triggered them.\n\n"
    "How to use:\n"
    "1. Browse the dashboard to see available jobs.\n"
    "2. Tap a job to trigger it.\n"
    "3. Open the logs view to check execution details.\n"
    "OR Choose multiple jobs that need to run as part of a Chain.\n\n"
    "Automation, simplified ✨";

String logs =
    "View the full results of the last 10 triggered jobs in one place.\n\n"
    "• See the last 10 jobs triggered, who ran them, and when.\n"
    "• Expand any job to inspect the exact output or message returned.\n"
    "• Quickly identify successes and failures with color-coded status indicators.\n\n"
    "How to use:\n"
    "1. Scroll through the list to find recent executions.\n"
    "2. Tap the arrow or expand button to view the full job message.\n"
    "3. Use the info to debug or confirm job outcomes.\n\n"
    "Keep an eye on your automation history — it’s like a time machine for your jobs! ⏱️";

String trgr =
    "Trigger automation jobs instantly from your device.\n\n"
    "• Browse all available AWS jobs.\n"
    "• Run any job with a single tap.\n"
    "• Monitor the job’s progress and see if it succeeds or fails.\n\n"
    "How to use:\n"
    "1. Scroll or search for the job you want to run.\n"
    "2. Tap the job to trigger it.\n"
    "3. Watch the status indicator to see if it completes successfully.\n\n"
    "Trigger jobs on-the-go — fast, simple, and reliable ⚡";

String chains =
    "Combine multiple jobs into a sequence and run them together.\n\n"
    "• Select multiple jobs and arrange them in the order they should run.\n"
    "• Run the entire sequence with a single tap.\n"
    "• See the status of each job as the chain executes.\n\n"
    "How to use:\n"
    "1. Use the search box to find jobs you want in your chain.\n"
    "2. Tap the jobs to add them to the chain.\n"
    "3. Press 'Run Chain' to execute all jobs in order.\n"
    "4. Watch the colored indicators to follow each job’s progress.\n\n"
    "Automate complex workflows in one go — Chains make it effortless 🔗";
