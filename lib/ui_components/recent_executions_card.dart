import 'package:flutter/material.dart';
import 'package:trgr_app/data_models/recent_executions_model.dart';

class RecentExecutionsCard extends StatelessWidget {
  final RecentExecutionsModel record;
  final VoidCallback? onRetry;

  const RecentExecutionsCard({super.key, required this.record, this.onRetry});

  @override
  Widget build(BuildContext context) {
    {
      return Card(
        margin: EdgeInsets.symmetric(horizontal: 16.0, vertical: 8),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        elevation: 3,
        child: ListTile(
          contentPadding: EdgeInsets.all(16),
          leading: CircleAvatar(
            backgroundColor: record.jobStatus == 'Success'
                ? Colors.green[100]
                : Colors.red[100],
            child: Icon(
              record.jobStatus == 'Success'
                  ? Icons.check_rounded
                  : Icons.cancel_rounded,
              color: record.jobStatus == 'Success' ? Colors.green : Colors.red,
            ),
          ),
          title: Text(
            record.jobName,
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
          subtitle: Text(
            record.jobTimeStamp,
            style: TextStyle(color: Colors.grey[600]),
          ),
          trailing: IconButton(
            onPressed: () {
              onRetry;
            },
            icon: Icon(Icons.restart_alt, color: Colors.blueGrey, size: 28),
          ),
        ),
      );
    }
  }
}
