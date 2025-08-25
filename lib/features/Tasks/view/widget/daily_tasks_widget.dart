import 'package:flutter/material.dart';
import 'package:mplex_app/features/Tasks/view/widget/task_card_widget.dart';

class DailyTasksWidget extends StatelessWidget {
  const DailyTasksWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: MediaQuery.sizeOf(context).width,
      child: Column(
        children: [
          Row(
            children: [
              CircleAvatar(
                backgroundColor: Color.fromARGB(
                  255,
                  28,
                  52,
                  56,
                ).withValues(alpha: 0.7),
                child: Icon(
                  Icons.calendar_month,
                  color: Color.fromARGB(255, 79, 216, 236),
                  size: 20,
                ),
              ),
              const SizedBox(width: 10),
              SizedBox(
                width: MediaQuery.sizeOf(context).width * 0.4,
                child: Text(
                  "Daily Tasks",
                  style: TextStyle(
                    fontSize: 25,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              // const SizedBox(width: 10),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: Color.fromARGB(255, 28, 52, 56).withValues(alpha: 0.7),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  "1/3 completed",
                  style: TextStyle(color: Colors.white, fontSize: 12),
                ),
              ),
            ],
          ),
          const SizedBox(height: 15),
          TaskCardWidget(
            title: "Read:Beyond the Brain Network",
            subtitle: "Read and enagage with this featured article",
            mpxr: 150,
            durationMinutes: 5,
            isInProgress: false,
            isCompleted: false,
            icon: Icons.book,
            iconBackgroundColor: Colors.green,
          ),
          const SizedBox(height: 15),
          TaskCardWidget(
            title: "Share Your Thoughts",
            subtitle: "Comment on 2 articles today",
            mpxr: 100,
            durationMinutes: 3,
            isInProgress: true,
            isCompleted: false,
            icon: Icons.messenger,
            iconBackgroundColor: Colors.orange,
          ),

          const SizedBox(height: 15),
          TaskCardWidget(
            title: "Daily Check In",
            subtitle: "You're here! Claim your daily bonus",
            mpxr: 50,
            durationMinutes: 1,
            isInProgress: false,
            isCompleted: true,
            icon: Icons.calendar_month,
            iconBackgroundColor: Colors.purple,
          ),
        ],
      ),
    );
  }
}
