import 'package:flutter/material.dart';
import '../models/job_application.dart';
import '../screens/add_edit_screen.dart';
import 'package:provider/provider.dart';
import '../services/hive_service.dart';

class JobCard extends StatelessWidget {
  final JobApplication app;

  const JobCard({super.key, required this.app});

  @override
  Widget build(BuildContext context) {
    final hive = Provider.of<HiveService>(context, listen: false);

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      elevation: 4,
      child: ListTile(
        title: Text(app.company),
        subtitle: Text("${app.position}\nInterview: ${app.interviewTime}"),
        isThreeLine: true,
        trailing: IconButton(
          icon: const Icon(Icons.delete, color: Colors.red),
          onPressed: () => hive.delete(app.id),
        ),
        onTap: () {
          Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (_) => AddEditScreen(existing: app)));
        },
      ),
    );
  }
}
