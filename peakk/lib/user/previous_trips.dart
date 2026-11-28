import 'package:flutter/material.dart';

class PreviousTrips extends StatefulWidget {
  const PreviousTrips({super.key});

  @override
  State<PreviousTrips> createState() => _PreviousTripsState();
}

class _PreviousTripsState extends State<PreviousTrips> {
  final searchController = TextEditingController();
  final statusController = TextEditingController();

  final Color primary = const Color(0xFF167D72);
  final Color background = const Color(0xFFF4F8F7);

  String selectedStatus = 'All';

  final List<Map<String, dynamic>> trips = [
    {
      'destination': 'Munnar',
      'location': 'Kerala, India',
      'date': '12 Jun 2026 - 14 Jun 2026',
      'duration': '3 Days / 2 Nights',
      'price': 8500,
      'travellers': 2,
      'rating': 4.9,
      'status': 'Completed',
      'image':
          'https://images.unsplash.com/photo-1602216056096-3b40cc0e7b4b',
      'description':
          'A beautiful mountain trip exploring tea plantations, waterfalls and scenic viewpoints.',
    },
    {
      'destination': 'Goa',
      'location': 'Goa, India',
      'date': '20 Apr 2026 - 24 Apr 2026',
      'duration': '5 Days / 4 Nights',
      'price': 15000,
      'travellers': 3,
      'rating': 4.8,
      'status': 'Completed',
      'image':
          'https://images.unsplash.com/photo-1512343879784-a960bf40e7f2',
      'description':
          'Enjoy beach sunsets, sightseeing, local food and relaxing coastal experiences.',
    },
    {
      'destination': 'Wayanad',
      'location': 'Kerala, India',
      'date': '15 Mar 2026 - 17 Mar 2026',
      'duration': '3 Days / 2 Nights',
      'price': 6000,
      'travellers': 2,
      'rating': 4.7,
      'status': 'Completed',
      'image':
          'https://images.unsplash.com/photo-1511497584788-876760111969',
      'description':
          'Nature getaway with forest views, waterfalls and adventure activities.',
    },
    {
      'destination': 'Manali',
      'location': 'Himachal Pradesh, India',
      'date': '05 Feb 2026 - 10 Feb 2026',
      'duration': '6 Days / 5 Nights',
      'price': 24000,
      'travellers': 2,
      'rating': 0.0,
      'status': 'Cancelled',
      'image':
          'https://images.unsplash.com/photo-1626621341517-bbf3d9990a23',
      'description':
          'Mountain adventure package with valley sightseeing and snow experiences.',
    },
  ];

  List<Map<String, dynamic>> filteredTrips = [];

  @override
  void initState() {
    super.initState();
    filteredTrips = trips;
  }

  @override
  void dispose() {
    searchController.dispose();
    statusController.dispose();
    super.dispose();
  }

  // Custom TextFormField

