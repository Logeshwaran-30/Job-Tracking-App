import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/job_application.dart';
import '../services/hive_service.dart';
import '../services/notification_service.dart';

class AddEditScreen extends StatefulWidget {
  final JobApplication? existing;

  const AddEditScreen({super.key, this.existing});

  @override
  State<AddEditScreen> createState() => _AddEditScreenState();
}

class _AddEditScreenState extends State<AddEditScreen> {
  final companyCtrl = TextEditingController();
  final positionCtrl = TextEditingController();
  DateTime? interviewTime;

  @override
  void initState() {
    super.initState();
    if (widget.existing != null) {
      companyCtrl.text = widget.existing!.company;
      positionCtrl.text = widget.existing!.position;
      interviewTime = widget.existing!.interviewTime;
    }
  }

  @override
  Widget build(BuildContext context) {
    final hive = Provider.of<HiveService>(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.existing == null ? "Add Job" : "Edit Job"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: companyCtrl,
              decoration: const InputDecoration(labelText: "Company"),
            ),
            TextField(
              controller: positionCtrl,
              decoration: const InputDecoration(labelText: "Position"),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () async {
                interviewTime = await showDatePicker(
                          context: context,
                          firstDate: DateTime.now(),
                          lastDate: DateTime(2100),
                          initialDate: DateTime.now())
                      ?.then((date) async {
                    if (date == null) return null;
                    final time = await showTimePicker(
                        context: context, initialTime: TimeOfDay.now());
                    if (time == null) return null;
                    return DateTime(
                      date.year,
                      date.month,
                      date.day,
                      time.hour,
                      time.minute,
                    );
                  });

                setState(() {});
              },
              child: Text(interviewTime == null
                  ? "Pick Interview Time"
                  : "Interview: $interviewTime"),
            ),
            const Spacer(),
            ElevatedButton(
              onPressed: () async {
                if (companyCtrl.text.isEmpty ||
                    positionCtrl.text.isEmpty ||
                    interviewTime == null) return;

                final id = widget.existing?.id ??
                    DateTime.now().millisecondsSinceEpoch.toString();

                final app = JobApplication(
                  id: id,
                  company: companyCtrl.text,
                  position: positionCtrl.text,
                  interviewTime: interviewTime!,
                );

                widget.existing == null
                    ? hive.add(app)
                    : hive.update(id, app);

                await NotificationService()
                    .scheduleInterview(id, "${app.company} Interview", app.interviewTime);

                Navigator.pop(context);
              },
              child: const Text("Save"),
            ),
          ],
        ),
      ),
    );
  }
}
