class BarangayService {
  final String id;
  final String name;
  final String description;
  final List<String> requirements;
  final String processingTime;
  final double fee;
  final String iconName;

  BarangayService({
    required this.id,
    required this.name,
    required this.description,
    required this.requirements,
    required this.processingTime,
    required this.fee,
    required this.iconName,
  });

  static List<BarangayService> getAllServices() {
    return [
      BarangayService(
        id: 'clearance',
        name: 'Barangay Clearance',
        description: 'Official document certifying you\'re a resident in good standing',
        requirements: [
          'Valid Government-issued ID',
          'Proof of Residency (utility bill, barangay ID)',
          'Community Tax Certificate (Cedula)',
          '1 recent photo',
        ],
        processingTime: '10-60 minutes (same day)',
        fee: 50.00,
        iconName: 'verified_user',
      ),
      BarangayService(
        id: 'indigency',
        name: 'Certificate of Indigency',
        description: 'Certifies low-income status for assistance programs',
        requirements: [
          'Valid ID',
          'Proof of Residency',
          'Statement of Purpose',
          'Interview with barangay officials',
        ],
        processingTime: '5-14 minutes',
        fee: 0.00,
        iconName: 'support',
      ),
      BarangayService(
        id: 'residency',
        name: 'Certificate of Residency',
        description: 'Proof that you are a resident of the barangay',
        requirements: [
          'Valid Government-issued ID',
          'Proof of Residency',
          'Community Tax Certificate',
        ],
        processingTime: '10-60 minutes (same day)',
        fee: 50.00,
        iconName: 'home',
      ),
      BarangayService(
        id: 'good_moral',
        name: 'Good Moral Character Certificate',
        description: 'Confirms good standing with no derogatory records',
        requirements: [
          'Valid ID',
          'Proof of Residency',
          'Statement of Purpose',
        ],
        processingTime: '10-60 minutes (same day)',
        fee: 50.00,
        iconName: 'stars',
      ),
      BarangayService(
        id: 'business',
        name: 'Business Clearance',
        description: 'For businesses operating in the barangay',
        requirements: [
          'Business Registration Documents',
          'Valid ID of Business Owner',
          'Proof of Business Address',
          'Previous Business Permit',
        ],
        processingTime: 'Same day to 2-3 days',
        fee: 100.00,
        iconName: 'business',
      ),
    ];
  }
}
