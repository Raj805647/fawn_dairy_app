import 'dart:ui';
import 'package:base_module/core/app_dialog.dart';
import 'package:fawn_dairy_app/routes/route_names.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/utils.dart';
import '../../../widget/help_widget.dart';
import 'home_provider.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<HomeProvider>();

    return WillPopScope(
      onWillPop: () async {
       return await AppDialogs.showExitDialog(context,);
      },
      child: Scaffold(
        backgroundColor: const Color(0xff0A192F),

        body: SingleChildScrollView(
          padding: const EdgeInsets.only(
            bottom: 120,
          ),
          child: Column(
            crossAxisAlignment:
            CrossAxisAlignment.start,
            children: [
              /// HEADER
              Container(
                padding:
                const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 24,
                ),
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      Color(0xff0A192F),
                      Color(0xff1E2A47),
                    ],
                  ),
                ),

                child: Row(
                  mainAxisAlignment:
                  MainAxisAlignment
                      .spaceBetween,

                  children: [
                    Column(
                      crossAxisAlignment:
                      CrossAxisAlignment
                          .start,

                      children: const [
                        Text(
                          "Good Morning, Alex! 👋",

                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 24,
                            fontWeight:
                            FontWeight.bold,
                          ),
                        ),

                        SizedBox(height: 6),

                        Text(
                          "Monday, 15 January 2025",

                          style: TextStyle(
                            color:
                            Color(0xff94A3B8),
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),

                    Row(
                      children: [
                        InkWell(
                          onTap: ()=> provider.navigateTo(context, RouteNames.notificationScreen),
                          child: Stack(
                            children: [
                              const Icon(
                                Icons
                                    .notifications_none_rounded,
                                size: 30,
                                color: Colors.white,
                              ),

                              Positioned(
                                right: 0,
                                top: 0,
                                child: Container(
                                  width: 18,
                                  height: 18,
                                  alignment:
                                  Alignment
                                      .center,
                                  decoration:
                                  const BoxDecoration(
                                    color: Color(
                                      0xffEF4444,
                                    ),
                                    shape:
                                    BoxShape
                                        .circle,
                                  ),
                                  child: const Text(
                                    "3",
                                    style:
                                    TextStyle(
                                      fontSize:
                                      10,
                                      fontWeight:
                                      FontWeight
                                          .bold,
                                      color: Colors
                                          .white,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),

                        spaceWidth(16),

                        Container(
                          width: 46,
                          height: 46,
                          alignment:
                          Alignment.center,

                          decoration:
                          const BoxDecoration(
                            shape:
                            BoxShape.circle,

                            gradient:
                            LinearGradient(
                              colors: [
                                Color(
                                  0xff64FFDA,
                                ),
                                Color(
                                  0xff9D4EDD,
                                ),
                              ],
                            ),
                          ),

                          child: const Text(
                            "A",

                            style: TextStyle(
                              color: Color(
                                0xff0A192F,
                              ),
                              fontWeight:
                              FontWeight
                                  .bold,
                              fontSize: 20,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              Padding(
                padding:
                const EdgeInsets.symmetric(
                  horizontal: 20,
                ),

                child: Column(
                  crossAxisAlignment:
                  CrossAxisAlignment.start,

                  children: [
                    spaceHeight(24),

                    /// STATS
                    SizedBox(
                      height: 185,

                      child: ListView.separated(
                        scrollDirection:
                        Axis.horizontal,

                        itemBuilder:
                            (context, index) {
                          final stat = stats[
                          index];

                          return Container(
                            width: 170,
                            padding:
                            const EdgeInsets.all(
                              18,
                            ),

                            decoration:
                            BoxDecoration(
                              color: Colors.white
                                  .withOpacity(
                                0.06,
                              ),

                              borderRadius:
                              BorderRadius
                                  .circular(
                                28,
                              ),

                              border: Border.all(
                                color: Colors
                                    .white
                                    .withOpacity(
                                  0.08,
                                ),
                              ),
                            ),

                            child: Column(
                              crossAxisAlignment:
                              CrossAxisAlignment
                                  .start,

                              children: [
                                Container(
                                  width: 48,
                                  height: 48,

                                  decoration:
                                  BoxDecoration(
                                    borderRadius:
                                    BorderRadius
                                        .circular(
                                      16,
                                    ),

                                    gradient:
                                    LinearGradient(
                                      colors:
                                      stat[
                                      "colors"],
                                    ),
                                  ),

                                  child: Icon(
                                    stat["icon"],
                                    color: Colors
                                        .white,
                                  ),
                                ),

                                spaceHeight(16),

                                Text(
                                  stat["label"],

                                  style:
                                  const TextStyle(
                                    color: Color(
                                      0xff94A3B8,
                                    ),
                                    fontSize:
                                    13,
                                  ),
                                ),

                                spaceHeight(8),

                                Row(
                                  children: [
                                    Text(
                                      stat[
                                      "value"],

                                      style:
                                      const TextStyle(
                                        color: Colors
                                            .white,
                                        fontSize:
                                        26,
                                        fontWeight:
                                        FontWeight
                                            .bold,
                                      ),
                                    ),

                                    spaceWidth(8),

                                    Text(
                                      stat[
                                      "trend"],

                                      style:
                                      const TextStyle(
                                        color: Color(
                                          0xff10B981,
                                        ),
                                        fontSize:
                                        12,
                                        fontWeight:
                                        FontWeight
                                            .w600,
                                      ),
                                    ),
                                  ],
                                ),

                                if (stat[
                                "progress"] !=
                                    null) ...[
                                  spaceHeight(14),

                                  ClipRRect(
                                    borderRadius:
                                    BorderRadius
                                        .circular(
                                      50,
                                    ),

                                    child:
                                    LinearProgressIndicator(
                                      value:
                                      stat["progress"] /
                                          100,

                                      minHeight:
                                      6,

                                      backgroundColor:
                                      Colors
                                          .white10,

                                      valueColor:
                                      AlwaysStoppedAnimation(
                                        stat[
                                        "colors"]
                                        [0],
                                      ),
                                    ),
                                  ),
                                ],
                              ],
                            ),
                          );
                        },

                        separatorBuilder:
                            (context, index) =>
                            spaceWidth(16),

                        itemCount:stats.length,
                      ),
                    ),

                    spaceHeight(34),

                    /// QUICK ACTIONS
                    const Text(
                      "Quick Actions",

                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight:
                        FontWeight.bold,
                      ),
                    ),

                    spaceHeight(18),

                    GridView.builder(
                      shrinkWrap: true,
                      physics:
                      const NeverScrollableScrollPhysics(),

                      itemCount:quickActions
                          .length,

                      gridDelegate:
                      const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        mainAxisSpacing: 16,
                        crossAxisSpacing: 16,
                        childAspectRatio: 1.1,
                      ),

                      itemBuilder:
                          (context, index) {
                        final action = quickActions[
                        index];

                        return Container(
                          decoration:
                          BoxDecoration(
                            color: Colors.white
                                .withOpacity(
                              0.06,
                            ),

                            borderRadius:
                            BorderRadius
                                .circular(26),

                            border: Border.all(
                              color: Colors
                                  .white
                                  .withOpacity(
                                0.08,
                              ),
                            ),
                          ),

                          child: Column(
                            mainAxisAlignment:
                            MainAxisAlignment
                                .center,

                            children: [
                              Container(
                                width: 60,
                                height: 60,

                                decoration:
                                BoxDecoration(
                                  shape:
                                  BoxShape
                                      .circle,

                                  color: action[
                                  "color"]
                                      .withOpacity(
                                    0.15,
                                  ),
                                ),

                                child: Icon(
                                  action["icon"],
                                  size: 30,
                                  color: action[
                                  "color"],
                                ),
                              ),

                              spaceHeight(14),

                              Text(
                                action["title"],

                                style:
                                const TextStyle(
                                  color: Colors
                                      .white,
                                  fontSize: 14,
                                  fontWeight:
                                  FontWeight
                                      .w600,
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),

                    spaceHeight(34),

                    /// RECENT ACTIVITY
                    const Text(
                      "Recent Activity",

                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight:
                        FontWeight.bold,
                      ),
                    ),

                    spaceHeight(18),

                    ListView.separated(
                      shrinkWrap: true,
                      physics:
                      const NeverScrollableScrollPhysics(),

                      itemBuilder:
                          (context, index) {
                        final activity = activities[
                        index];

                        return Container(
                          padding:
                          const EdgeInsets.all(
                            16,
                          ),

                          decoration:
                          BoxDecoration(
                            color: Colors.white
                                .withOpacity(
                              0.06,
                            ),

                            borderRadius:
                            BorderRadius
                                .circular(
                              22,
                            ),

                            border: Border.all(
                              color: Colors
                                  .white
                                  .withOpacity(
                                0.08,
                              ),
                            ),
                          ),

                          child: Row(
                            crossAxisAlignment:
                            CrossAxisAlignment
                                .start,

                            children: [
                              Container(
                                width: 42,
                                height: 42,
                                alignment:
                                Alignment
                                    .center,

                                decoration:
                                const BoxDecoration(
                                  shape:
                                  BoxShape
                                      .circle,

                                  gradient:
                                  LinearGradient(
                                    colors: [
                                      Color(
                                        0xff64FFDA,
                                      ),
                                      Color(
                                        0xff9D4EDD,
                                      ),
                                    ],
                                  ),
                                ),

                                child: Text(
                                  activity["text"]
                                  [0],

                                  style:
                                  const TextStyle(
                                    color: Color(
                                      0xff0A192F,
                                    ),
                                    fontWeight:
                                    FontWeight
                                        .bold,
                                  ),
                                ),
                              ),

                              spaceWidth(14),

                              Expanded(
                                child: Column(
                                  crossAxisAlignment:
                                  CrossAxisAlignment
                                      .start,

                                  children: [
                                    Text(
                                      activity[
                                      "text"],

                                      style:
                                      const TextStyle(
                                        color: Colors
                                            .white,
                                        fontSize:
                                        14,
                                      ),
                                    ),

                                    spaceHeight(10),

                                    Row(
                                      children: [
                                        Text(
                                          activity[
                                          "time"],

                                          style:
                                          const TextStyle(
                                            color:
                                            Color(
                                              0xff94A3B8,
                                            ),
                                            fontSize:
                                            12,
                                          ),
                                        ),

                                        spaceWidth(
                                            10),

                                        Container(
                                          padding:
                                          const EdgeInsets.symmetric(
                                            horizontal:
                                            10,
                                            vertical:
                                            4,
                                          ),

                                          decoration:
                                          BoxDecoration(
                                            borderRadius:
                                            BorderRadius.circular(
                                              30,
                                            ),

                                            color:
                                            const Color(
                                              0xff64FFDA,
                                            ).withOpacity(
                                              0.15,
                                            ),
                                          ),

                                          child: Text(
                                            activity[
                                            "badge"],

                                            style:
                                            const TextStyle(
                                              color:
                                              Color(
                                                0xff64FFDA,
                                              ),
                                              fontSize:
                                              11,
                                              fontWeight:
                                              FontWeight.w600,
                                            ),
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

                      separatorBuilder:
                          (context, index) =>
                          spaceHeight(14),

                      itemCount:
                      activities
                          .length,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}