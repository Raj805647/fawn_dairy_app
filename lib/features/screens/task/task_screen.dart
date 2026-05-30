import 'package:fawn_dairy_app/features/screens/task/task_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/utils.dart';
import '../../../widget/custom_button.dart';
import '../../../widget/help_widget.dart';

class TaskScreen extends StatelessWidget {
  const TaskScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<TaskProvider>();

    return Scaffold(
      backgroundColor: const Color(0xff0A192F),

      floatingActionButton: Padding(
        padding: const EdgeInsets.only(bottom: 80),
        child: Container(
          width: 64,
          height: 64,

          decoration: const BoxDecoration(
            shape: BoxShape.circle,

            gradient: LinearGradient(
              colors: [Color(0xff64FFDA), Color(0xff9D4EDD)],
            ),
          ),

          child: const Icon(
            Icons.add_rounded,
            color: Color(0xff0A192F),
            size: 32,
          ),
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.only(bottom: 120),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            /// HEADER
            Container(
              padding: const EdgeInsets.all(20),

              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,

                  end: Alignment.bottomRight,

                  colors: [Color(0xff0A192F), Color(0xff1E2A47)],
                ),
              ),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [
                  Row(
                    children: [
                      const Expanded(
                        child: Text(
                          "My Tasks",

                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),

                      _topButton(Icons.calendar_month_rounded),

                      spaceWidth(12),

                      _topButton(Icons.filter_alt_rounded),
                    ],
                  ),

                  spaceHeight(18),

                  Row(
                    children: const [
                      Icon(
                        Icons.calendar_today_rounded,

                        size: 16,

                        color: Color(0xff94A3B8),
                      ),

                      SizedBox(width: 8),

                      Text(
                        "Today, 15 Jan 2025",

                        style: TextStyle(
                          color: Color(0xff94A3B8),
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            /// TABS
            SizedBox(
              height: 60,

              child: ListView.builder(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 12,
                ),

                scrollDirection: Axis.horizontal,

                itemCount: taskTabs.length,

                itemBuilder: (context, index) {
                  final isSelected = provider.selectedTab == index;

                  return GestureDetector(
                    onTap: () {
                      provider.changeTab(index);
                    },

                    child: Container(
                      margin: const EdgeInsets.only(right: 10),

                      padding: const EdgeInsets.symmetric(
                        horizontal: 18,
                        vertical: 10,
                      ),

                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(30),

                        gradient: isSelected
                            ? const LinearGradient(
                                colors: [Color(0xff64FFDA), Color(0xff9D4EDD)],
                              )
                            : null,

                        color: isSelected
                            ? null
                            : Colors.white.withOpacity(0.05),

                        border: Border.all(
                          color: isSelected
                              ? Colors.transparent
                              : const Color(0xff334155),
                        ),
                      ),

                      child: Text(
                        taskTabs[index],

                        style: TextStyle(
                          color: isSelected
                              ? const Color(0xff0A192F)
                              : const Color(0xff94A3B8),

                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(20),

              child: Column(
                children: [
                  /// HIGH PRIORITY
                  _sectionTitle("High Priority", "(2)", true),

                  spaceHeight(14),

                  ListView.separated(
                    itemCount: highPriorityTasks.length,

                    shrinkWrap: true,

                    physics: const NeverScrollableScrollPhysics(),

                    separatorBuilder: (_, __) => spaceHeight(14),

                    itemBuilder: (context, index) {
                      final task = highPriorityTasks[index];

                      return Container(
                        padding: const EdgeInsets.all(18),

                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.05),

                          borderRadius: BorderRadius.circular(24),

                          border: Border(
                            left: BorderSide(
                              color: const Color(0xffEF4444),
                              width: 4,
                            ),
                          ),
                        ),

                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,

                          children: [
                            const Padding(
                              padding: EdgeInsets.only(top: 2),

                              child: Icon(
                                Icons.radio_button_unchecked_rounded,

                                color: Color(0xffEF4444),
                              ),
                            ),

                            spaceWidth(14),

                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,

                                children: [
                                  Text(
                                    task["title"],

                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 16,
                                    ),
                                  ),

                                  spaceHeight(10),

                                  Row(
                                    children: [
                                      const Icon(
                                        Icons.schedule_rounded,

                                        size: 14,

                                        color: Color(0xffEF4444),
                                      ),

                                      spaceWidth(6),

                                      Text(
                                        task["dueTime"],

                                        style: const TextStyle(
                                          color: Color(0xffEF4444),
                                          fontSize: 12,
                                        ),
                                      ),
                                    ],
                                  ),

                                  spaceHeight(12),

                                  Wrap(
                                    spacing: 8,

                                    runSpacing: 8,

                                    children: [
                                      _tag(
                                        task["status"],
                                        const Color(0xffF97316),
                                      ),

                                      _tag(
                                        task["priority"],
                                        const Color(0xffEF4444),
                                      ),
                                    ],
                                  ),

                                  if (task["attachment"] != null)
                                    Padding(
                                      padding: const EdgeInsets.only(top: 12),

                                      child: Text(
                                        "📎 ${task["attachment"]}",

                                        style: const TextStyle(
                                          color: Color(0xff64FFDA),
                                          fontSize: 12,
                                        ),
                                      ),
                                    ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),

                  spaceHeight(30),

                  /// FOLLOW UPS
                  _sectionTitle("Pending Follow-ups", "(2)", false),

                  spaceHeight(14),

                  ListView.separated(
                    itemCount: followUpTasks.length,

                    shrinkWrap: true,

                    physics: const NeverScrollableScrollPhysics(),

                    separatorBuilder: (_, __) => spaceHeight(14),

                    itemBuilder: (context, index) {
                      final task = followUpTasks[index];

                      return Container(
                        padding: const EdgeInsets.all(18),

                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.05),

                          borderRadius: BorderRadius.circular(24),
                        ),

                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,

                          children: [
                            const Padding(
                              padding: EdgeInsets.only(top: 2),

                              child: Icon(
                                Icons.radio_button_unchecked_rounded,

                                color: Color(0xff64FFDA),
                              ),
                            ),

                            spaceWidth(14),

                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,

                                children: [
                                  Text(
                                    task["title"],

                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 15,
                                    ),
                                  ),

                                  spaceHeight(8),

                                  Text(
                                    task["lastContact"],

                                    style: const TextStyle(
                                      color: Color(0xff94A3B8),
                                      fontSize: 12,
                                    ),
                                  ),

                                  spaceHeight(14),

                                  Row(
                                    children: [
                                      Expanded(
                                        child: _actionButton(
                                          "Call Now",
                                          const Color(0xff64FFDA),
                                        ),
                                      ),

                                      spaceWidth(10),

                                      Expanded(
                                        child: _actionButton(
                                          "Reschedule",
                                          const Color(0xff9D4EDD),
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),

                  spaceHeight(30),

                  /// MEETINGS
                  _sectionTitle("Meetings Today", "(1)", false),

                  spaceHeight(14),

                  ListView.separated(
                    itemCount: meetingTasks.length,

                    shrinkWrap: true,

                    physics: const NeverScrollableScrollPhysics(),

                    separatorBuilder: (_, __) => spaceHeight(14),

                    itemBuilder: (context, index) {
                      final task = meetingTasks[index];

                      return Container(
                        padding: const EdgeInsets.all(18),

                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.05),

                          borderRadius: BorderRadius.circular(24),

                          border: Border(
                            left: BorderSide(
                              color: const Color(0xff4FACFE),
                              width: 4,
                            ),
                          ),
                        ),

                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,

                          children: [
                            Text(
                              task["title"],

                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),

                            spaceHeight(10),

                            Row(
                              children: [
                                const Icon(
                                  Icons.schedule_rounded,

                                  size: 16,

                                  color: Color(0xff94A3B8),
                                ),

                                spaceWidth(8),

                                Text(
                                  task["time"],

                                  style: const TextStyle(
                                    color: Color(0xff94A3B8),
                                  ),
                                ),
                              ],
                            ),

                            spaceHeight(10),

                            Text(
                              "👥 Attendees: ${task["attendees"]}",

                              style: const TextStyle(
                                color: Color(0xff94A3B8),
                                fontSize: 12,
                              ),
                            ),

                            spaceHeight(16),

                            Row(
                              children: [
                                Expanded(
                                  child: customGradientButton(
                                    text: "Join",

                                    onTap: () {},
                                  ),
                                ),

                                spaceWidth(12),

                                Expanded(
                                  child: Container(
                                    height: 56,

                                    alignment: Alignment.center,

                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(18),

                                      border: Border.all(
                                        color: const Color(0xff334155),
                                      ),
                                    ),

                                    child: const Text(
                                      "Reschedule",

                                      style: TextStyle(
                                        color: Color(0xff94A3B8),
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      );
                    },
                  ),

                  spaceHeight(30),

                  Row(
                    children: const [
                      Text(
                        "Completed",

                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      SizedBox(width: 8),

                      Text("(12)", style: TextStyle(color: Color(0xff94A3B8))),

                      SizedBox(width: 6),

                      Icon(
                        Icons.keyboard_arrow_down_rounded,

                        color: Color(0xff94A3B8),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _topButton(IconData icon) {
    return Container(
      width: 46,
      height: 46,

      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.05),

        borderRadius: BorderRadius.circular(16),

        border: Border.all(color: const Color(0xff334155)),
      ),

      child: Icon(icon, color: const Color(0xff64FFDA)),
    );
  }

  Widget _sectionTitle(String title, String count, bool pulse) {
    return Row(
      children: [
        Text(
          title,

          style: const TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),

        if (pulse)
          Container(
            margin: const EdgeInsets.only(left: 8),

            width: 8,
            height: 8,

            decoration: const BoxDecoration(
              color: Color(0xffEF4444),
              shape: BoxShape.circle,
            ),
          ),

        spaceWidth(8),

        Text(count, style: const TextStyle(color: Color(0xff94A3B8))),
      ],
    );
  }

  Widget _tag(String text, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),

      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(30),

        color: color.withOpacity(0.14),
      ),

      child: Text(
        text,

        style: TextStyle(
          color: color,
          fontSize: 11,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  Widget _actionButton(String text, Color color) {
    return Container(
      height: 42,

      alignment: Alignment.center,

      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),

        color: color.withOpacity(0.1),

        border: Border.all(color: color.withOpacity(0.3)),
      ),

      child: Text(
        text,

        style: TextStyle(
          color: color,
          fontWeight: FontWeight.w600,
          fontSize: 12,
        ),
      ),
    );
  }
}
