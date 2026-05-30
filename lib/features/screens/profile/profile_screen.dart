import 'dart:ui';

import 'package:base_module/core/app_dialog.dart';
import 'package:fawn_dairy_app/features/screens/profile/profile_provider.dart';
import 'package:fawn_dairy_app/routes/route_names.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/utils.dart';
import '../../../widget/help_widget.dart';


class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    context.watch<ProfileProvider>();

    return Scaffold(
      backgroundColor: const Color(0xff0A192F),

      body: SingleChildScrollView(
        padding:
        const EdgeInsets.only(
          bottom: 120,
        ),

        child: Column(
          children: [
            /// TOP HEADER
            Stack(
              clipBehavior:
              Clip.none,

              alignment:
              Alignment.center,

              children: [
                Container(
                  height: 150,

                  decoration:
                  const BoxDecoration(
                    gradient:
                    LinearGradient(
                      colors: [
                        Color(
                          0xff64FFDA,
                        ),
                        Color(
                          0xff4FACFE,
                        ),
                        Color(
                          0xff9D4EDD,
                        ),
                      ],
                    ),
                  ),
                ),

                Positioned(
                  bottom: -45,

                  child: Stack(
                    children: [
                      Container(
                        width: 100,
                        height: 100,

                        padding:
                        const EdgeInsets.all(
                          4,
                        ),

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

                        child: Container(
                          alignment:
                          Alignment
                              .center,

                          decoration:
                          const BoxDecoration(
                            shape:
                            BoxShape
                                .circle,
                            color: Color(
                              0xff0A192F,
                            ),
                          ),

                          child:
                          const Text(
                            "A",

                            style:
                            TextStyle(
                              color:
                              Color(
                                0xff64FFDA,
                              ),
                              fontSize:
                              38,
                              fontWeight:
                              FontWeight
                                  .bold,
                            ),
                          ),
                        ),
                      ),

                      Positioned(
                        bottom: 2,
                        right: 2,

                        child: Container(
                          width: 30,
                          height: 30,

                          alignment:
                          Alignment
                              .center,

                          decoration:
                          const BoxDecoration(
                            color:
                            Color(
                              0xff64FFDA,
                            ),
                            shape:
                            BoxShape
                                .circle,
                          ),

                          child:
                          const Text(
                            "📷",
                            style:
                            TextStyle(
                              fontSize:
                              14,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            spaceHeight(64),

            /// PROFILE INFO
            Padding(
              padding:
              const EdgeInsets.symmetric(
                horizontal: 20,
              ),

              child: Column(
                children: [
                  const Text(
                    "Alex Johnson",

                    style: TextStyle(
                      color:
                      Colors.white,
                      fontSize: 28,
                      fontWeight:
                      FontWeight.bold,
                    ),
                  ),

                  spaceHeight(8),

                  const Text(
                    "Sales Manager • Team Lead",

                    style: TextStyle(
                      color:
                      Color(
                        0xff64FFDA,
                      ),
                      fontSize: 14,
                      fontWeight:
                      FontWeight.w500,
                    ),
                  ),

                  spaceHeight(16),

                  Wrap(
                    spacing: 10,
                    runSpacing: 10,

                    alignment:
                    WrapAlignment
                        .center,

                    children: [
                      _badge(
                        "🏆 Top Performer",
                        const Color(
                          0xffF59E0B,
                        ),
                      ),

                      _badge(
                        "⭐ 5 Years",
                        const Color(
                          0xff64FFDA,
                        ),
                      ),

                      _badge(
                        "📈 200% Growth",
                        const Color(
                          0xff10B981,
                        ),
                      ),
                    ],
                  ),

                  spaceHeight(30),

                  /// STATS
                  Row(
                    children:
                    List.generate(
                      profileStats.length,
                          (index) {
                        final stat =
                        profileStats[
                        index];

                        return Expanded(
                          child:
                          Container(
                            margin:
                            EdgeInsets.only(
                              right: index !=
                                  2
                                  ? 12
                                  : 0,
                            ),

                            padding:
                            const EdgeInsets.symmetric(
                              vertical:
                              22,
                              horizontal:
                              12,
                            ),

                            decoration:
                            BoxDecoration(
                              color: Colors
                                  .white
                                  .withOpacity(
                                0.06,
                              ),

                              borderRadius:
                              BorderRadius.circular(
                                24,
                              ),

                              border:
                              Border.all(
                                color: Colors
                                    .white
                                    .withOpacity(
                                  0.06,
                                ),
                              ),
                            ),

                            child:
                            Column(
                              children: [
                                Text(
                                  stat[
                                  "value"],

                                  style:
                                  const TextStyle(
                                    color:
                                    Colors.white,
                                    fontSize:
                                    24,
                                    fontWeight:
                                    FontWeight.bold,
                                  ),
                                ),

                                spaceHeight(
                                    8),

                                Text(
                                  stat[
                                  "label"],

                                  textAlign:
                                  TextAlign.center,

                                  style:
                                  const TextStyle(
                                    color:
                                    Color(
                                      0xff94A3B8,
                                    ),
                                    fontSize:
                                    11,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),

                  spaceHeight(34),

                  /// MENU
                  ListView.separated(
                    shrinkWrap: true,

                    physics:
                    const NeverScrollableScrollPhysics(),

                    itemBuilder:
                        (context, index) {
                      final item =
                      profileMenuItems[
                      index];

                      return InkWell(
                        onTap: ()=> Navigator.push(context, MaterialPageRoute(builder: (_) => item['screen']as Widget,)),
                        child: Container(
                          padding:
                          const EdgeInsets.symmetric(
                            horizontal:
                            16,
                            vertical:
                            16,
                          ),

                          decoration:
                          BoxDecoration(
                            color: Colors
                                .white
                                .withOpacity(
                              0.06,
                            ),

                            borderRadius:
                            BorderRadius.circular(
                              22,
                            ),

                            border:
                            Border.all(
                              color: Colors
                                  .white
                                  .withOpacity(
                                0.06,
                              ),
                            ),
                          ),

                          child: Row(
                            children: [
                              Container(
                                width: 48,
                                height: 48,

                                decoration:
                                BoxDecoration(
                                  borderRadius:
                                  BorderRadius.circular(
                                    16,
                                  ),

                                  color: item[
                                  "color"]
                                      .withOpacity(
                                    0.16,
                                  ),
                                ),

                                child: Icon(
                                  item["icon"],
                                  color: item[
                                  "color"],
                                ),
                              ),

                              spaceWidth(
                                  16),

                              Expanded(
                                child: Text(
                                  item[
                                  "title"],

                                  style:
                                  const TextStyle(
                                    color: Colors
                                        .white,
                                    fontSize:
                                    15,
                                    fontWeight:
                                    FontWeight.w600,
                                  ),
                                ),
                              ),

                              const Icon(
                                Icons
                                    .chevron_right_rounded,
                                color:
                                Color(
                                  0xff94A3B8,
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },

                    separatorBuilder:
                        (context, index) =>
                        spaceHeight(
                          14,
                        ),

                    itemCount:
                    profileMenuItems
                        .length,
                  ),

                  spaceHeight(22),

                  /// LOGOUT
                  InkWell(
                    onTap: ()=> AppDialogs.showLogoutDialog(context, RouteNames.signInScreen),
                    child: Container(
                      padding:
                      const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 16,
                      ),
                    
                      decoration:
                      BoxDecoration(
                        color: Colors
                            .white
                            .withOpacity(
                          0.06,
                        ),
                    
                        borderRadius:
                        BorderRadius.circular(
                          22,
                        ),
                    
                        border: Border.all(
                          color:
                          const Color(
                            0xffEF4444,
                          ).withOpacity(
                            0.2,
                          ),
                        ),
                      ),
                    
                      child: Row(
                        children: [
                          Container(
                            width: 48,
                            height: 48,
                    
                            decoration:
                            BoxDecoration(
                              borderRadius:
                              BorderRadius.circular(
                                16,
                              ),
                    
                              color:
                              const Color(
                                0xffEF4444,
                              ).withOpacity(
                                0.14,
                              ),
                            ),
                    
                            child: const Icon(
                              Icons
                                  .logout_rounded,
                              color:
                              Color(
                                0xffEF4444,
                              ),
                            ),
                          ),
                    
                          spaceWidth(16),
                    
                          const Expanded(
                            child: Text(
                              "Logout",
                    
                              style:
                              TextStyle(
                                color:
                                Color(
                                  0xffEF4444,
                                ),
                                fontSize:
                                15,
                                fontWeight:
                                FontWeight
                                    .w600,
                              ),
                            ),
                          ),
                    
                          const Icon(
                            Icons
                                .chevron_right_rounded,
                            color:
                            Color(
                              0xffEF4444,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  spaceHeight(30),

                  const Text(
                    "Version 2.0.0",

                    style: TextStyle(
                      color:
                      Color(
                        0xff94A3B8,
                      ),
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _badge(
      String text,
      Color color,
      ) {
    return Container(
      padding:
      const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 8,
      ),

      decoration: BoxDecoration(
        borderRadius:
        BorderRadius.circular(
          30,
        ),

        color:
        color.withOpacity(0.14),
      ),

      child: Text(
        text,

        style: TextStyle(
          color: color,
          fontSize: 11,
          fontWeight:
          FontWeight.w700,
        ),
      ),
    );
  }
}