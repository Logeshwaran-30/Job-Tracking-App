import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:provider/provider.dart';

import '../services/hive_service.dart';
import '../widgets/job_card.dart';
import 'add_edit_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final service = Provider.of<HiveService>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Job Tracker"),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(context,
              MaterialPageRoute(builder: (_) => const AddEditScreen()));
        },
        child: const Icon(Icons.add),
      ),
      body: service.all.isEmpty
          ? Center(
              child: Lottie.asset("assets/animations/empty.json"),
            )
          : ListView.builder(
              itemCount: service.all.length,
              itemBuilder: (_, i) => JobCard(app: service.all[i]),
            ),
    );
  }
}
