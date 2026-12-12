


import 'package:material_ui/material_ui.dart';

class TourPackageScreen extends StatefulWidget {
  const TourPackageScreen({super.key});

  @override
  State<TourPackageScreen> createState() =>
      _TourPackageScreenState();
}

class _TourPackageScreenState extends State<TourPackageScreen> {
  final Color primary = const Color(0xFF1769FF);

  final List<Map<String, dynamic>> packages = [
    {
      'name': 'Wayanad Adventure',
      'destination': 'Kerala, India',
      'price': '5999',
      'duration': '3 Days / 2 Nights',
      'description': 'Explore waterfalls, mountains and nature.',
      'image':
          'https://images.unsplash.com/photo-1472396961693-142e6e269027',
    },
    {
      'name': 'Manali Escape',
      'destination': 'Himachal Pradesh',
      'price': '12999',
      'duration': '5 Days / 4 Nights',
      'description': 'Enjoy snow mountains and beautiful valleys.',
      'image':
          'https://images.unsplash.com/photo-1464822759023-fed622ff2c3b',
    },
    {
      'name': 'Goa Beach Holiday',
      'destination': 'Goa, India',
      'price': '8999',
      'duration': '4 Days / 3 Nights',
      'description': 'Relax on beaches and enjoy coastal views.',
      'image':
          'https://images.unsplash.com/photo-1512343879784-a960bf40e7f2',
    },
  ];

  final nameController = TextEditingController();
  final destinationController = TextEditingController();
  final priceController = TextEditingController();
  final durationController = TextEditingController();
  final descriptionController = TextEditingController();
  final imageController = TextEditingController();

  @override
  void dispose() {
    nameController.dispose();
    destinationController.dispose();
    priceController.dispose();
    durationController.dispose();
    descriptionController.dispose();
    imageController.dispose();
    super.dispose();
  }

