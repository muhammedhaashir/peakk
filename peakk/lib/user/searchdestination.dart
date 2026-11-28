

import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';

class SearchDestination extends StatefulWidget {
  const SearchDestination({super.key});

  @override
  State<SearchDestination> createState() => _SearchDestinationState();
}

class _SearchDestinationState extends State<SearchDestination> {
  final formKey = GlobalKey<FormState>();

  final destinationController = TextEditingController();
  final locationController = TextEditingController();
  final categoryController = TextEditingController();
  final budgetController = TextEditingController();
  final startDateController = TextEditingController();
  final endDateController = TextEditingController();
  final durationController = TextEditingController();
  final companionController = TextEditingController();
  final activitiesController = TextEditingController();

  final Color primaryColor = const Color(0xFF167D72);
  final Color backgroundColor = const Color(0xFFF5F8F7);

  @override
  void dispose() {
    destinationController.dispose();
    locationController.dispose();
    categoryController.dispose();
    budgetController.dispose();
    startDateController.dispose();
    endDateController.dispose();
    durationController.dispose();
    companionController.dispose();
    activitiesController.dispose();
    super.dispose();
  }

  // Date picker
  Future<void> selectDate(TextEditingController controller) async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2035),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.fromSeed(
              seedColor: primaryColor,
            ),
          ),
          child: child!,
        );
      },
    );

    if (pickedDate != null) {
      controller.text =
          "${pickedDate.day}/${pickedDate.month}/${pickedDate.year}";
    }
  }

  // Custom TextFormField
  Widget customField({
    required String label,
    required String hint,
    required IconData icon,
    required TextEditingController controller,
    int maxLines = 1,
    TextInputType keyboardType = TextInputType.text,
    bool readOnly = false,
    VoidCallback? onTap,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: Color(0xFF263B39),
          ),
        ),
        const SizedBox(height: 9),

        TextFormField(
          controller: controller,
          maxLines: maxLines,
          keyboardType: keyboardType,
          readOnly: readOnly,
          onTap: onTap,
          validator: (value) {
            if (value == null || value.trim().isEmpty) {
              return 'Please enter $label';
            }
            return null;
          },
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: TextStyle(
              color: Colors.grey.shade400,
              fontSize: 14,
            ),
            prefixIcon: Icon(
              icon,
              color: primaryColor,
              size: 21,
            ),
            filled: true,
            fillColor: Colors.white,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 17,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: BorderSide(
                color: Colors.grey.shade200,
              ),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: BorderSide(
                color: Colors.grey.shade200,
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: BorderSide(
                color: primaryColor,
                width: 1.5,
              ),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: const BorderSide(
                color: Colors.red,
              ),
            ),
          ),
        ),
      ],
    );
  }

  // Search button
  void searchDestination() {
    if (formKey.currentState!.validate()) {
      final destinationData = {
        'destination': destinationController.text,
        'location': locationController.text,
        'category': categoryController.text,
        'budget': budgetController.text,
        'start_date': startDateController.text,
        'end_date': endDateController.text,
        'duration': durationController.text,
        'companions': companionController.text,
        'activities': activitiesController.text,
      };

      debugPrint(destinationData.toString());

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('Destination search submitted!'),
          backgroundColor: primaryColor,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,

      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [

              // HEADER
              Container(
                width: double.infinity,
                padding: const EdgeInsets.fromLTRB(22, 25, 22, 30),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      primaryColor,
                      const Color(0xFF20A090),
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: const BorderRadius.only(
                    bottomLeft: Radius.circular(30),
                    bottomRight: Radius.circular(30),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    // Back button
                    Row(
                      children: [
                        Container(
                          height: 42,
                          width: 42,
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.18),
                            borderRadius: BorderRadius.circular(13),
                          ),
                          child: IconButton(
                            icon: const Icon(
                              Icons.arrow_back,
                              color: Colors.white,
                            ),
                            onPressed: () {
                              Navigator.pop(context);
                            },
                          ),
                        ),

                        const Spacer(),

                        const Text(
                          'PEAKK',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 2,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 28),

                    const Text(
                      'Find Your Next\nAdventure',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 29,
                        fontWeight: FontWeight.bold,
                        height: 1.3,
                      ),
                    ),

                    const SizedBox(height: 10),

                    Text(
                      'Discover beautiful places and plan your perfect trip.',
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.85),
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ),

              // FORM
              Padding(
                padding: const EdgeInsets.all(20),

                child: Form(
                  key: formKey,

                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [

                      // Section title
                      const Text(
                        'Plan Your Trip',
                        style: TextStyle(
                          fontSize: 21,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF263B39),
                        ),
                      ),

                      const SizedBox(height: 6),

                      Text(
                        'Enter your travel preferences below',
                        style: TextStyle(
                          color: Colors.grey.shade600,
                          fontSize: 13,
                        ),
                      ),

                      const SizedBox(height: 22),

                      // Destination
                      customField(
                        label: 'Destination Name',
                        hint: 'Where do you want to go?',
                        icon: Icons.explore_outlined,
                        controller: destinationController,
                      ),

                      const SizedBox(height: 18),

                      // Location
                      customField(
                        label: 'Location',
                        hint: 'Country, state or city',
                        icon: Icons.location_on_outlined,
                        controller: locationController,
                      ),

                      const SizedBox(height: 18),

                      // Category
                      customField(
                        label: 'Destination Category',
                        hint: 'Beach, mountain, city, adventure...',
                        icon: Icons.category_outlined,
                        controller: categoryController,
                      ),

                      const SizedBox(height: 18),

                      // Budget
                      customField(
                        label: 'Travel Budget',
                        hint: 'Enter budget (₹)',
                        icon: Icons.currency_rupee,
                        controller: budgetController,
                        keyboardType: TextInputType.number,
                      ),

                      const SizedBox(height: 18),

                      // Start date
                      customField(
                        label: 'Start Date',
                        hint: 'Select your travel date',
                        icon: Icons.calendar_month_outlined,
                        controller: startDateController,
                        readOnly: true,
                        onTap: () => selectDate(startDateController),
                      ),

                      const SizedBox(height: 18),

                      // End date
                      customField(
                        label: 'End Date',
                        hint: 'Select return date',
                        icon: Icons.event_outlined,
                        controller: endDateController,
                        readOnly: true,
                        onTap: () => selectDate(endDateController),
                      ),

                      const SizedBox(height: 18),

                      // Duration
                      customField(
                        label: 'Trip Duration',
                        hint: 'Example: 3 days, 2 nights',
                        icon: Icons.schedule_outlined,
                        controller: durationController,
                      ),

                      const SizedBox(height: 18),

                      // Companion
                      customField(
                        label: 'Travel Companions',
                        hint: 'Solo, friends, family, couple...',
                        icon: Icons.people_outline,
                        controller: companionController,
                      ),

                      const SizedBox(height: 18),

                      // Activities
                      customField(
                        label: 'Activities',
                        hint: 'Trekking, camping, sightseeing...',
                        icon: Icons.local_activity_outlined,
                        controller: activitiesController,
                        maxLines: 3,
                      ),

                      const SizedBox(height: 28),

                      // SEARCH BUTTON
                      SizedBox(
                        width: double.infinity,
                        height: 58,
                        child: ElevatedButton(
                          onPressed: searchDestination,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: primaryColor,
                            foregroundColor: Colors.white,
                            elevation: 3,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(17),
                            ),
                          ),
                          child: const Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.search, size: 22),
                              SizedBox(width: 10),
                              Text(
                                'Search Destination',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),

                      const SizedBox(height: 25),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}