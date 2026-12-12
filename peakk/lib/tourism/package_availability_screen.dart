

import 'package:material_ui/material_ui.dart';

class PackageAvailabilityScreen extends StatefulWidget {
  const PackageAvailabilityScreen({super.key});

  @override
  State<PackageAvailabilityScreen> createState() =>
      _PackageAvailabilityScreenState();
}

class _PackageAvailabilityScreenState
    extends State<PackageAvailabilityScreen> {
  final Color blue = const Color(0xFF0866F5);

  final searchController = TextEditingController();

  String filter = 'All';

  final List<Map<String, dynamic>> packages = [
    {
      'name': 'Wayanad Adventure',
      'location': 'Wayanad, Kerala',
      'duration': '3 Days / 2 Nights',
      'price': '5999',
      'available': true,
      'image':
          'https://images.unsplash.com/photo-1472396961693-142e6e269027',
      'capacity': 20,
    },
    {
      'name': 'Goa Beach Holiday',
      'location': 'Goa, India',
      'duration': '4 Days / 3 Nights',
      'price': '8999',
      'available': false,
      'image':
          'https://images.unsplash.com/photo-1512343879784-a960bf40e7f2',
      'capacity': 15,
    },
    {
      'name': 'Kerala Backwaters',
      'location': 'Alappuzha, Kerala',
      'duration': '2 Days / 1 Night',
      'price': '4999',
      'available': true,
      'image':
          'https://images.unsplash.com/photo-1602216056096-3b40cc0c9944',
      'capacity': 12,
    },
    {
      'name': 'Munnar Getaway',
      'location': 'Munnar, Kerala',
      'duration': '3 Days / 2 Nights',
      'price': '5499',
      'available': false,
      'image':
          'https://images.unsplash.com/photo-1464822759023-fed622ff2c3b',
      'capacity': 18,
    },
  ];

  int get availableCount =>
      packages.where((p) => p['available'] == true).length;

  int get unavailableCount =>
      packages.where((p) => p['available'] == false).length;

  List<Map<String, dynamic>> get filteredPackages {
    return packages.where((p) {
      final status = p['available'] == true
          ? 'Available'
          : 'Unavailable';

      final matchesFilter =
          filter == 'All' || status == filter;

      final query = searchController.text.toLowerCase();

      final matchesSearch =
          p['name'].toString().toLowerCase().contains(query) ||
          p['location'].toString().toLowerCase().contains(query);

      return matchesFilter && matchesSearch;
    }).toList();
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  Widget summaryCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF0866F5), Color(0xFF54B6FF)],
        ),
        borderRadius: BorderRadius.circular(25),
      ),
      child: Row(
        children: [
          const Icon(Icons.luggage,
              color: Colors.white, size: 48),
          const SizedBox(width: 20),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Package Availability',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 21,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 15),
                Text(
                  'Total: ${packages.length} Packages',
                  style: const TextStyle(color: Colors.white),
                ),
                Text(
                  'Available: $availableCount',
                  style: const TextStyle(color: Colors.white),
                ),
                Text(
                  'Unavailable: $unavailableCount',
                  style: const TextStyle(color: Colors.white),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget searchBar() {
    return TextField(
      controller: searchController,
      onChanged: (_) => setState(() {}),
      decoration: InputDecoration(
        hintText: 'Search tour packages...',
        prefixIcon: const Icon(Icons.search),
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }

  Widget filters() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: ['All', 'Available', 'Unavailable'].map((f) {
          final selected = filter == f;

          return Padding(
            padding: const EdgeInsets.only(right: 10),
            child: ChoiceChip(
              label: Text(f),
              selected: selected,
              selectedColor: blue,
              backgroundColor: Colors.white,
              labelStyle: TextStyle(
                color: selected ? Colors.white : Colors.black,
              ),
              onSelected: (_) => setState(() => filter = f),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget packageCard(Map<String, dynamic> p) {
    final index = packages.indexOf(p);
    final available = p['available'] as bool;

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(23),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(.05),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(17),
                child: Image.network(
                  p['image'],
                  width: 125,
                  height: 145,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => Container(
                    width: 125,
                    height: 145,
                    color: Colors.blue.shade100,
                    child: const Icon(Icons.landscape, size: 45),
                  ),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      p['name'],
                      style: const TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text('📍 ${p['location']}'),
                    const SizedBox(height: 7),
                    Text('🗓 ${p['duration']}'),
                    const SizedBox(height: 10),
                    Text(
                      '₹${p['price']}',
                      style: TextStyle(
                        fontSize: 21,
                        color: blue,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          const Divider(height: 25),

          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                    horizontal: 12, vertical: 8),
                decoration: BoxDecoration(
                  color: available
                      ? Colors.green.shade50
                      : Colors.red.shade50,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  available ? '● Available' : '● Unavailable',
                  style: TextStyle(
                    color: available ? Colors.green : Colors.red,
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                  ),
                ),
              ),

              const Spacer(),

              Text('Capacity: ${p['capacity']}'),

              const SizedBox(width: 8),

              Switch(
                value: available,
                activeColor: blue,
                onChanged: (value) {
                  setState(() {
                    packages[index]['available'] = value;
                  });
                },
              ),
            ],
          ),

          Row(
            children: [
              const Icon(Icons.info_outline,
                  color: Colors.grey, size: 17),
              const SizedBox(width: 6),
              const Expanded(
                child: Text(
                  'Toggle to change package availability',
                  style: TextStyle(
                    color: Colors.grey,
                    fontSize: 11,
                  ),
                ),
              ),
              IconButton(
                onPressed: () => editCapacity(index),
                icon: const Icon(Icons.edit, color: Colors.orange),
              ),
              IconButton(
                onPressed: () => deletePackage(index),
                icon: const Icon(Icons.delete, color: Colors.red),
              ),
            ],
          ),
        ],
      ),
    );
  }

  void editCapacity(int index) {
    final controller = TextEditingController(
      text: packages[index]['capacity'].toString(),
    );

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Manage Booking Capacity'),
        content: TextField(
          controller: controller,
          keyboardType: TextInputType.number,
          decoration: const InputDecoration(
            labelText: 'Maximum travelers',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              final value = int.tryParse(controller.text);

              if (value != null && value >= 0) {
                setState(() {
                  packages[index]['capacity'] = value;
                });
                Navigator.pop(context);
              }
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }

  void deletePackage(int index) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Remove Package'),
        content: const Text('Delete this package from availability?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              setState(() => packages.removeAt(index));
              Navigator.pop(context);
            },
            child: const Text('Delete',
                style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF2F6FC),

      appBar: AppBar(
        title: const Text('Manage Availability'),
        backgroundColor: blue,
        foregroundColor: Colors.white,
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            summaryCard(),
            const SizedBox(height: 18),
            searchBar(),
            const SizedBox(height: 15),
            filters(),
            const SizedBox(height: 15),

            Expanded(
              child: filteredPackages.isEmpty
                  ? const Center(child: Text('No packages found'))
                  : ListView.builder(
                      itemCount: filteredPackages.length,
                      itemBuilder: (_, i) =>
                          packageCard(filteredPackages[i]),
                    ),
            ),
          ],
        ),
      ),

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 2,
        selectedItemColor: blue,
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(
              icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(
              icon: Icon(Icons.search), label: 'Search'),
          BottomNavigationBarItem(
              icon: Icon(Icons.flight), label: 'Explore'),
          BottomNavigationBarItem(
              icon: Icon(Icons.favorite), label: 'Saved'),
          BottomNavigationBarItem(
              icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}
