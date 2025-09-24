import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

void HelpSheet(BuildContext context) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.white,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    builder: (_) => Padding(
      padding: const EdgeInsets.all(20.0),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Center(
              child: Container(
                width: 50,
                height: 5,
                margin: EdgeInsets.only(bottom: 20),
                decoration: BoxDecoration(
                  color: Colors.grey[300],
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
            RichText(
              text: TextSpan(
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                  color: Colors.black,
                ),
                children: [
                  TextSpan(text: "Welcome to "),
                  TextSpan(
                    text: "trgr ⚡",
                    style: GoogleFonts.dmSerifDisplay(
                      fontSize: 24.0,
                      fontWeight: FontWeight.normal,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 12),
            Text(
              "Take control of your automation jobs wherever you are. "
              "Trgr gives you the power to:\n\n"
              "• Trigger AWS jobs instantly from your phone.\n"
              "• View detailed logs of jobs you’ve run.\n"
              "• Receive alerts and status updates on jobs you’ve triggered.\n"
              "• See a history of the last triggered jobs — including who triggered them.\n\n"
              "How to use:\n"
              "1. Browse the dashboard to see available jobs.\n"
              "2. Tap a job to trigger it.\n"
              "3. Open the logs view to check execution details.\n"
              "4. Stay updated with alerts and track recent activity.\n\n"
              "Automation, simplified ✨",
              style: TextStyle(fontSize: 16, height: 1.4),
            ),
            SizedBox(height: 1.0),
            Align(
              alignment: Alignment.centerRight,
              child: ElevatedButton(
                onPressed: () => Navigator.pop(context),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xFFD49A89),
                ),
                child: Text("Got it", style: TextStyle(color: Colors.white)),
              ),
            ),
          ],
        ),
      ),
    ),
  );
}
