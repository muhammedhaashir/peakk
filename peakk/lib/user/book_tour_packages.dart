

import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';

class BookTourPackages extends StatefulWidget {
  const BookTourPackages({super.key});

  @override
  State<BookTourPackages> createState() => _BookTourPackagesState();
}

class _BookTourPackagesState extends State<BookTourPackages> {
  final formKey = GlobalKey<FormState>();

  final destinationController = TextEditingController();
  final packageController = TextEditingController();
  final startDateController = TextEditingController();
  final endDateController = TextEditingController();
  final travellersController = TextEditingController();
  final budgetController = TextEditingController();
  final durationController = TextEditingController();

  final Color primary = const Color(0xFF167D72);
  final Color background = const Color(0xFFF4F8F7);

  DateTime? selectedStartDate;
  DateTime? selectedEndDate;

  List<Map<String, dynamic>> packages = [
    {
      'name': 'Munnar Hill Adventure',
      'location': 'Munnar, Kerala',
      'duration': '3 Days / 2 Nights',
      'price': 4500,
      'rating': '4.9',
      'image':
          'https://images.unsplash.com/photo-1602216056096-3b40cc0e7b4b',
      'description':
          'Explore tea plantations, mountain views and beautiful nature.',
    },
    {
      'name': 'Wayanad Nature Escape',
      'location': 'Wayanad, Kerala',
      'duration': '2 Days / 1 Night',
      'price': 3200,
      'rating': '4.8',
      'image':
          'https://images.unsplash.com/photo-1511497584788-876760111969',
      'description':
          'Enjoy waterfalls, forests, sightseeing and nature experiences.',
    },
    {
      'name': 'Goa Beach Holiday',
      'location': 'Goa, India',
      'duration': '4 Days / 3 Nights',
      'price': 7500,
      'rating': '4.7',
      'image':
          'https://images.unsplash.com/photo-1512343879784-a960bf40e7f2',
      'description':
          'Experience beaches, sunset views and coastal activities.',
    },
    {
      'name': 'Manali Mountain Trip',
      'location': 'Manali, Himachal Pradesh',
      'duration': '5 Days / 4 Nights',
      'price': 12000,
      'rating': '4.9',
      'image':
          'https://images.unsplash.com/photo-1626621341517-bbf3d9990a23',
      'description':
          'Discover snow mountains, adventure activities and scenic valleys.',
    },
  ];

  List<Map<String, dynamic>> filteredPackages = [];

  @override
  void initState() {
    super.initState();
    filteredPackages = packages;
  }

  @override
  void dispose() {
    destinationController.dispose();
    packageController.dispose();
    startDateController.dispose();
    endDateController.dispose();
    travellersController.dispose();
    budgetController.dispose();
    durationController.dispose();
    super.dispose();
  }

  // Custom TextFormField

  Widget customField({
    required String label,
    required String hint,
    required IconData icon,
    required TextEditingController controller,
    TextInputType keyboardType = TextInputType.text,
    bool readOnly = false,
    VoidCallback? onTap,
    String? Function(String?)? validator,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: Color(0xFF263B3A),
          ),
        ),

        const SizedBox(height: 8),

