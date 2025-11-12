import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:table_calendar/table_calendar.dart';
import '../models/barangay_service.dart';
import '../models/appointment.dart';
import '../providers/appointment_provider.dart';
import '../widgets/document_upload_widget.dart';
import 'confirmation_screen.dart';

class BookingScreen extends StatefulWidget {
  final BarangayService service;

  const BookingScreen({super.key, required this.service});

  @override
  State<BookingScreen> createState() => _BookingScreenState();
}

class _BookingScreenState extends State<BookingScreen> {
  DateTime _selectedDate = DateTime.now();
  DateTime _focusedDate = DateTime.now();
  String? _selectedTimeSlot;
  PriorityType _priorityType = PriorityType.regular;
  List<String> _uploadedDocuments = [];
  
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _contactController = TextEditingController();

  final List<String> _timeSlots = [
    '8:00 AM - 9:00 AM',
    '9:00 AM - 10:00 AM',
    '10:00 AM - 11:00 AM',
    '11:00 AM - 12:00 PM',
    '1:00 PM - 2:00 PM',
    '2:00 PM - 3:00 PM',
    '3:00 PM - 4:00 PM',
    '4:00 PM - 5:00 PM',
  ];

  @override
  void dispose() {
    _nameController.dispose();
    _contactController.dispose();
    super.dispose();
  }

  void _bookAppointment() {
    if (_formKey.currentState!.validate() && _selectedTimeSlot != null) {
      final appointment = Appointment(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        serviceName: widget.service.name,
        serviceId: widget.service.id,
        date: _selectedDate,
        timeSlot: _selectedTimeSlot!,
        queueNumber: _generateQueueNumber(),
        status: AppointmentStatus.upcoming,
        priority: _priorityType,
        applicantName: _nameController.text,
        contactNumber: _contactController.text,
        uploadedDocuments: _uploadedDocuments,
      );

      Provider.of<AppointmentProvider>(context, listen: false)
          .addAppointment(appointment);

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => ConfirmationScreen(appointment: appointment),
        ),
      );
    } else if (_selectedTimeSlot == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select a time slot')),
      );
    }
  }

  String _generateQueueNumber() {
    final prefix = _priorityType == PriorityType.regular ? 'R' : 'P';
    final number = DateTime.now().millisecondsSinceEpoch % 1000;
    return '$prefix-${number.toString().padLeft(3, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Book Appointment'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                widget.service.name,
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
              ),
              const SizedBox(height: 24),
              Text(
                'Select Date',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
              ),
              const SizedBox(height: 12),
              Card(
                child: TableCalendar(
                  firstDay: DateTime.now(),
                  lastDay: DateTime.now().add(const Duration(days: 60)),
                  focusedDay: _focusedDate,
                  selectedDayPredicate: (day) => isSameDay(_selectedDate, day),
                  onDaySelected: (selectedDay, focusedDay) {
                    if (selectedDay.weekday != DateTime.saturday &&
                        selectedDay.weekday != DateTime.sunday) {
                      setState(() {
                        _selectedDate = selectedDay;
                        _focusedDate = focusedDay;
                      });
                    }
                  },
                  calendarFormat: CalendarFormat.month,
                  availableCalendarFormats: const {
                    CalendarFormat.month: 'Month',
                  },
                  enabledDayPredicate: (day) {
                    return day.weekday != DateTime.saturday &&
                        day.weekday != DateTime.sunday;
                  },
                  calendarStyle: CalendarStyle(
                    selectedDecoration: BoxDecoration(
                      color: Theme.of(context).colorScheme.primary,
                      shape: BoxShape.circle,
                    ),
                    todayDecoration: BoxDecoration(
                      color: Theme.of(context).colorScheme.primaryContainer,
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 24),
              Text(
                'Select Time Slot',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
              ),
              const SizedBox(height: 12),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: _timeSlots.map((slot) {
                  final isSelected = _selectedTimeSlot == slot;
                  return ChoiceChip(
                    label: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      child: Text(slot),
                    ),
                    selected: isSelected,
                    onSelected: (selected) {
                      setState(() {
                        _selectedTimeSlot = selected ? slot : null;
                      });
                    },
                  );
                }).toList(),
              ),
              const SizedBox(height: 24),
              Text(
                'Priority Queue',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
              ),
              const SizedBox(height: 12),
              ...PriorityType.values.map((type) {
                String label = '';
                String description = '';
                switch (type) {
                  case PriorityType.regular:
                    label = 'Regular';
                    description = 'Standard queue';
                    break;
                  case PriorityType.pwd:
                    label = 'PWD (Person with Disability)';
                    description = 'Priority queue for PWD';
                    break;
                  case PriorityType.senior:
                    label = 'Senior Citizen';
                    description = 'Priority queue for seniors (60+)';
                    break;
                  case PriorityType.pregnant:
                    label = 'Pregnant Woman';
                    description = 'Priority queue for pregnant women';
                    break;
                }
                return RadioListTile<PriorityType>(
                  title: Text(label),
                  subtitle: Text(description),
                  value: type,
                  groupValue: _priorityType,
                  onChanged: (value) {
                    setState(() {
                      _priorityType = value!;
                    });
                  },
                );
              }),
              const SizedBox(height: 24),
              Text(
                'Your Information',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(
                  labelText: 'Full Name',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.person),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter your name';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _contactController,
                decoration: const InputDecoration(
                  labelText: 'Contact Number',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.phone),
                  hintText: '09XX XXX XXXX',
                ),
                keyboardType: TextInputType.phone,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter your contact number';
                  }
                  if (value.length < 10) {
                    return 'Please enter a valid contact number';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 24),
              DocumentUploadWidget(
                onDocumentsChanged: (documents) {
                  setState(() {
                    _uploadedDocuments = documents;
                  });
                },
              ),
              const SizedBox(height: 32),
              ElevatedButton(
                onPressed: _bookAppointment,
                child: const Text('Confirm Appointment'),
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }
}
