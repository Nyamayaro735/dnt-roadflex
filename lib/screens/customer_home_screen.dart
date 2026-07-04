import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class CustomerHomeScreen extends StatelessWidget {
  const CustomerHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,

      appBar: AppBar(
        title: const Text("DnT RoadFlex"),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 15),
            child: Icon(Icons.notifications),
          ),
        ],
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            const Text(
              "Welcome!",
              style: TextStyle(
                color: AppColors.white,
                fontSize: 30,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            const Text(
              "Find a truck near you",
              style: TextStyle(
                color: Colors.white70,
                fontSize: 18,
              ),
            ),

            const SizedBox(height: 30),

            Card(
              color: Colors.grey.shade900,
              child: ListTile(
                leading: const Icon(
                  Icons.location_on,
                  color: Colors.red,
                ),
                title: const Text(
                  "Pickup Location",
                  style: TextStyle(color: Colors.white),
                ),
                subtitle: const Text(
                  "Tap to choose",
                  style: TextStyle(color: Colors.white70),
                ),
                onTap: () {},
              ),
            ),

            const SizedBox(height: 15),

            Card(
              color: Colors.grey.shade900,
              child: ListTile(
                leading: const Icon(
                  Icons.flag,
                  color: Colors.green,
                ),
                title: const Text(
                  "Destination",
                  style: TextStyle(color: Colors.white),
                ),
                subtitle: const Text(
                  "Tap to choose",
                  style: TextStyle(color: Colors.white70),
                ),
                onTap: () {},
              ),
            ),

            const SizedBox(height: 30),

            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.search),
                label: const Text(
                  "Find Available Trucks",
                  style: TextStyle(fontSize: 18),
                ),
              ),
            ),

            const SizedBox(height: 40),

            const Text(
              "Recent Bookings",
              style: TextStyle(
                color: AppColors.white,
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 15),

            Card(
              color: Colors.grey.shade900,
              child: const ListTile(
                leading: Icon(
                  Icons.local_shipping,
                  color: AppColors.secondary,
                ),
                title: Text(
                  "No bookings yet",
                  style: TextStyle(color: Colors.white),
                ),
                subtitle: Text(
                  "Your completed trips will appear here.",
                  style: TextStyle(color: Colors.white70),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}