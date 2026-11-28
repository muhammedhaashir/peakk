


import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';

class TravelPreferences extends StatefulWidget {
  const TravelPreferences({super.key});

  @override
  State<TravelPreferences> createState() => _TravelPreferencesState();
}

class _TravelPreferencesState extends State<TravelPreferences> {
  final travelStyleController = TextEditingController();
  final destinationController = TextEditingController();
  final budgetController = TextEditingController();
  final companionController = TextEditingController();
  final transportController = TextEditingController();
  final activitiesController = TextEditingController();
  final durationController = TextEditingController();
  final requirementsController = TextEditingController();

  final Color primary = const Color(0xFF167D72);

  @override
  void dispose() {
    travelStyleController.dispose();
    destinationController.dispose();
    budgetController.dispose();
    companionController.dispose();
    transportController.dispose();
    activitiesController.dispose();
    durationController.dispose();
    requirementsController.dispose();
    super.dispose();
  }

  // Custom TextFormField
  Widget customField({
    required String label,
    required String hint,
    required IconData icon,
    required TextEditingController controller,
    int maxLines = 1,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: Color(0xFF263C39),
          ),
        ),

        const SizedBox(height: 9),

        TextFormField(
          controller: controller,
          maxLines: maxLines,
          keyboardType: keyboardType,
          cursorColor: primary,
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: const TextStyle(
              color: Color(0xFF9AA8A5),
              fontSize: 14,
            ),

            prefixIcon: Padding(
              padding: const EdgeInsets.all(8),
              child: Container(
                decoration: BoxDecoration(
                  color: const Color(0xFFE8F5F2),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(
                  icon,
                  color: primary,
                  size: 20,
                ),
              ),
            ),

            filled: true,
            fillColor: Colors.white,

            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 18,
            ),

            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: const BorderSide(
                color: Color(0xFFE1EAE7),
              ),
            ),

            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: const BorderSide(
                color: Color(0xFFE1EAE7),
                width: 1.2,
              ),
            ),

            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: BorderSide(
                color: primary,
                width: 1.8,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget sectionTitle(String title, String subtitle) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Color(0xFF263C39),
          ),
        ),
        const SizedBox(height: 5),
        Text(
          subtitle,
          style: const TextStyle(
            fontSize: 12,
            color: Colors.grey,
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F7F6),

      appBar: AppBar(
        backgroundColor: const Color(0xFFF3F7F6),
        elevation: 0,
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.arrow_back_ios_new),
          color: const Color(0xFF263C39),
        ),
        title: const Text(
          'Travel Preferences',
          style: TextStyle(
            color: Color(0xFF263C39),
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(18),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header Card
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    primary,
                    const Color(0xFF36A18E),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(24),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    Icons.travel_explore,
                    color: Colors.white,
                    size: 36,
                  ),
                  SizedBox(height: 14),
                  Text(
                    'Plan Your Perfect Journey',
                    style: TextStyle(
                      fontSize: 21,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Tell us about your travel preferences '
                    'to discover trips that suit you.',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 13,
                      height: 1.5,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 28),

            // Travel Details
            sectionTitle(
              'Travel Details',
              'Tell us what kind of travel you prefer',
            ),

            const SizedBox(height: 20),

            customField(
              label: 'Travel Style',
              hint: 'Adventure, Relaxation, Luxury, Cultural',
              icon: Icons.explore_outlined,
              controller: travelStyleController,
            ),

            const SizedBox(height: 18),

            customField(
              label: 'Destination Preference',
              hint: 'Mountains, Beaches, Cities, Forests',
              icon: Icons.location_on_outlined,
              controller: destinationController,
            ),

            const SizedBox(height: 18),

            customField(
              label: 'Travel Budget',
              hint: 'Enter your budget (₹)',
              icon: Icons.currency_rupee,
              controller: budgetController,
              keyboardType: TextInputType.number,
            ),

            const SizedBox(height: 18),

            customField(
              label: 'Travel Companions',
              hint: 'Solo, Friends, Family, Couple',
              icon: Icons.people_outline,
              controller: companionController,
            ),

            const SizedBox(height: 18),

            customField(
              label: 'Transportation Preference',
              hint: 'Car, Bike, Train, Bus, Flight',
              icon: Icons.directions_transit,
              controller: transportController,
            ),

            const SizedBox(height: 18),

            customField(
              label: 'Favourite Activities',
              hint: 'Trekking, Camping, Photography',
              icon: Icons.local_activity_outlined,
              controller: activitiesController,
              maxLines: 2,
            ),

            const SizedBox(height: 18),

            customField(
              label: 'Preferred Trip Duration',
              hint: '1 day, 2 days, 1 week etc.',
              icon: Icons.calendar_month_outlined,
              controller: durationController,
            ),

            const SizedBox(height: 18),

            customField(
              label: 'Special Requirements',
              hint: 'Any other preferences or requirements',
              icon: Icons.notes_outlined,
              controller: requirementsController,
              maxLines: 3,
            ),

            const SizedBox(height: 30),

            // Save Button
            SizedBox(
              width: double.infinity,
              height: 58,
              child: ElevatedButton(
                onPressed: () {
                  final preferences = {
                    'travel_style': travelStyleController.text,
                    'destination': destinationController.text,
                    'budget': budgetController.text,
                    'companions': companionController.text,
                    'transport': transportController.text,
                    'activities': activitiesController.text,
                    'duration': durationController.text,
                    'requirements': requirementsController.text,
                  };

                  debugPrint(preferences.toString());

                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Travel preferences saved successfully!'),
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: primary,
                  foregroundColor: Colors.white,
                  elevation: 3,
                  shadowColor: primary.withOpacity(0.3),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.save_outlined),
                    SizedBox(width: 10),
                    Text(
                      'Save Preferences',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