        TextFormField(
          controller: controller,
          keyboardType: keyboardType,
          readOnly: readOnly,
          onTap: onTap,
          validator: validator,

          decoration: InputDecoration(
            hintText: hint,
            hintStyle: TextStyle(
              color: Colors.grey.shade500,
              fontSize: 14,
            ),

            prefixIcon: Container(
              margin: const EdgeInsets.all(8),
              padding: const EdgeInsets.all(10),

              decoration: BoxDecoration(
                color: const Color(0xFFDDF4EF),
                borderRadius: BorderRadius.circular(12),
              ),

              child: Icon(
                icon,
                color: primary,
                size: 20,
              ),
            ),

            filled: true,
            fillColor: Colors.white,

            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 16,
            ),

            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(18),
              borderSide: BorderSide(
                color: Colors.grey.shade200,
              ),
            ),

            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(18),
              borderSide: BorderSide(
                color: Colors.grey.shade200,
              ),
            ),

            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(18),
              borderSide: BorderSide(
                color: primary,
                width: 1.5,
              ),
            ),
          ),
        ),
      ],
    );
  }

  // Date picker

  Future<void> selectDate(
    TextEditingController controller,
    bool isStartDate,
  ) async {
    DateTime initialDate = DateTime.now();

    if (isStartDate && selectedStartDate != null) {
      initialDate = selectedStartDate!;
    }

    if (!isStartDate && selectedEndDate != null) {
      initialDate = selectedEndDate!;
    }

    DateTime firstDate = DateTime.now();

    if (!isStartDate && selectedStartDate != null) {
      firstDate = selectedStartDate!;
    }

    final picked = await showDatePicker(
      context: context,
      initialDate: initialDate,
      firstDate: firstDate,
      lastDate: DateTime(2035),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.light(
              primary: primary,
            ),
          ),
          child: child!,
        );
      },
    );

    if (picked != null) {
      setState(() {
        controller.text =
            '${picked.day}/${picked.month}/${picked.year}';

        if (isStartDate) {
          selectedStartDate = picked;

          if (selectedEndDate != null &&
              selectedEndDate!.isBefore(picked)) {
            selectedEndDate = null;
            endDateController.clear();
          }
        } else {
          selectedEndDate = picked;
        }

        if (selectedStartDate != null &&
            selectedEndDate != null) {
          int days = selectedEndDate!
                  .difference(selectedStartDate!)
                  .inDays +
              1;

          durationController.text = '$days Days';
        }
      });
    }
  }

  // Search packages

  void searchPackages() {
    String destination =
        destinationController.text.toLowerCase().trim();

    String packageName =
        packageController.text.toLowerCase().trim();

    double? budget =
        double.tryParse(budgetController.text.trim());

    setState(() {
      filteredPackages = packages.where((item) {
        bool destinationMatch =
            destination.isEmpty ||
            item['location'].toLowerCase().contains(destination) ||
            item['name'].toLowerCase().contains(destination);

        bool packageMatch =
            packageName.isEmpty ||
            item['name'].toLowerCase().contains(packageName);

        bool budgetMatch =
            budget == null || item['price'] <= budget;

        return destinationMatch && packageMatch && budgetMatch;
      }).toList();
    });
  }

  // Package card

  Widget packageCard(Map<String, dynamic> item) {
    return Container(
      margin: const EdgeInsets.only(bottom: 18),

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(
          color: Colors.grey.shade200,
        ),

        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Package image

          ClipRRect(
            borderRadius: const BorderRadius.vertical(
              top: Radius.circular(22),
            ),

            child: Stack(
              children: [
                Image.network(
                  item['image'],
                  width: double.infinity,
                  height: 210,
                  fit: BoxFit.cover,

                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      height: 210,
                      color: const Color(0xFFDDF4EF),
                      child: Icon(
                        Icons.landscape,
                        color: primary,
                        size: 60,
                      ),
                    );
                  },
                ),

                // Rating badge

                Positioned(
                  top: 14,
                  left: 14,

                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 8,
                    ),

                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                    ),

                    child: Row(
                      children: [
                        const Icon(
                          Icons.star,
                          color: Colors.orange,
                          size: 17,
                        ),

                        const SizedBox(width: 5),

                        Text(
                          item['rating'],
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                // Favourite

                Positioned(
                  top: 14,
                  right: 14,

                  child: Container(
                    padding: const EdgeInsets.all(10),

                    decoration: const BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                    ),

                    child: Icon(
                      Icons.favorite_border,
                      color: primary,
                    ),
                  ),
                ),

                // Duration badge

                Positioned(
                  bottom: 14,
                  left: 14,

                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 8,
                    ),

                    decoration: BoxDecoration(
                      color: primary,
                      borderRadius: BorderRadius.circular(20),
                    ),

                    child: Text(
                      item['duration'],
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Package details

          Padding(
            padding: const EdgeInsets.all(16),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item['name'],
                  style: const TextStyle(
                    fontSize: 19,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 8),

                Row(
                  children: [
                    Icon(
                      Icons.location_on_outlined,
                      size: 18,
                      color: Colors.grey.shade600,
                    ),

                    const SizedBox(width: 5),

                    Expanded(
                      child: Text(
                        item['location'],
                        style: TextStyle(
                          color: Colors.grey.shade600,
                          fontSize: 13,
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 10),

                Text(
                  item['description'],
                  style: TextStyle(
                    color: Colors.grey.shade700,
                    height: 1.5,
                    fontSize: 13,
                  ),
                ),

                const SizedBox(height: 16),

                Row(
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Starting from',
                          style: TextStyle(
                            color: Colors.grey.shade600,
                            fontSize: 12,
                          ),
                        ),

                        const SizedBox(height: 4),

                        Text(
                          '₹${item['price']} / person',
                          style: TextStyle(
                            color: primary,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),

                    const Spacer(),

                    ElevatedButton(
                      onPressed: () {
                        openBookingForm(item);
                      },

                      style: ElevatedButton.styleFrom(
                        backgroundColor: primary,
                        foregroundColor: Colors.white,

                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),

                      child: const Text('Book Now'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Booking form popup

  void openBookingForm(Map<String, dynamic> item) {
    travellersController.clear();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,

      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(25),
        ),
      ),

      builder: (context) {
        return StatefulBuilder(
          builder: (context, modalSetState) {
            return Padding(
              padding: EdgeInsets.only(
                left: 20,
                right: 20,
                top: 20,
                bottom: MediaQuery.of(context).viewInsets.bottom + 20,
              ),

              child: SingleChildScrollView(
                child: Form(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Package image

                      ClipRRect(
                        borderRadius: BorderRadius.circular(18),

                        child: Image.network(
                          item['image'],
                          height: 180,
                          width: double.infinity,
                          fit: BoxFit.cover,

                          errorBuilder: (context, error, stackTrace) {
                            return Container(
                              height: 180,
                              color: const Color(0xFFDDF4EF),
                              child: Icon(
                                Icons.travel_explore,
                                color: primary,
                                size: 55,
                              ),
                            );
                          },
                        ),
                      ),

                      const SizedBox(height: 18),

                      Text(
                        'Book ${item['name']}',
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 8),

                      Text(
                        '${item['location']} • ₹${item['price']} / person',
                        style: TextStyle(
                          color: Colors.grey.shade600,
                        ),
                      ),

                      const SizedBox(height: 20),

                      // Travellers

                      customField(
                        label: 'Number of Travellers',
                        hint: 'e.g. 2',
                        icon: Icons.people_outline,
                        controller: travellersController,
                        keyboardType: TextInputType.number,
                      ),

                      const SizedBox(height: 18),

                      // Start date

                      customField(
                        label: 'Travel Start Date',
                        hint: 'Select start date',
                        icon: Icons.calendar_today,
                        controller: startDateController,
                        readOnly: true,
                        onTap: () {
                          selectDate(startDateController, true);
                          modalSetState(() {});
                        },
                      ),

                      const SizedBox(height: 18),

                      // End date

                      customField(
                        label: 'Travel End Date',
                        hint: 'Select end date',
                        icon: Icons.event,
                        controller: endDateController,
                        readOnly: true,
                        onTap: () {
                          selectDate(endDateController, false);
                          modalSetState(() {});
                        },
                      ),

                      const SizedBox(height: 18),

                      // Duration

                      customField(
                        label: 'Trip Duration',
                        hint: 'Automatically calculated',
                        icon: Icons.timelapse,
                        controller: durationController,
                        readOnly: true,
                      ),

                      const SizedBox(height: 20),

                      // Booking button

                      SizedBox(
                        width: double.infinity,
                        height: 55,

                        child: ElevatedButton(
                          onPressed: () {
                            if (travellersController.text.isEmpty ||
                                selectedStartDate == null ||
                                selectedEndDate == null) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text(
                                    'Please enter travellers and travel dates',
                                  ),
                                ),
                              );
                              return;
                            }

                            int travellers = int.tryParse(
                                  travellersController.text,
                                ) ??
                                0;

                            if (travellers <= 0) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text(
                                    'Please enter a valid traveller count',
                                  ),
                                ),
                              );
                              return;
                            }

                            if (selectedEndDate!
                                .isBefore(selectedStartDate!)) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text(
                                    'End date must be after start date',
                                  ),
                                ),
                              );
                              return;
                            }

                            int totalPrice =
                                item['price'] * travellers;

                            Navigator.pop(context);

                            showBookingConfirmation(
                              item,
                              travellers,
                              totalPrice,
                            );
                          },

                          style: ElevatedButton.styleFrom(
                            backgroundColor: primary,
                            foregroundColor: Colors.white,

                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(18),
                            ),
                          ),

                          child: const Text(
                            'Confirm Booking',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 15),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }

  // Confirmation dialog

  void showBookingConfirmation(
    Map<String, dynamic> item,
    int travellers,
    int totalPrice,
  ) {
    showDialog(
      context: context,

      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(22),
          ),

          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.check_circle,
                color: primary,
                size: 60,
              ),

              const SizedBox(height: 15),

              const Text(
                'Booking Request Submitted!',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 12),

              Text(
                item['name'],
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 8),

              Text(
                'Travellers: $travellers',
              ),

              const SizedBox(height: 8),

              Text(
                'Estimated Total: ₹$totalPrice',
                style: TextStyle(
                  color: primary,
                  fontWeight: FontWeight.bold,
                  fontSize: 17,
                ),
              ),

              const SizedBox(height: 18),

              SizedBox(
                width: double.infinity,

                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },

                  style: ElevatedButton.styleFrom(
                    backgroundColor: primary,
                    foregroundColor: Colors.white,
                  ),

                  child: const Text('Done'),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: background,

      appBar: AppBar(
        backgroundColor: primary,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),

        title: const Text(
          'Tour Packages',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: SingleChildScrollView(
        child: Column(
          children: [
            // Hero header

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),

              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    primary,
                    const Color(0xFF35A99A),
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
                  const Icon(
                    Icons.luggage,
                    color: Colors.white,
                    size: 42,
                  ),

                  const SizedBox(height: 15),

                  const Text(
                    'Book Your Next Adventure',
                    style: TextStyle(
                      fontSize: 26,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 8),

                  Text(
                    'Explore amazing tour packages and '
                    'create unforgettable memories.',
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.9),
                      fontSize: 15,
                      height: 1.5,
                    ),
                  ),
                ],
              ),
            ),

            // Search form

            Padding(
              padding: const EdgeInsets.all(18),

              child: Container(
                padding: const EdgeInsets.all(20),

                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(25),

                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.04),
                      blurRadius: 15,
                    ),
                  ],
                ),

                child: Form(
                  key: formKey,

                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(
                            Icons.search,
                            color: primary,
                            size: 26,
                          ),

                          const SizedBox(width: 10),

                          const Text(
                            'Find Tour Packages',
                            style: TextStyle(
                              fontSize: 19,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 22),

                      customField(
                        label: 'Destination',
                        hint: 'e.g. Munnar, Goa, Manali',
                        icon: Icons.location_on_outlined,
                        controller: destinationController,
                      ),

                      const SizedBox(height: 18),

                      customField(
                        label: 'Package Name',
                        hint: 'e.g. Mountain Adventure',
                        icon: Icons.card_travel,
                        controller: packageController,
                      ),

                      const SizedBox(height: 18),

                      customField(
                        label: 'Budget',
                        hint: 'e.g. 5000',
                        icon: Icons.currency_rupee,
                        controller: budgetController,
                        keyboardType: TextInputType.number,
                      ),

                      const SizedBox(height: 18),

                      customField(
                        label: 'Start Date',
                        hint: 'Select travel date',
                        icon: Icons.calendar_today,
                        controller: startDateController,
                        readOnly: true,
                        onTap: () {
                          selectDate(startDateController, true);
                        },
                      ),

                      const SizedBox(height: 18),

                      customField(
                        label: 'End Date',
                        hint: 'Select return date',
                        icon: Icons.event,
                        controller: endDateController,
                        readOnly: true,
                        onTap: () {
                          selectDate(endDateController, false);
                        },
                      ),

                      const SizedBox(height: 18),

                      customField(
                        label: 'Number of Travellers',
                        hint: 'e.g. 2',
                        icon: Icons.people_outline,
                        controller: travellersController,
                        keyboardType: TextInputType.number,
                      ),

                      const SizedBox(height: 18),

                      customField(
                        label: 'Trip Duration',
                        hint: 'e.g. 3 Days',
                        icon: Icons.timelapse,
                        controller: durationController,
                      ),

                      const SizedBox(height: 24),

                      // Search button

                      SizedBox(
                        width: double.infinity,
                        height: 55,

                        child: ElevatedButton(
                          onPressed: searchPackages,

                          style: ElevatedButton.styleFrom(
                            backgroundColor: primary,
                            foregroundColor: Colors.white,

                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(18),
                            ),
                          ),

                          child: const Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.search),
                              SizedBox(width: 10),

                              Text(
                                'Search Packages',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),

                      const SizedBox(height: 10),

                      TextButton(
                        onPressed: () {
                          destinationController.clear();
                          packageController.clear();
                          budgetController.clear();
                          startDateController.clear();
                          endDateController.clear();
                          travellersController.clear();
                          durationController.clear();

                          selectedStartDate = null;
                          selectedEndDate = null;

                          setState(() {
                            filteredPackages = packages;
                          });
                        },

                        child: Text(
                          'Clear Filters',
                          style: TextStyle(
                            color: primary,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            // Packages list

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 18),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(
                        Icons.explore,
                        color: primary,
                        size: 25,
                      ),

                      const SizedBox(width: 10),

                      const Expanded(
                        child: Text(
                          'Popular Tour Packages',
                          style: TextStyle(
                            fontSize: 19,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),

                      Text(
                        '${filteredPackages.length} packages',
                        style: TextStyle(
                          color: Colors.grey.shade600,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 16),

                  if (filteredPackages.isEmpty)
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(30),

                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                      ),

                      child: Column(
                        children: [
                          Icon(
                            Icons.search_off,
                            size: 50,
                            color: primary,
                          ),

                          const SizedBox(height: 12),

                          const Text(
                            'No packages found',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          const SizedBox(height: 8),

                          const Text(
                            'Try changing your search filters.',
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    ),

                  ...filteredPackages.map(
                    (item) => packageCard(item),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),
          ],
        ),
      ),

      // Bottom navigation

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 3,
        selectedItemColor: primary,
        unselectedItemColor: Colors.grey,
        backgroundColor: Colors.white,
        type: BottomNavigationBarType.fixed,

        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            label: 'Home',
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.search),
            label: 'Explore',
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.favorite_border),
            label: 'Favourite',
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.luggage),
            label: 'Trips',
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}