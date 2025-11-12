# eBarangay - Local Government Appointment Application

## Overview
eBarangay is a Flutter web application designed to make barangay services accessible to everyone, especially Persons with Disabilities (PWD). The app allows citizens to schedule appointments for various barangay services with features optimized for accessibility.

## Project Purpose
Simplify the process of obtaining barangay certificates and services by providing an easy-to-use appointment booking system with:
- Large touch targets for easy interaction
- High contrast mode for better visibility
- Adjustable font sizes for readability
- Priority queuing for PWD, senior citizens, and pregnant women
- Simple, intuitive navigation

## Current Features

### Core Functionality
- **Service Selection**: Browse 5 barangay services with detailed information
  - Barangay Clearance
  - Certificate of Indigency
  - Certificate of Residency
  - Good Moral Character Certificate
  - Business Clearance
  
- **Appointment Booking**: 
  - Calendar-based date selection (weekdays only)
  - Multiple time slot options
  - Priority queue selection (Regular, PWD, Senior Citizen, Pregnant Woman)
  - User information collection
  
- **Appointment Management**:
  - View upcoming appointments
  - View past appointments
  - Cancel appointments
  - Queue number generation
  
- **Accessibility Features**:
  - Adjustable font size (12-24px)
  - High contrast mode
  - Material Design 3 with large touch targets
  - Screen reader compatible with semantic widgets

### Barangay Services Included
1. **Barangay Clearance** (₱50) - 10-60 minutes processing
2. **Certificate of Indigency** (FREE) - 5-14 minutes processing
3. **Certificate of Residency** (₱50) - 10-60 minutes processing
4. **Good Moral Character Certificate** (₱50) - 10-60 minutes processing
5. **Business Clearance** (₱100) - Same day to 2-3 days processing

## Project Architecture

### Directory Structure
```
ebarangay/
├── lib/
│   ├── main.dart                    # App entry point with providers
│   ├── models/                      # Data models
│   │   ├── barangay_service.dart    # Service information model
│   │   └── appointment.dart         # Appointment model
│   ├── providers/                   # State management
│   │   ├── appointment_provider.dart   # Appointment state
│   │   └── accessibility_provider.dart # Accessibility settings
│   ├── screens/                     # UI screens
│   │   ├── home_screen.dart         # Main dashboard
│   │   ├── service_info_screen.dart # Service details
│   │   ├── booking_screen.dart      # Appointment booking
│   │   ├── confirmation_screen.dart # Booking confirmation
│   │   ├── appointment_list_screen.dart # Appointments list
│   │   └── settings_screen.dart     # Accessibility settings
│   ├── widgets/                     # Reusable components
│   └── utils/                       # Utility functions
└── pubspec.yaml                     # Dependencies
```

### Technologies Used
- **Flutter 3.9.2+**: Cross-platform UI framework
- **Dart 3.8**: Programming language
- **Provider 6.1+**: State management
- **Table Calendar 3.0+**: Calendar widget
- **Image Picker 1.0+**: Document upload
- **Shared Preferences 2.2+**: Local storage
- **Flutter TTS 4.0+**: Text-to-speech support

## Recent Changes
- **2025-11-12**: Initial project creation
  - Set up Flutter development environment
  - Created complete app structure with all screens
  - Implemented accessibility features (high contrast, font sizing)
  - Built appointment booking system with calendar and time slots
  - Added priority queue system for PWD, seniors, and pregnant women
  - Configured workflow to run Flutter web on port 5000

## Development Setup

### Running the Application
The app runs automatically via the configured workflow. To manually run:
```bash
export PATH="/home/runner/flutter/bin:$PATH"
cd ebarangay
flutter run -d web-server --web-port 5000 --web-hostname 0.0.0.0
```

### Installing Dependencies
```bash
cd ebarangay
flutter pub get
```

## User Preferences
- Default font size: 16px (adjustable from 12-24px)
- High contrast mode: Available via Settings
- All text follows Material Design 3 typography guidelines
- Minimum touch target size: 56px for accessibility

## Next Steps (Future Enhancements)
1. Add real-time queue status monitoring
2. Implement user accounts with appointment history
3. Create barangay admin panel for managing appointments
4. Add push notifications for appointment reminders
5. Implement QR code generation for appointment verification
6. Add offline mode for viewing saved appointments
7. Integrate with actual barangay database systems
8. Add SMS notifications via integration
9. Multi-language support (Tagalog, Cebuano, etc.)
10. Enhanced document upload with verification

## Notes
- The application is optimized for accessibility and PWD users
- All appointments are stored in memory (no persistent database in MVP)
- Weekends (Saturday/Sunday) are disabled for appointments
- Priority queue members receive expedited service at barangay hall
