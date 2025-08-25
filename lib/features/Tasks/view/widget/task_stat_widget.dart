import 'package:flutter/material.dart';

class TaskStatWidget extends StatelessWidget {
  const TaskStatWidget({super.key});

  Widget _buildStatCard(
    String title,
    String value,
    String subtitle,
    IconData icon, {
    Color? iconBackgroundColor,
    Color? cardBackgroundColor,
  }) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 30, vertical: 20),
      decoration: BoxDecoration(
        color: cardBackgroundColor,
        border: Border.all(color: Color.fromARGB(255, 79, 216, 236)),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            // mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Text(title, style: TextStyle(color: Colors.white)),
              Spacer(),
              Container(
                padding: EdgeInsets.symmetric(vertical: 10, horizontal: 5),
                decoration: BoxDecoration(
                  color: iconBackgroundColor,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(icon, color: Colors.white, size: 16),
              ),
            ],
          ),
          const SizedBox(height: 15),
          Text(
            value,
            style: TextStyle(
              color: Colors.white,
              fontSize: 25,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(subtitle, style: TextStyle(color: Colors.white, fontSize: 14)),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: MediaQuery.sizeOf(context).width,
      child: Column(
        children: [
          _buildStatCard(
            "DAILY MPXR",
            "12,500",
            "Earned Today",
            Icons.signal_cellular_alt_outlined,
            iconBackgroundColor: Colors.green,
            cardBackgroundColor: Color.fromARGB(255, 28, 52, 56),
          ),
          const SizedBox(height: 15),

          _buildStatCard(
            "TOTAL MPXR",
            "87,300",
            "All time",
            Icons.signal_cellular_alt_outlined,
            iconBackgroundColor: Colors.blue,
            cardBackgroundColor: Color.fromARGB(
              255,
              28,
              52,
              56,
            ).withValues(alpha: 0.5),
          ),
          const SizedBox(height: 15),
          _buildStatCard(
            "STREAK",
            "7 days",
            "Keep it up",
            Icons.signal_cellular_alt_outlined,
            iconBackgroundColor: Colors.red,
            cardBackgroundColor: Color.fromARGB(255, 28, 52, 56),
          ),
          const SizedBox(height: 15),
          _buildStatCard(
            "LEVEL",
            "Expert",
            "User tier",
            Icons.signal_cellular_alt_outlined,
            iconBackgroundColor: Colors.purple,
            cardBackgroundColor: Color.fromARGB(
              255,
              28,
              52,
              56,
            ).withValues(alpha: 0.5),
          ),
        ],
      ),
    );
  }
}
