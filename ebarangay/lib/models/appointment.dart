import 'package:intl/intl.dart';

enum AppointmentStatus { upcoming, completed, cancelled }
enum PriorityType { regular, pwd, senior, pregnant }

class Appointment {
  final String id;
  final String serviceName;
  final String serviceId;
  final DateTime date;
  final String timeSlot;
  final String queueNumber;
  final AppointmentStatus status;
  final PriorityType priority;
  final String applicantName;
  final String contactNumber;
  final List<String> uploadedDocuments;

  Appointment({
    required this.id,
    required this.serviceName,
    required this.serviceId,
    required this.date,
    required this.timeSlot,
    required this.queueNumber,
    required this.status,
    required this.priority,
    required this.applicantName,
    required this.contactNumber,
    this.uploadedDocuments = const [],
  });

  String get formattedDate => DateFormat('MMMM dd, yyyy').format(date);
  String get formattedDateShort => DateFormat('MMM dd').format(date);
  
  String get priorityLabel {
    switch (priority) {
      case PriorityType.pwd:
        return 'PWD Priority';
      case PriorityType.senior:
        return 'Senior Citizen Priority';
      case PriorityType.pregnant:
        return 'Pregnant Woman Priority';
      default:
        return 'Regular';
    }
  }
}
