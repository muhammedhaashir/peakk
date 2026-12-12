

import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';

class ViewBookingScreen extends StatelessWidget {
  const ViewBookingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF4F7FB),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          "My Bookings",
          style: TextStyle(
            color: Color(0xff172B4D),
            fontWeight: FontWeight.bold,
          ),
        ),
        leading: const Icon(Icons.arrow_back,
            color: Color(0xff172B4D)),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Your Travel Journey",
              style: TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.bold,
                color: Color(0xff172B4D),
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              "Manage your trips and reservations",
              style: TextStyle(color: Colors.grey),
            ),
            const SizedBox(height: 24),

            // Booking summary
            Row(
              children: [
                summaryCard("Total", "04",
                    Colors.blue, Icons.luggage),
                const SizedBox(width: 12),
                summaryCard("Confirmed", "02",
                    Colors.green, Icons.check_circle),
                const SizedBox(width: 12),
                summaryCard("Pending", "01",
                    Colors.orange, Icons.schedule),
              ],
            ),

            const SizedBox(height: 25),

            // Search booking
            TextField(
              decoration: InputDecoration(
                hintText: "Search booking ID or destination",
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                  borderSide: BorderSide.none,
                ),
              ),
            ),

            const SizedBox(height: 25),

            const Text(
              "Upcoming Trips",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 15),

            bookingCard(
              context,
              "Wayanad Adventure",
              "Wayanad, Kerala",
              "12 Jan 2027",
              "BK10245",
              "₹5,999",
              "Confirmed",
              "https://images.unsplash.com/photo-1511497584788-876760111969",
            ),

            bookingCard(
              context,
              "Luxury Hotel Stay",
              "Munnar, Kerala",
              "20 Jan 2027",
              "BK10246",
              "₹8,500",
              "Pending",
              "https://images.unsplash.com/photo-1566073771259-6a8506099945",
            ),

            bookingCard(
              context,
              "Beach Holiday",
              "Goa, India",
              "05 Feb 2027",
              "BK10247",
              "₹12,000",
              "Confirmed",
              "https://images.unsplash.com/photo-1512343879784-a960bf40e7f2",
            ),
          ],
        ),
      ),
    );
  }

  Widget summaryCard(
      String title, String value, Color color, IconData icon) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(
            vertical: 18, horizontal: 8),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
        ),
        child: Column(
          children: [
            Icon(icon, color: color, size: 25),
            const SizedBox(height: 10),
            Text(value,
                style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold)),
            Text(title,
                style: const TextStyle(
                    fontSize: 11, color: Colors.grey)),
          ],
        ),
      ),
    );
  }

  Widget bookingCard(
    BuildContext context,
    String title,
    String location,
    String date,
    String bookingId,
    String price,
    String status,
    String image,
  ) {
    Color statusColor =
        status == "Confirmed" ? Colors.green : Colors.orange;

    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 12,
            offset: const Offset(0, 5),
          )
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.vertical(
                top: Radius.circular(22)),
            child: Image.network(
              image,
              height: 170,
              width: double.infinity,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => Container(
                height: 170,
                color: Colors.blueGrey.shade100,
                child: const Icon(Icons.image, size: 50),
              ),
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(title,
                          style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold)),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: statusColor.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        status,
                        style: TextStyle(
                          color: statusColor,
                          fontWeight: FontWeight.bold,
                          fontSize: 12,
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 12),

                infoRow(Icons.location_on, location),
                infoRow(Icons.calendar_month, date),
                infoRow(Icons.confirmation_number, bookingId),

                const Divider(height: 28),

                Row(
                  children: [
                    const Text("Total Amount",
                        style: TextStyle(color: Colors.grey)),
                    const Spacer(),
                    Text(price,
                        style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Color(0xff1769FF))),
                  ],
                ),

                const SizedBox(height: 18),

                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () {
                          showDialog(
                            context: context,
                            builder: (_) => AlertDialog(
                              title: const Text("Booking Details"),
                              content: Text(
                                "$title\n$location\n$date\n"
                                "Booking ID: $bookingId\n"
                                "Amount: $price\nStatus: $status",
                              ),
                              actions: [
                                TextButton(
                                  onPressed: () =>
                                      Navigator.pop(context),
                                  child: const Text("Close"),
                                ),
                              ],
                            ),
                          );
                        },
                        child: const Text("View Details"),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor:
                              const Color(0xff1769FF),
                          foregroundColor: Colors.white,
                        ),
                        onPressed: () {
                          showDialog(
                            context: context,
                            builder: (_) => AlertDialog(
                              title: const Text("Cancel Booking"),
                              content: const Text(
                                "Do you want to cancel this booking?",
                              ),
                              actions: [
                                TextButton(
                                  onPressed: () =>
                                      Navigator.pop(context),
                                  child: const Text("No"),
                                ),
                                TextButton(
                                  onPressed: () {
                                    Navigator.pop(context);
                                    ScaffoldMessenger.of(context)
                                        .showSnackBar(
                                      const SnackBar(
                                        content: Text(
                                          "Connect cancellation to your backend.",
                                        ),
                                      ),
                                    );
                                  },
                                  child: const Text("Yes"),
                                ),
                              ],
                            ),
                          );
                        },
                        child: const Text("Cancel Booking"),
                      ),
                    ),
                  ],
                )
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget infoRow(IconData icon, String text) {
    return Padding(
      padding: const EdgeInsets.only(top: 10),
      child: Row(
        children: [
          Icon(icon, size: 18, color: Colors.blueGrey),
          const SizedBox(width: 10),
          Text(text, style: const TextStyle(color: Colors.grey)),
        ],
      ),
    );
  }
}