  Widget customField({
    required String label,
    required String hint,
    required IconData icon,
    required TextEditingController controller,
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
          onChanged: (_) => searchTrips(),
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
              child: Icon(icon, color: primary, size: 20),
            ),
            filled: true,
            fillColor: Colors.white,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 16,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(18),
              borderSide: BorderSide(color: Colors.grey.shade200),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(18),
              borderSide: BorderSide(color: Colors.grey.shade200),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(18),
              borderSide: BorderSide(color: primary, width: 1.5),
            ),
          ),
        ),
      ],
    );
  }

  // Search trips

  void searchTrips() {
    String search = searchController.text.toLowerCase().trim();
    String status = selectedStatus.toLowerCase();

    setState(() {
      filteredTrips = trips.where((trip) {
        bool searchMatch =
            search.isEmpty ||
            trip['destination'].toLowerCase().contains(search) ||
            trip['location'].toLowerCase().contains(search);

        bool statusMatch =
            selectedStatus == 'All' ||
            trip['status'].toLowerCase() == status;

        return searchMatch && statusMatch;
      }).toList();
    });
  }

  // Clear search

  void clearFilters() {
    searchController.clear();
    statusController.clear();

    setState(() {
      selectedStatus = 'All';
      filteredTrips = trips;
    });
  }

  // Status badge

  Widget statusBadge(String status) {
    bool completed = status == 'Completed';

    Color badgeColor = completed
        ? const Color(0xFFE0F4E9)
        : const Color(0xFFFFE7E7);

    Color textColor = completed
        ? const Color(0xFF20804F)
        : const Color(0xFFD64242);

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 7,
      ),
      decoration: BoxDecoration(
        color: badgeColor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            completed ? Icons.check_circle : Icons.cancel,
            color: textColor,
            size: 14,
          ),
          const SizedBox(width: 5),
          Text(
            status,
            style: TextStyle(
              color: textColor,
              fontSize: 12,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  // Trip details bottom sheet

  void showTripDetails(Map<String, dynamic> trip) {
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
        return Padding(
          padding: const EdgeInsets.all(20),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(18),
                  child: Image.network(
                    trip['image'],
                    height: 230,
                    width: double.infinity,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        height: 230,
                        color: const Color(0xFFDDF4EF),
                        child: Icon(
                          Icons.landscape,
                          color: primary,
                          size: 60,
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 18),
                Text(
                  trip['destination'],
                  style: const TextStyle(
                    fontSize: 25,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Icon(Icons.location_on_outlined, color: primary),
                    const SizedBox(width: 5),
                    Text(trip['location']),
                  ],
                ),
                const SizedBox(height: 15),
                statusBadge(trip['status']),
                const SizedBox(height: 15),
                detailRow(Icons.calendar_month, 'Travel Dates', trip['date']),
                detailRow(Icons.timelapse, 'Duration', trip['duration']),
                detailRow(
                  Icons.people_outline,
                  'Travellers',
                  '${trip['travellers']} People',
                ),
                detailRow(
                  Icons.currency_rupee,
                  'Total Cost',
                  '₹${trip['price']}',
                ),
                if (trip['rating'] > 0)
                  detailRow(
                    Icons.star,
                    'Trip Rating',
                    '${trip['rating']} / 5.0',
                  ),
                const SizedBox(height: 15),
                Text(
                  trip['description'],
                  style: TextStyle(
                    color: Colors.grey.shade700,
                    fontSize: 15,
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: 20),
                if (trip['status'] == 'Completed')
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton.icon(
                      onPressed: () {
                        Navigator.pop(context);
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              'Rebooking ${trip['destination']}...',
                            ),
                          ),
                        );
                      },
                      icon: const Icon(Icons.refresh),
                      label: const Text('Book This Trip Again'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: primary,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                      ),
                    ),
                  ),
                const SizedBox(height: 15),
              ],
            ),
          ),
        );
      },
    );
  }

  // Details row

  Widget detailRow(IconData icon, String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        children: [
          Icon(icon, color: primary, size: 21),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              title,
              style: TextStyle(color: Colors.grey.shade600),
            ),
          ),
          Text(
            value,
            style: const TextStyle(
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  // Trip card

  Widget tripCard(Map<String, dynamic> trip) {
    return Container(
      margin: const EdgeInsets.only(bottom: 18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: Colors.grey.shade200),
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
          // Trip image
          ClipRRect(
            borderRadius: const BorderRadius.vertical(
              top: Radius.circular(22),
            ),
            child: Stack(
              children: [
                Image.network(
                  trip['image'],
                  width: double.infinity,
                  height: 200,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      height: 200,
                      color: const Color(0xFFDDF4EF),
                      child: Icon(
                        Icons.landscape,
                        color: primary,
                        size: 60,
                      ),
                    );
                  },
                ),
                Positioned(
                  top: 14,
                  left: 14,
                  child: statusBadge(trip['status']),
                ),
                Positioned(
                  bottom: 14,
                  right: 14,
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
                          Icons.calendar_month,
                          color: Color(0xFF167D72),
                          size: 16,
                        ),
                        const SizedBox(width: 5),
                        Text(
                          trip['duration'],
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Trip details
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  trip['destination'],
                  style: const TextStyle(
                    fontSize: 20,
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
                        trip['location'],
                        style: TextStyle(
                          color: Colors.grey.shade600,
                          fontSize: 13,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Icon(
                      Icons.calendar_today,
                      size: 17,
                      color: primary,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        trip['date'],
                        style: TextStyle(
                          color: Colors.grey.shade700,
                          fontSize: 12,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                Row(
                  children: [
                    // Cost
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Total Trip Cost',
                          style: TextStyle(
                            color: Colors.grey.shade600,
                            fontSize: 12,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '₹${trip['price']}',
                          style: TextStyle(
                            color: primary,
                            fontSize: 19,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    const Spacer(),

                    // Rating
                    if (trip['rating'] > 0)
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFFFFF3D8),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          children: [
                            const Icon(
                              Icons.star,
                              color: Colors.orange,
                              size: 17,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              '${trip['rating']}',
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 15),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () {
                          showTripDetails(trip);
                        },
                        style: OutlinedButton.styleFrom(
                          foregroundColor: primary,
                          side: BorderSide(color: primary),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(13),
                          ),
                          padding: const EdgeInsets.symmetric(vertical: 13),
                        ),
                        child: const Text('View Details'),
                      ),
                    ),
                    const SizedBox(width: 10),
                    if (trip['status'] == 'Completed')
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  'Rebooking ${trip['destination']}...',
                                ),
                              ),
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: primary,
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(13),
                            ),
                            padding: const EdgeInsets.symmetric(vertical: 13),
                          ),
                          child: const Text('Book Again'),
                        ),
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

  @override
  Widget build(BuildContext context) {
    int completedCount = trips.where(
      (trip) => trip['status'] == 'Completed',
    ).length;

    int cancelledCount = trips.where(
      (trip) => trip['status'] == 'Cancelled',
    ).length;

    return Scaffold(
      backgroundColor: background,

      appBar: AppBar(
        backgroundColor: primary,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
        title: const Text(
          'Previous Trips',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: SingleChildScrollView(
        child: Column(
          children: [
            // Header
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
                    Icons.history,
                    color: Colors.white,
                    size: 42,
                  ),
                  const SizedBox(height: 15),
                  const Text(
                    'Your Travel Memories',
                    style: TextStyle(
                      fontSize: 26,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Explore your past adventures and relive '
                    'your favourite travel moments.',
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.9),
                      fontSize: 15,
                      height: 1.5,
                    ),
                  ),
                  const SizedBox(height: 20),

                  // Trip summary
                  Row(
                    children: [
                      Expanded(
                        child: summaryCard(
                          Icons.check_circle_outline,
                          '$completedCount',
                          'Completed',
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: summaryCard(
                          Icons.cancel_outlined,
                          '$cancelledCount',
                          'Cancelled',
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // Search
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
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.search, color: primary, size: 26),
                        const SizedBox(width: 10),
                        const Text(
                          'Search Trip History',
                          style: TextStyle(
                            fontSize: 19,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    customField(
                      label: 'Destination',
                      hint: 'Search destination or location',
                      icon: Icons.location_on_outlined,
                      controller: searchController,
                    ),
                    const SizedBox(height: 18),

                    // Status dropdown
                    const Text(
                      'Trip Status',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF263B3A),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 15),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        border: Border.all(color: Colors.grey.shade200),
                        borderRadius: BorderRadius.circular(18),
                      ),
                      child: DropdownButtonHideUnderline(
                        child: DropdownButton<String>(
                          value: selectedStatus,
                          isExpanded: true,
                          icon: Icon(Icons.keyboard_arrow_down, color: primary),
                          items: const [
                            DropdownMenuItem(
                              value: 'All',
                              child: Text('All Trips'),
                            ),
                            DropdownMenuItem(
                              value: 'Completed',
                              child: Text('Completed'),
                            ),
                            DropdownMenuItem(
                              value: 'Cancelled',
                              child: Text('Cancelled'),
                            ),
                          ],
                          onChanged: (value) {
                            if (value != null) {
                              setState(() {
                                selectedStatus = value;
                              });
                              searchTrips();
                            }
                          },
                        ),
                      ),
                    ),
                    const SizedBox(height: 18),

                    // Clear button
                    SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: OutlinedButton.icon(
                        onPressed: clearFilters,
                        icon: const Icon(Icons.refresh),
                        label: const Text('Reset Filters'),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: primary,
                          side: BorderSide(color: primary),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Trip history list
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.history, color: primary, size: 25),
                      const SizedBox(width: 10),
                      const Expanded(
                        child: Text(
                          'Your Trip History',
                          style: TextStyle(
                            fontSize: 19,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      Text(
                        '${filteredTrips.length} trips',
                        style: TextStyle(
                          color: Colors.grey.shade600,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),

                  if (filteredTrips.isEmpty)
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
                            Icons.travel_explore,
                            size: 50,
                            color: primary,
                          ),
                          const SizedBox(height: 12),
                          const Text(
                            'No Trips Found',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 8),
                          const Text(
                            'Try changing your search or status filter.',
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    ),

                  ...filteredTrips.map((trip) => tripCard(trip)),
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
            icon: Icon(Icons.history),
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

  // Summary card
  Widget summaryCard(IconData icon, String value, String label) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.17),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: Colors.white, size: 24),
          const SizedBox(height: 10),
          Text(
            value,
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          Text(
            label,
            style: TextStyle(
              color: Colors.white.withOpacity(0.9),
              fontSize: 13,
            ),
          ),
        ],
      ),
    );
  }
}