import 'package:flutter/material.dart';
import 'arithmetic_page.dart';
import 'area_of_circle_page.dart';
import 'simple_interest_page.dart';
import 'student_details_page.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  Widget buildCard(BuildContext context, String title, IconData icon, Color color, Widget page) {
    return Card(
      color: color,
      child: InkWell(
        onTap: () {
          Navigator.push(context, MaterialPageRoute(builder: (context) => page));
        },
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 40, color: Colors.white),
            const SizedBox(height: 10),
            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Dashboard')),
      body: GridView.count(
        crossAxisCount: 2,
        padding: const EdgeInsets.all(16),
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
        children: [
          buildCard(context, 'Arithmetic', Icons.calculate, Colors.orange, const ArithmeticPage()),
          buildCard(context, 'Area of Circle', Icons.circle_outlined, Colors.green, const AreaOfCirclePage()),
          buildCard(context, 'Simple Interest', Icons.attach_money, Colors.blue, const SimpleInterestPage()),
          buildCard(context, 'Student Details', Icons.person, Colors.purple, const StudentDetailsPage()),
        ],
      ),
    );
  }
}
