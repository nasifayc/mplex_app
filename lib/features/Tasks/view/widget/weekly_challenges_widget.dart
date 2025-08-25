import 'package:flutter/material.dart';
import 'package:mplex_app/features/Tasks/view/widget/task_card_widget.dart';

class WeeklyChallengesWidget extends StatelessWidget {
  const WeeklyChallengesWidget({super.key});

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
                  "Weekly Challenges",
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
                  "0/2 completed",
                  style: TextStyle(color: Colors.white, fontSize: 12),
                ),
              ),
            ],
          ),
          const SizedBox(height: 15),
          TaskCardWidget(
            title: "Publish New Content",
            subtitle: "Write and publish an original article",
            mpxr: 500,
            durationMinutes: 30,
            isInProgress: true,
            isCompleted: false,
            icon: Icons.notes_outlined,
            iconBackgroundColor: Colors.purple,
            hoursLeft: "4d 23h",
          ),
          const SizedBox(height: 15),
          TaskCardWidget(
            title: "Connect & Engage",
            subtitle: "Follow 3 new creators and enagage with their content",
            mpxr: 300,
            durationMinutes: 15,
            isInProgress: true,
            isCompleted: false,
            icon: Icons.people,
            iconBackgroundColor: Colors.red,
            hoursLeft: "2d 23h",
          ),
        ],
      ),
    );
  }
}
