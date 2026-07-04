import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class DriverHomeScreen extends StatefulWidget {
  const DriverHomeScreen({super.key});

  @override
  State<DriverHomeScreen> createState() => _DriverHomeScreenState();
}

class _DriverHomeScreenState extends State<DriverHomeScreen> {

  bool isAvailable = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,

      appBar: AppBar(
        title: const Text("Truck Owner Dashboard"),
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
              "Welcome Driver",
              style: TextStyle(
                color: AppColors.white,
                fontSize: 30,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            const Text(
              "Manage your truck and bookings",
              style: TextStyle(
                color: Colors.white70,
                fontSize: 18,
              ),
            ),

            const SizedBox(height: 30),

            Card(
              color: Colors.grey.shade900,
              child: SwitchListTile(
                activeColor: AppColors.primary,
                value: isAvailable,
                onChanged: (value) {
                  setState(() {
                    isAvailable = value;
                  });
                },
                title: const Text(
                  "Available for Hire",
                  style: TextStyle(color: Colors.white),
                ),
                subtitle: Text(
                  isAvailable ? "Online" : "Offline",
                  style: const TextStyle(color: Colors.white70),
                ),
              ),
            ),

            const SizedBox(height: 20),

            Card(
              color: Colors.grey.shade900,
              child: const ListTile(
                leading: Icon(
                  Icons.attach_money,
                  color: Colors.green,
                ),
                title: Text(
                  "Today's Earnings",
                  style: TextStyle(color: Colors.white),
                ),
                subtitle: Text(
                  "\$0.00",
                  style: TextStyle(color: Colors.white70),
                ),
              ),
            ),

            const SizedBox(height: 20),

            Card(
              color: Colors.grey.shade900,
              child: const ListTile(
                leading: Icon(
                  Icons.local_shipping,
                  color: AppColors.secondary,
                ),
                title: Text(
                  "Active Truck",
                  style: TextStyle(color: Colors.white),
                ),
                subtitle: Text(
                  "No truck added yet",
                  style: TextStyle(color: Colors.white70),
                ),
              ),
            ),

            const SizedBox(height: 30),

            const Text(
              "Quick Actions",
              style: TextStyle(
                color: AppColors.white,
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.add),
                label: const Text(
                  "Add Truck",
                  style: TextStyle(fontSize: 18),
                ),
              ),
            ),

            const SizedBox(height: 15),

            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.history),
                label: const Text(
                  "Trip History",
                  style: TextStyle(fontSize: 18),
                ),
              ),
            ),

            const SizedBox(height: 15),

            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.account_circle),
                label: const Text(
                  "My Profile",
                  style: TextStyle(fontSize: 18),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}