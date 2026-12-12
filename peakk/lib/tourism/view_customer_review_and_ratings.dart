

import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';

class CustomerReviewsScreen extends StatefulWidget {
  const CustomerReviewsScreen({super.key});

  @override
  State<CustomerReviewsScreen> createState() =>
      _CustomerReviewsScreenState();
}

class _CustomerReviewsScreenState
    extends State<CustomerReviewsScreen> {

  String selectedFilter = "All";

  final List<Map<String, dynamic>> reviews = [
    {
      "name": "Rahul Sharma",
      "place": "Munnar Trip",
      "date": "12 Dec 2026",
      "rating": 5,
      "review":
          "Amazing experience! The destination was beautiful and the hotel arrangements were excellent.",
      "image": "https://i.pravatar.cc/150?img=12"
    },
    {
      "name": "Ananya Menon",
      "place": "Wayanad Tour",
      "date": "10 Dec 2026",
      "rating": 4,
      "review":
          "Very nice trip and good service. The guide was friendly and helpful.",
      "image": "https://i.pravatar.cc/150?img=47"
    },
    {
      "name": "Arjun Kumar",
      "place": "Goa Holiday",
      "date": "08 Dec 2026",
      "rating": 5,
      "review":
          "Wonderful holiday package. Everything was well organized.",
      "image": "https://i.pravatar.cc/150?img=11"
    },
    {
      "name": "Sneha Nair",
      "place": "Ooty Trip",
      "date": "05 Dec 2026",
      "rating": 3,
      "review":
          "Good experience overall. Hotel facilities could be improved.",
      "image": "https://i.pravatar.cc/150?img=44"
    }
  ];

  @override
  Widget build(BuildContext context) {

    final filteredReviews = selectedFilter == "All"
        ? reviews
        : reviews.where((r) =>
            r["rating"] == int.parse(selectedFilter)).toList();

    return Scaffold(
      backgroundColor: const Color(0xffF5F7FB),

      appBar: AppBar(
        title: const Text(
          "Customer Reviews",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(18),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // Overall Rating

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [
                    Color(0xff167D72),
                    Color(0xff36B6A0),
                  ],
                ),
                borderRadius: BorderRadius.circular(24),
              ),

              child: Column(
                children: [

                  const Text(
                    "Excellent Experience",
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 15,
                    ),
                  ),

                  const SizedBox(height: 10),

                  const Text(
                    "4.8",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 48,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(
                      5,
                      (index) => const Icon(
                        Icons.star,
                        color: Colors.amber,
                        size: 25,
                      ),
                    ),
                  ),

                  const SizedBox(height: 10),

                  const Text(
                    "Based on 248 customer reviews",
                    style: TextStyle(color: Colors.white),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),

            const Text(
              "Rating Breakdown",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 15),

            ratingBar(5, 0.75),
            ratingBar(4, 0.15),
            ratingBar(3, 0.06),
            ratingBar(2, 0.03),
            ratingBar(1, 0.01),

            const SizedBox(height: 25),

            const Text(
              "Traveler Reviews",
              style: TextStyle(
                fontSize: 21,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 15),

            // Filters

            Wrap(
              spacing: 10,
              children: ["All", "5", "4", "3", "2", "1"]
                  .map((filter) {
                return ChoiceChip(
                  label: Text(
                    filter == "All" ? "All Reviews" : "$filter ★",
                  ),
                  selected: selectedFilter == filter,
                  selectedColor: const Color(0xff167D72),
                  labelStyle: TextStyle(
                    color: selectedFilter == filter
                        ? Colors.white
                        : Colors.black,
                  ),
                  onSelected: (_) {
                    setState(() {
                      selectedFilter = filter;
                    });
                  },
                );
              }).toList(),
            ),

            const SizedBox(height: 15),

            // Review Cards

            ...filteredReviews.map((review) {
              return reviewCard(review);
            }),

          ],
        ),
      ),
    );
  }

  Widget ratingBar(int star, double percent) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        children: [
          Text("$star ★"),

          const SizedBox(width: 12),

          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: LinearProgressIndicator(
                value: percent,
                minHeight: 8,
                backgroundColor: Colors.grey.shade300,
                color: Colors.amber,
              ),
            ),
          ),

          const SizedBox(width: 10),

          Text("${(percent * 100).toInt()}%"),
        ],
      ),
    );
  }

  Widget reviewCard(Map<String, dynamic> review) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(18),

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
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

          Row(
            children: [

              CircleAvatar(
                radius: 25,
                backgroundImage: NetworkImage(review["image"]),
              ),

              const SizedBox(width: 12),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    Text(
                      review["name"],
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),

                    Text(
                      review["place"],
                      style: TextStyle(
                        color: Colors.grey.shade600,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ),

              const Icon(
                Icons.verified,
                color: Colors.teal,
                size: 20,
              ),
            ],
          ),

          const SizedBox(height: 12),

          Row(
            children: [

              ...List.generate(
                5,
                (index) => Icon(
                  index < review["rating"]
                      ? Icons.star
                      : Icons.star_border,
                  color: Colors.amber,
                  size: 19,
                ),
              ),

              const Spacer(),

              Text(
                review["date"],
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey.shade600,
                ),
              ),
            ],
          ),

          const SizedBox(height: 12),

          Text(
            review["review"],
            style: const TextStyle(
              fontSize: 14,
              height: 1.5,
            ),
          ),

          const SizedBox(height: 15),

          Row(
            children: [

              Icon(
                Icons.thumb_up_alt_outlined,
                size: 18,
                color: Colors.grey.shade600,
              ),

              const SizedBox(width: 6),

              Text(
                "Helpful",
                style: TextStyle(
                  color: Colors.grey.shade700,
                ),
              ),

              const Spacer(),

              Text(
                "Report",
                style: TextStyle(
                  color: Colors.grey.shade500,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
