import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:trgr_app/pages/recent_execs_page.dart';
import 'package:trgr_app/ui_components/nav_bar.dart';
import 'package:provider/provider.dart';
import 'package:trgr_app/providers/user_provider.dart';
import 'package:trgr_app/ui_components/help_sheet.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // single shared controller that RecentExecsPage will use
  final ScrollController _scrollController = ScrollController();
  bool _showPills = false;

  @override
  void initState() {
    super.initState();
    // listen to the executions list scroll to toggle pills
    _scrollController.addListener(() {
      if (_scrollController.hasClients) {
        if (_scrollController.offset > 100 && !_showPills) {
          setState(() => _showPills = true);
        } else if (_scrollController.offset <= 100 && _showPills) {
          setState(() => _showPills = false);
        }
      }
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  Widget _buildBigCards(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        GestureDetector(
          onTap: () => {Navigator.pushNamed(context, '/logsPage')},
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20.0),
              color: const Color(0xFFF7D1BA),
            ),
            height: 300.0,
            width: 160.0,
            child: Padding(
              padding: const EdgeInsets.all(15.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CircleAvatar(
                    radius: 22.0,
                    backgroundColor: Colors.grey.withOpacity(0.4),
                    child: Icon(Icons.article, color: Colors.grey[200]),
                  ),
                  const SizedBox(height: 160.0),
                  const Text(
                    "View Logs",
                    style: TextStyle(fontWeight: FontWeight.w500),
                  ),
                  Text(
                    "See logs from past jobs",
                    style: TextStyle(fontSize: 12.0, color: Colors.grey[700]),
                  ),
                ],
              ),
            ),
          ),
        ),
        Column(
          children: [
            GestureDetector(
              onTap: () => Navigator.pushNamed(context, '/triggerPage'),
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20.0),
                  color: const Color(0xFFD49A89),
                ),
                height: 145.0,
                width: 160.0,
                child: Padding(
                  padding: const EdgeInsets.all(15.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CircleAvatar(
                        radius: 22.0,
                        backgroundColor: Colors.grey.withOpacity(0.4),
                        child: Icon(
                          Icons.rocket_launch_rounded,
                          color: Colors.grey[200],
                        ),
                      ),
                      const SizedBox(height: 30.0),
                      const Text(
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
            const SizedBox(height: 15.0),
            GestureDetector(
              onTap: () =>
                  Navigator.pushReplacementNamed(context, '/chainsPage'),
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20.0),
                  color: const Color(0xFF557571),
                ),
                height: 140.0,
                width: 160.0,
                child: Padding(
                  padding: const EdgeInsets.all(15.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CircleAvatar(
                        radius: 22.0,
                        backgroundColor: Colors.grey.withOpacity(0.4),
                        child: Icon(Icons.insights, color: Colors.grey[200]),
                      ),
                      const SizedBox(height: 30.0),
                      const Text(
                        "Create Chains",
                        style: TextStyle(
                          fontWeight: FontWeight.w500,
                          color: Colors.white,
                        ),
                      ),
                      Text(
                        "Create job sequences",
                        style: TextStyle(
                          fontSize: 11.0,
                          color: Colors.grey[400],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildPills(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        _pillButton(
          context,
          Icons.article,
          "Logs",
          const Color(0xFFF7D1BA),
          () => Navigator.pushNamed(context, '/logsPage'),
        ),
        _pillButton(
          context,
          Icons.rocket_launch_rounded,
          "Trigger",
          const Color(0xFFD49A89),
          () => Navigator.pushNamed(context, '/triggerPage'),
        ),
        _pillButton(
          context,
          Icons.insights,
          "Chains",
          const Color(0xFF557571),
          () => Navigator.pushReplacementNamed(context, '/chainsPage'),
        ),
      ],
    );
  }

  Widget _pillButton(
    BuildContext context,
    IconData icon,
    String label,
    Color color,
    VoidCallback onTap,
  ) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 40,
        padding: const EdgeInsets.symmetric(horizontal: 14.0),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(50.0),
        ),
        child: Row(
          children: [
            Icon(icon, size: 18, color: Colors.white),
            const SizedBox(width: 8),
            Text(
              label,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // helper to forward drag deltas into the executions scroll controller
  void _forwardDragToList(DragUpdateDetails details) {
    if (!_scrollController.hasClients) return;
    try {
      final double newOffset = (_scrollController.offset - details.delta.dy)
          .clamp(0.0, _scrollController.position.maxScrollExtent);
      // use jumpTo for very responsive feel during drag
      _scrollController.jumpTo(newOffset);
    } catch (e) {
      // position might not be ready; ignore safely
    }
  }

  @override
  Widget build(BuildContext context) {
    final user = context.watch<UserProvider>().user;

    return Scaffold(
      appBar: AppBar(
        forceMaterialTransparency: true,
        title: Text("trgr", style: GoogleFonts.dmSerifDisplay(fontSize: 26.0)),
        leading: IconButton(
          tooltip: 'Help',
          icon: const Icon(Icons.help_outline),
          onPressed: () => HelpSheet(context, "home"),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.exit_to_app),
            onPressed: () => Navigator.pushNamed(context, '/logoutPage'),
          ),
        ],
      ),
      bottomNavigationBar: const NavBar(selectedIndex: 0),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Top frozen section
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 10.0),
                Text(
                  "Hello, ${user?.first_name ?? 'Guest'}",
                  style: const TextStyle(
                    fontSize: 35.0,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  "What can we trigger today?",
                  style: TextStyle(color: Colors.grey[700]),
                ),
                const SizedBox(height: 15.0),
                // Wrap the action area in a GestureDetector so vertical drags here
                // will forward to the executions list scroll controller.
                GestureDetector(
                  behavior: HitTestBehavior.translucent,
                  onVerticalDragUpdate: _forwardDragToList,
                  child: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 300),
                    child: _showPills
                        ? _buildPills(context)
                        : _buildBigCards(context),
                  ),
                ),
                const SizedBox(height: 20.0),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      "Recent Executions",
                      style: TextStyle(
                        fontSize: 18.0,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          // Scrollable executions list — pass the shared controller into the page
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: RecentExecsPage(controller: _scrollController),
            ),
          ),
        ],
      ),
    );
  }
}
