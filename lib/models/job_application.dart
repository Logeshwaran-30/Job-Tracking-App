import 'package:hive/hive.dart';

part 'job_application.g.dart';

@HiveType(typeId: 1)
class JobApplication {
  @HiveField(0)
  String id;

  @HiveField(1)
  String company;

  @HiveField(2)
  String position;

  @HiveField(3)
  DateTime interviewTime;

  JobApplication({
    required this.id,
    required this.company,
    required this.position,
    required this.interviewTime,
  });
}
