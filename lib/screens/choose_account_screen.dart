import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import 'customer_home_screen.dart';
import 'driver_home_screen.dart';

class ChooseAccountScreen extends StatelessWidget {
  const ChooseAccountScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,

      appBar: AppBar(
        title: const Text("Choose Account"),
      ),

      body: Padding(
        padding: const EdgeInsets.all(24),

        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,

          children: [

            const Icon(
              Icons.local_shipping,
              size: 100,
              color: AppColors.secondary,
            ),

            const SizedBox(height: 25),

            const Text(
              "How will you use DnT RoadFlex?",
              textAlign: TextAlign.center,
              style: TextStyle(
                color: AppColors.white,
                fontSize: 26,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 50),

            SizedBox(
              width: double.infinity,
              height: 70,

              child: ElevatedButton.icon(
                icon: const Icon(Icons.person),
                label: const Text(
                  "I'm a Customer",
                  style: TextStyle(fontSize: 18),
                ),

                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const CustomerHomeScreen(),
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 25),

            SizedBox(
              width: double.infinity,
              height: 70,

              child: ElevatedButton.icon(
                icon: const Icon(Icons.local_shipping),

                label: const Text(
                  "I'm a Truck Owner",
                  style: TextStyle(fontSize: 18),
                ),

                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const DriverHomeScreen(),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}