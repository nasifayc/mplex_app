import 'package:flutter/material.dart';

class TaskCardWidget extends StatelessWidget {
  final String title;
  final String subtitle;
  final int mpxr;
  final int durationMinutes;
  final bool isInProgress;
  final bool isCompleted;
  final IconData icon;
  final Color? iconBackgroundColor;
  final String? hoursLeft;
  const TaskCardWidget({
    super.key,
    required this.title,
    required this.subtitle,
    required this.mpxr,
    required this.durationMinutes,
    required this.isInProgress,
    required this.isCompleted,
    required this.icon,
    this.iconBackgroundColor,
    this.hoursLeft,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 30, vertical: 20),
      decoration: BoxDecoration(
        color: Color.fromARGB(255, 28, 52, 56),
        border: Border.all(color: Color.fromARGB(255, 79, 216, 236)),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              SizedBox(
                width: MediaQuery.sizeOf(context).width * 0.6,
                child: Text(
                  title,
                  style: TextStyle(
                    color: isCompleted ? Colors.grey : Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    decoration: isCompleted ? TextDecoration.lineThrough : null,
                  ),
                  maxLines: 4,
                ),
              ),
              Spacer(),
              Container(
                padding: EdgeInsets.symmetric(vertical: 10, horizontal: 8),
                decoration: BoxDecoration(
                  color: iconBackgroundColor,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(icon, color: Colors.white, size: 16),
              ),
            ],
          ),
          const SizedBox(height: 3),
          Text(
            subtitle,
            style: TextStyle(
              color: const Color.fromARGB(255, 196, 196, 196),
              fontWeight: FontWeight.bold,
              fontSize: 13,
            ),
          ),
          const SizedBox(height: 5),
          isInProgress || isCompleted
              ? Padding(
                  padding: const EdgeInsets.only(bottom: 8.0),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Text(
                            "Progress",
                            style: TextStyle(color: Colors.white, fontSize: 13),
                          ),
                          Spacer(),
                          Text(
                            isInProgress ? "50%" : "100%",
                            style: TextStyle(color: Colors.white, fontSize: 13),
                          ),
                        ],
                      ),
                      const SizedBox(height: 5),
                      GradientProgressIndicator(
                        value: isInProgress ? 50 / 100 : 100 / 100,
                        minHeight: 7,
                        gradient: LinearGradient(
                          colors: [
                            Color.fromARGB(255, 79, 216, 236),
                            Color.fromARGB(255, 79, 216, 236),
                          ],
                        ),
                        // backgroundColor: Colors.grey.shade300,
                      ),
                    ],
                  ),
                )
              : const SizedBox.shrink(),

          Row(
            children: [
              Icon(
                Icons.timer,
                size: 12,
                color: Color.fromARGB(255, 79, 216, 236),
              ),
              const SizedBox(width: 4),
              Text(
                '$mpxr MPXR',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(width: 15),
              Icon(Icons.timelapse_outlined, size: 12, color: Colors.white),
              const SizedBox(width: 4),
              Text(
                '$durationMinutes min',
                style: TextStyle(color: Colors.white, fontSize: 14),
              ),
              hoursLeft != null
                  ? Row(
                      children: [
                        const SizedBox(width: 15),
                        Icon(Icons.calendar_month, size: 12, color: Colors.red),
                        const SizedBox(width: 4),
                        Text(
                          '$hoursLeft left',
                          style: TextStyle(
                            color: Colors.red,
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    )
                  : const SizedBox.shrink(),
            ],
          ),
          const SizedBox(height: 8),

          !isInProgress && !isCompleted
              ? Row(
                  children: [
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Row(
                        children: [
                          Icon(Icons.timelapse, size: 10),
                          const SizedBox(width: 5),
                          Text("Start Task", style: TextStyle(fontSize: 12)),
                        ],
                      ),
                    ),
                    const SizedBox(width: 25),
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: Color.fromARGB(255, 79, 216, 236),
                        borderRadius: BorderRadius.circular(5),
                      ),
                      child: Row(
                        children: [
                          Text(
                            "Start ",
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(width: 2),
                          Icon(
                            Icons.arrow_forward,
                            size: 10,
                            color: Colors.white,
                          ),
                        ],
                      ),
                    ),
                  ],
                )
              : isInProgress
              ? Row(
                  children: [
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Row(
                        children: [
                          Icon(Icons.timelapse, size: 10),
                          const SizedBox(width: 5),
                          Text("In Progress", style: TextStyle(fontSize: 12)),
                        ],
                      ),
                    ),
                    const SizedBox(width: 25),
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: Color.fromARGB(255, 79, 216, 236),
                        borderRadius: BorderRadius.circular(5),
                      ),
                      child: Row(
                        children: [
                          Text(
                            "Continue ",
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(width: 2),
                          Icon(
                            Icons.arrow_forward,
                            size: 10,
                            color: Colors.white,
                          ),
                        ],
                      ),
                    ),
                  ],
                )
              : Row(
                  children: [
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Row(
                        children: [
                          CircleAvatar(
                            radius: 5,
                            backgroundColor: Colors.green,
                            child: Icon(
                              Icons.check,
                              size: 8,
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(width: 5),
                          Text("Completed", style: TextStyle(fontSize: 12)),
                        ],
                      ),
                    ),
                    const SizedBox(width: 25),
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 5,
                      ),

                      child: Row(
                        children: [
                          CircleAvatar(
                            radius: 8,
                            backgroundColor: Colors.green,
                            child: Icon(
                              Icons.check,
                              size: 10,
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(width: 5),
                          Text(
                            "Completed ",
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.green,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
        ],
      ),
    );
  }
}

class GradientProgressIndicator extends StatelessWidget {
  const GradientProgressIndicator({
    super.key,
    required this.value,
    this.minHeight = 20,
    required this.gradient,
    this.backgroundColor,
    this.borderRadius = const BorderRadius.all(Radius.circular(12)),
  });

  final double value;
  final double minHeight;
  final LinearGradient gradient;
  final Color? backgroundColor;
  final BorderRadius borderRadius;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: borderRadius,
      child: Stack(
        children: [
          // Background color of the progress bar
          Container(
            height: minHeight,
            decoration: BoxDecoration(
              color:
                  backgroundColor ??
                  Color.fromARGB(255, 79, 216, 236).withValues(alpha: 0.2),
            ),
          ),
          // Gradient progress bar
          FractionallySizedBox(
            widthFactor: value,
            child: Container(
              height: minHeight,
              decoration: BoxDecoration(gradient: gradient),
            ),
          ),
        ],
      ),
    );
  }
}
