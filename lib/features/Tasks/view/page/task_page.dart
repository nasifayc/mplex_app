import 'package:flutter/material.dart';
import 'package:mplex_app/features/Tasks/view/widget/daily_tasks_widget.dart';
import 'package:mplex_app/features/Tasks/view/widget/task_stat_widget.dart';
import 'package:mplex_app/features/Tasks/view/widget/tasks_headline_widget.dart';
import 'package:mplex_app/features/Tasks/view/widget/weekly_challenges_widget.dart';
import 'package:mplex_app/utils/custome_app_bar.dart';

// const mainBackgroundColor = Color.fromARGB(255, 25, 28, 29);
// const lighBackgroundColor = Color.fromARGB(255, 58, 58, 58);
// const primaryColor = Color.fromARGB(255, 28, 52, 56);
// const lightPrimaryColor = Color.fromARGB(255, 79, 216, 236);

class TaskPage extends StatelessWidget {
  const TaskPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromARGB(255, 25, 28, 29),
      appBar: CustomeAppBar(),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
          child: Column(
            children: [
              TasksHeadlineWidget(),
              const SizedBox(height: 20),
              TaskStatWidget(),
              const SizedBox(height: 20),
              DailyTasksWidget(),
              const SizedBox(height: 20),
              WeeklyChallengesWidget(),
            ],
          ),
        ),
      ),
    );
  }
}
