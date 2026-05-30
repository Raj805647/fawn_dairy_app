import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/utils.dart';
import 'notification_provider.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider =
    context.watch<NotificationProvider>();

    return Scaffold(
      backgroundColor: const Color(0xff0A192F),

      body: SafeArea(
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 20,
                vertical: 18,
              ),

              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    const Color(0xff0A192F),
                    const Color(0xff1E2A47).withOpacity(0.95),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),

              child: Row(
                children: [
                  GestureDetector(
                    onTap: () {
                      Navigator.pop(context);
                    },

                    child: Container(
                      width: 42,
                      height: 42,

                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.06),

                        borderRadius:
                        BorderRadius.circular(14),

                        border: Border.all(
                          color: const Color(
                            0xff334155,
                          ),
                        ),
                      ),

                      child: const Icon(
                        Icons.arrow_back_ios_new_rounded,
                        color: Colors.white,
                        size: 18,
                      ),
                    ),
                  ),

                  const SizedBox(width: 16),

                  const Expanded(
                    child: Column(
                      crossAxisAlignment:
                      CrossAxisAlignment.start,

                      children: [
                        Text(
                          "Notifications",

                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        SizedBox(height: 4),

                        Text(
                          "Stay updated with activities",

                          style: TextStyle(
                            color: Color(0xff94A3B8),
                            fontSize: 13,
                          ),
                        ),
                      ],
                    ),
                  ),

                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 8,
                    ),

                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [
                          Color(0xff64FFDA),
                          Color(0xff9D4EDD),
                        ],
                      ),

                      borderRadius:
                      BorderRadius.circular(14),
                    ),

                    child: const Text(
                      "12 New",

                      style: TextStyle(
                        color: Color(0xff0A192F),
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.all(20),

                itemCount: notificationsList.length,

                itemBuilder: (context, index) {
                  final item =
                  notificationsList[index];

                  return Container(
                    margin:
                    const EdgeInsets.only(
                      bottom: 16,
                    ),

                    padding:
                    const EdgeInsets.all(16),

                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(
                        0.05,
                      ),

                      borderRadius:
                      BorderRadius.circular(22),

                      border: Border.all(
                        color: item['isRead']
                            ? const Color(
                          0xff334155,
                        )
                            : const Color(
                          0xff64FFDA,
                        ).withOpacity(0.4),
                      ),

                      boxShadow: [
                        BoxShadow(
                          color: Colors.black
                              .withOpacity(0.15),

                          blurRadius: 16,
                          offset: const Offset(0, 8),
                        ),
                      ],
                    ),

                    child: Row(
                      crossAxisAlignment:
                      CrossAxisAlignment.start,

                      children: [
                        Container(
                          width: 52,
                          height: 52,

                          decoration: BoxDecoration(
                            shape: BoxShape.circle,

                            gradient: LinearGradient(
                              colors: item['gradient'],
                            ),
                          ),

                          child: Icon(
                            item['icon'],
                            color: Colors.white,
                            size: 24,
                          ),
                        ),

                        const SizedBox(width: 14),

                        Expanded(
                          child: Column(
                            crossAxisAlignment:
                            CrossAxisAlignment
                                .start,

                            children: [
                              Row(
                                children: [
                                  Expanded(
                                    child: Text(
                                      item['title'],

                                      style:
                                      const TextStyle(
                                        color:
                                        Colors.white,
                                        fontWeight:
                                        FontWeight
                                            .bold,
                                        fontSize: 16,
                                      ),
                                    ),
                                  ),

                                  if (!item['isRead'])
                                    Container(
                                      width: 10,
                                      height: 10,

                                      decoration:
                                      const BoxDecoration(
                                        color: Color(
                                          0xff64FFDA,
                                        ),
                                        shape:
                                        BoxShape
                                            .circle,
                                      ),
                                    ),
                                ],
                              ),

                              const SizedBox(height: 6),

                              Text(
                                item['message'],

                                style: const TextStyle(
                                  color:
                                  Color(0xff94A3B8),
                                  height: 1.5,
                                  fontSize: 13,
                                ),
                              ),

                              const SizedBox(height: 10),

                              Row(
                                children: [
                                  Icon(
                                    Icons.access_time,
                                    size: 14,
                                    color: Colors.white
                                        .withOpacity(
                                      0.5,
                                    ),
                                  ),

                                  const SizedBox(
                                    width: 5,
                                  ),

                                  Text(
                                    item['time'],

                                    style:
                                    TextStyle(
                                      color: Colors
                                          .white
                                          .withOpacity(
                                        0.55,
                                      ),
                                      fontSize: 12,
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
            ),
          ],
        ),
      ),
    );
  }
}