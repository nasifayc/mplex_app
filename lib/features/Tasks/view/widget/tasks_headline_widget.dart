import 'package:flutter/material.dart';

class TasksHeadlineWidget extends StatelessWidget {
  const TasksHeadlineWidget({super.key});

  @override
  Widget build(BuildContext context) {
    // Size size = MediaQuery.sizeOf(context);
    return SizedBox(
      // height: size.height * 0.1,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Your Tasks",
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Color(0xFF5BCBA6),
            ),
          ),
          const SizedBox(height: 5),
          Text(
            "Complete tasks to earn MPXR and climb the leaderboard",
            style: TextStyle(fontSize: 16, color: Colors.white),
          ),
        ],
      ),
    );
  }
}
