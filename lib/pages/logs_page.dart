import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:trgr_app/ui_components/help_sheet.dart';
import 'package:trgr_app/ui_components/nav_bar.dart';

class LogsPage extends StatefulWidget {
  const LogsPage({super.key});

  @override
  State<LogsPage> createState() => _LogsPageState();
}

class _LogsPageState extends State<LogsPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: NavBar(selectedIndex: 1),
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
            icon: Icon(Icons.help_outline_rounded),
            onPressed: () => {HelpSheet(context)},
          ),
        ],
      ),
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
                "Logs",
                style: TextStyle(fontSize: 35.0, fontWeight: FontWeight.w600),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
