import 'package:flutter/foundation.dart';
import '../models/appointment.dart';

class AppointmentProvider with ChangeNotifier {
  final List<Appointment> _appointments = [];
  
  List<Appointment> get appointments => [..._appointments];
  
  List<Appointment> get upcomingAppointments => _appointments
      .where((apt) => apt.status == AppointmentStatus.upcoming)
      .toList()
    ..sort((a, b) => a.date.compareTo(b.date));
  
  List<Appointment> get pastAppointments => _appointments
      .where((apt) => 
          apt.status == AppointmentStatus.completed ||
          apt.status == AppointmentStatus.cancelled)
      .toList()
    ..sort((a, b) => b.date.compareTo(a.date));

  void addAppointment(Appointment appointment) {
    _appointments.add(appointment);
    notifyListeners();
  }

  void updateAppointmentStatus(String id, AppointmentStatus status) {
    final index = _appointments.indexWhere((apt) => apt.id == id);
    if (index != -1) {
      final oldAppointment = _appointments[index];
      _appointments[index] = Appointment(
        id: oldAppointment.id,
        serviceName: oldAppointment.serviceName,
        serviceId: oldAppointment.serviceId,
        date: oldAppointment.date,
        timeSlot: oldAppointment.timeSlot,
        queueNumber: oldAppointment.queueNumber,
        status: status,
        priority: oldAppointment.priority,
        applicantName: oldAppointment.applicantName,
        contactNumber: oldAppointment.contactNumber,
        uploadedDocuments: oldAppointment.uploadedDocuments,
      );
      notifyListeners();
    }
  }

  void cancelAppointment(String id) {
    updateAppointmentStatus(id, AppointmentStatus.cancelled);
  }
}