  Widget field(
      String label,
      TextEditingController controller,
      IconData icon,
      {int maxLines = 1,
      TextInputType keyboardType = TextInputType.text}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: TextFormField(
        controller: controller,
        maxLines: maxLines,
        keyboardType: keyboardType,
        validator: (value) =>
            value == null || value.trim().isEmpty
                ? 'Please enter $label'
                : null,
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: Icon(icon, color: primary),
          filled: true,
          fillColor: const Color(0xFFF4F7FC),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }

  void openPackageForm({int? index}) {
    final formKey = GlobalKey<FormState>();

    if (index != null) {
      final package = packages[index];
      nameController.text = package['name'];
      destinationController.text = package['destination'];
      priceController.text = package['price'];
      durationController.text = package['duration'];
      descriptionController.text = package['description'];
      imageController.text = package['image'];
    } else {
      nameController.clear();
      destinationController.clear();
      priceController.clear();
      durationController.clear();
      descriptionController.clear();
      imageController.clear();
    }

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(28),
        ),
      ),
      builder: (context) {
        return Padding(
          padding: EdgeInsets.only(
            left: 22,
            right: 22,
            top: 24,
            bottom: MediaQuery.of(context).viewInsets.bottom + 20,
          ),
          child: StatefulBuilder(
            builder: (context, setSheetState) {
              return SingleChildScrollView(
                child: Form(
                  key: formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        index == null
                            ? 'Add Tour Package'
                            : 'Edit Tour Package',
                        style: const TextStyle(
                          fontSize: 23,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 20),

                      field('Package Name', nameController,
                          Icons.card_travel),
                      field('Destination', destinationController,
                          Icons.location_on),
                      field('Price (INR)', priceController,
                          Icons.currency_rupee,
                          keyboardType: TextInputType.number),
                      field('Duration', durationController,
                          Icons.calendar_month),
                      field('Description', descriptionController,
                          Icons.description, maxLines: 3),
                      field('Image URL', imageController,
                          Icons.image),

                      if (imageController.text.startsWith('http'))
                        ClipRRect(
                          borderRadius: BorderRadius.circular(15),
                          child: Image.network(
                            imageController.text,
                            height: 150,
                            width: double.infinity,
                            fit: BoxFit.cover,
                            errorBuilder: (_, __, ___) =>
                                const Text('Image preview unavailable'),
                          ),
                        ),

                      const SizedBox(height: 15),

                      SizedBox(
                        width: double.infinity,
                        height: 54,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: primary,
                            foregroundColor: Colors.white,
                          ),
                          onPressed: () {
                            if (!formKey.currentState!.validate()) {
                              return;
                            }

                            final newPackage = {
                              'name': nameController.text,
                              'destination': destinationController.text,
                              'price': priceController.text,
                              'duration': durationController.text,
                              'description': descriptionController.text,
                              'image': imageController.text,
                            };

                            setState(() {
                              if (index == null) {
                                packages.add(newPackage);
                              } else {
                                packages[index] = newPackage;
                              }
                            });

                            Navigator.pop(context);
                          },
                          child: Text(
                            index == null
                                ? 'Add Package'
                                : 'Update Package',
                            style: const TextStyle(fontSize: 17),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  }

  void deletePackage(int index) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Package?'),
        content: const Text(
            'Are you sure you want to delete this tour package?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              setState(() {
                packages.removeAt(index);
              });
              Navigator.pop(context);
            },
            child: const Text(
              'Delete',
              style: TextStyle(color: Colors.red),
            ),
          ),
        ],
      ),
    );
  }

  Widget packageCard(int index) {
    final package = packages[index];

    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(.06),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.vertical(
              top: Radius.circular(22),
            ),
            child: Image.network(
              package['image'],
              height: 190,
              width: double.infinity,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) =>
                  Container(
                    height: 190,
                    color: Colors.blue.shade100,
                    child: const Icon(Icons.landscape, size: 70),
                  ),
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  package['name'],
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 8),

                Row(
                  children: [
                    Icon(Icons.location_on,
                        color: primary, size: 18),
                    const SizedBox(width: 5),
                    Expanded(child: Text(package['destination'])),
                  ],
                ),

                const SizedBox(height: 8),

                Row(
                  children: [
                    const Icon(Icons.calendar_month,
                        color: Colors.orange, size: 18),
                    const SizedBox(width: 5),
                    Text(package['duration']),
                  ],
                ),

                const SizedBox(height: 12),

                Text(
                  package['description'],
                  style: TextStyle(color: Colors.grey.shade700),
                ),

                const SizedBox(height: 15),

                Row(
                  children: [
                    Text(
                      '₹${package['price']}',
                      style: TextStyle(
                        fontSize: 23,
                        color: primary,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const Spacer(),

                    IconButton(
                      onPressed: () =>
                          openPackageForm(index: index),
                      icon: const Icon(Icons.edit,
                          color: Colors.orange),
                    ),

                    IconButton(
                      onPressed: () => deletePackage(index),
                      icon: const Icon(Icons.delete,
                          color: Colors.red),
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
    return Scaffold(
      backgroundColor: const Color(0xFFF3F6FC),

      appBar: AppBar(
        title: const Text(
          'Manage Tour Packages',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: primary,
        foregroundColor: Colors.white,
      ),

      body: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF1769FF), Color(0xFF55B6FF)],
                ),
                borderRadius: BorderRadius.circular(22),
              ),
              child: Row(
                children: [
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Your Tour Packages',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 8),
                        Text(
                          'Create and manage travel experiences',
                          style: TextStyle(color: Colors.white),
                        ),
                      ],
                    ),
                  ),
                  const Icon(Icons.travel_explore,
                      size: 48, color: Colors.white),
                ],
              ),
            ),

            const SizedBox(height: 20),

            Row(
              children: [
                const Expanded(
                  child: Text(
                    'Available Packages',
                    style: TextStyle(
                      fontSize: 21,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                Text('${packages.length} Packages'),
              ],
            ),

            const SizedBox(height: 15),

            Expanded(
              child: packages.isEmpty
                  ? const Center(
                      child: Text('No packages added yet'),
                    )
                  : ListView.builder(
                      itemCount: packages.length,
                      itemBuilder: (context, index) =>
                          packageCard(index),
                    ),
            ),
          ],
        ),
      ),

      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: primary,
        foregroundColor: Colors.white,
        onPressed: () => openPackageForm(),
        icon: const Icon(Icons.add),
        label: const Text('Add Package'),
      ),
    );
  }
}
