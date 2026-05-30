import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'ai_provider.dart';
import '../../../core/utils.dart';
import '../../../widget/help_widget.dart';

class AiScreen extends StatefulWidget {
  const AiScreen({super.key});

  @override
  State<AiScreen> createState() => _AiScreenState();
}

class _AiScreenState extends State<AiScreen> with TickerProviderStateMixin{
  late final AnimationController controller;
  late final Animation<double> scaleAnimation;

  @override
  void initState() {
    super.initState();

    controller = AnimationController(
      vsync: this,

      duration: const Duration(
        seconds: 2,
      ),
    )..repeat(
      reverse: true,
    );

    scaleAnimation = Tween<double>(
      begin: 0.95,
      end: 1.08,
    ).animate(
      CurvedAnimation(
        parent: controller,
        curve: Curves.easeInOut,
      ),
    );
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    final provider =
    context.watch<AiProvider>();

    return Scaffold(
      backgroundColor: const Color(0xff0A192F),

      body: SafeArea(
        child: Column(
          children: [
            /// HEADER
            Container(
              width: double.infinity,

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

              child: Column(
                children: [
                  Row(
                    mainAxisAlignment:
                    MainAxisAlignment
                        .spaceBetween,

                    children: [
                      AnimatedBuilder(
                        animation: scaleAnimation,

                        builder: (context, child) {
                          return Transform.scale(
                            scale: scaleAnimation.value,

                            child: Container(
                              width: 50,
                              height: 50,

                              decoration: BoxDecoration(
                                shape: BoxShape.circle,

                                gradient: const LinearGradient(
                                  colors: [
                                    Color(0xff64FFDA),
                                    Color(0xff9D4EDD),
                                  ],
                                ),

                                boxShadow: [
                                  BoxShadow(
                                    color: const Color(
                                      0xff64FFDA,
                                    ).withOpacity(0.35),

                                    blurRadius: 30,
                                    spreadRadius: 4,
                                  ),
                                ],
                              ),

                              child: const Center(
                                child: Text(
                                  "🤖",

                                  style: TextStyle(
                                    fontSize: 42,
                                  ),
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                      Column(
                        crossAxisAlignment:
                        CrossAxisAlignment
                            .start,

                        children: const [
                          Text(
                            "Teknowxa AI Assistant",

                            style: TextStyle(
                              color:
                              Colors.white,
                              fontSize: 26,
                              fontWeight:
                              FontWeight
                                  .bold,
                            ),
                          ),

                          SizedBox(
                            height: 8,
                          ),

                          Row(
                            children: [
                              _OnlineDot(),

                              SizedBox(
                                width: 8,
                              ),

                              Text(
                                "Online • Ready to help",

                                style:
                                TextStyle(
                                  color:
                                  Color(
                                    0xff94A3B8,
                                  ),
                                  fontSize:
                                  13,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),

                      Container(
                        width: 46,
                        height: 46,

                        decoration:
                        BoxDecoration(
                          shape:
                          BoxShape.circle,

                          color: const Color(
                            0xff112240,
                          ),

                          border:
                          Border.all(
                            color:
                            const Color(
                              0xff64FFDA,
                            ).withOpacity(
                              0.2,
                            ),
                          ),
                        ),

                        child: const Icon(
                          Icons.mic_rounded,
                          color: Color(
                            0xff64FFDA,
                          ),
                        ),
                      ),
                    ],
                  ),

                  spaceHeight(28),

                  /// AI AVATAR
                ],
              ),
            ),

            /// CHAT LIST
            Expanded(
              child:
              ListView.separated(
                controller:
                provider
                    .scrollController,

                padding:
                const EdgeInsets.all(
                  20,
                ),

                itemBuilder:
                    (context, index) {
                  final chat =
                  aiMessages[index];

                  final bool isUser =
                      chat["type"] ==
                          "user";

                  return Align(
                    alignment:
                    isUser
                        ? Alignment
                        .centerRight
                        : Alignment
                        .centerLeft,

                    child: Container(
                      constraints:
                      const BoxConstraints(
                        maxWidth: 320,
                      ),

                      padding:
                      const EdgeInsets.all(
                        18,
                      ),

                      decoration:
                      BoxDecoration(
                        gradient: isUser
                            ? const LinearGradient(
                          colors: [
                            Color(
                              0xff64FFDA,
                            ),
                            Color(
                              0xff9D4EDD,
                            ),
                          ],
                        )
                            : null,

                        color: isUser
                            ? null
                            : Colors.white
                            .withOpacity(
                          0.06,
                        ),

                        borderRadius:
                        BorderRadius
                            .circular(
                          24,
                        ),

                        border: isUser
                            ? null
                            : Border.all(
                          color: Colors
                              .white
                              .withOpacity(
                            0.06,
                          ),
                        ),
                      ),

                      child: Column(
                        crossAxisAlignment:
                        CrossAxisAlignment
                            .start,

                        children: [
                          Text(
                            chat["text"],

                            style: TextStyle(
                              color: isUser
                                  ? const Color(
                                0xff0A192F,
                              )
                                  : Colors
                                  .white,

                              fontSize: 14,
                              height: 1.5,
                            ),
                          ),

                          /// LEADS
                          if (chat["leads"] !=
                              null) ...[
                            spaceHeight(18),

                            Column(
                              children:
                              List.generate(
                                chat["leads"]
                                    .length,
                                    (i) {
                                  final lead =
                                  chat["leads"]
                                  [i];

                                  return Container(
                                    margin:
                                    const EdgeInsets.only(
                                      bottom:
                                      12,
                                    ),

                                    padding:
                                    const EdgeInsets.all(
                                      14,
                                    ),

                                    decoration:
                                    BoxDecoration(
                                      color:
                                      const Color(
                                        0xff1E2A47,
                                      ),

                                      borderRadius:
                                      BorderRadius.circular(
                                        18,
                                      ),

                                      border:
                                      Border.all(
                                        color:
                                        const Color(
                                          0xff334155,
                                        ),
                                      ),
                                    ),

                                    child:
                                    Column(
                                      crossAxisAlignment:
                                      CrossAxisAlignment
                                          .start,

                                      children: [
                                        Row(
                                          mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,

                                          children: [
                                            Expanded(
                                              child:
                                              Text(
                                                lead["name"],

                                                style:
                                                const TextStyle(
                                                  color: Colors.white,
                                                  fontWeight: FontWeight.bold,
                                                  fontSize: 15,
                                                ),
                                              ),
                                            ),

                                            _scoreTag(
                                              lead[
                                              "score"],
                                            ),
                                          ],
                                        ),

                                        spaceHeight(
                                            10),

                                        Text(
                                          lead[
                                          "reason"],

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

                                        spaceHeight(
                                            14),

                                        Row(
                                          children: [
                                            Expanded(
                                              child:
                                              _leadActionButton(
                                                icon:
                                                Icons.call_rounded,

                                                title:
                                                "Call Now",

                                                color:
                                                const Color(
                                                  0xff64FFDA,
                                                ),
                                              ),
                                            ),

                                            spaceWidth(
                                                10),

                                            Expanded(
                                              child:
                                              _leadActionButton(
                                                icon:
                                                Icons.message_rounded,

                                                title:
                                                "WhatsApp",

                                                color:
                                                const Color(
                                                  0xff10B981,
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
                            ),
                          ],

                          /// STATS
                          if (chat["stats"] !=
                              null) ...[
                            spaceHeight(16),

                            Container(
                              padding:
                              const EdgeInsets.all(
                                16,
                              ),

                              decoration:
                              BoxDecoration(
                                color:
                                const Color(
                                  0xff1E2A47,
                                ),

                                borderRadius:
                                BorderRadius.circular(
                                  18,
                                ),

                                border:
                                Border.all(
                                  color:
                                  const Color(
                                    0xff334155,
                                  ),
                                ),
                              ),

                              child: Column(
                                children: [
                                  _statRow(
                                    "Expected",
                                    chat["stats"]
                                    [
                                    "expected"],
                                    const Color(
                                      0xff10B981,
                                    ),
                                  ),

                                  _statRow(
                                    "Probability",
                                    chat["stats"]
                                    [
                                    "probability"],
                                    Colors.white,
                                  ),

                                  _statRow(
                                    "Top Deal",
                                    chat["stats"]
                                    [
                                    "topDeal"],
                                    Colors.white,
                                  ),

                                  _statRow(
                                    "Closing Today",
                                    chat["stats"]
                                    [
                                    "closing"],
                                    Colors.white,
                                  ),
                                ],
                              ),
                            ),
                          ],

                          spaceHeight(12),

                          Text(
                            chat["time"],

                            style:
                            TextStyle(
                              color: isUser
                                  ? const Color(
                                0xff0A192F,
                              ).withOpacity(
                                0.7,
                              )
                                  : const Color(
                                0xff94A3B8,
                              ),

                              fontSize: 11,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },

                separatorBuilder:
                    (context, index) =>
                    spaceHeight(14),

                itemCount:
                aiMessages.length,
              ),
            ),

            /// QUICK PROMPTS
            Container(
              height: 46,
              margin:
              const EdgeInsets.only(
                bottom: 14,
              ),

              child:
              ListView.separated(
                padding:
                const EdgeInsets.symmetric(
                  horizontal: 20,
                ),

                scrollDirection:
                Axis.horizontal,

                itemBuilder:
                    (context, index) {
                  return Container(
                    padding:
                    const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 10,
                    ),

                    decoration:
                    BoxDecoration(
                      borderRadius:
                      BorderRadius.circular(
                        30,
                      ),

                      color:
                      const Color(
                        0xff112240,
                      ),

                      border: Border.all(
                        color:
                        const Color(
                          0xff334155,
                        ),
                      ),
                    ),

                    child: Text(
                      quickPrompts[index],

                      style:
                      const TextStyle(
                        color:
                        Color(
                          0xff94A3B8,
                        ),
                        fontSize: 12,
                        fontWeight:
                        FontWeight.w500,
                      ),
                    ),
                  );
                },

                separatorBuilder:
                    (context, index) =>
                    spaceWidth(10),

                itemCount:
                quickPrompts.length,
              ),
            ),

            /// INPUT
            Padding(
              padding:
              const EdgeInsets.only(
                left: 20,
                right: 20,
                bottom: 24,
              ),

              child: Container(
                padding:
                const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 10,
                ),

                decoration:
                BoxDecoration(
                  color: Colors.white
                      .withOpacity(
                    0.06,
                  ),

                  borderRadius:
                  BorderRadius.circular(
                    22,
                  ),

                  border: Border.all(
                    color: Colors.white
                        .withOpacity(
                      0.06,
                    ),
                  ),
                ),

                child: Row(
                  children: [
                    const Icon(
                      Icons.attach_file_rounded,
                      color: Color(
                        0xff94A3B8,
                      ),
                    ),

                    spaceWidth(10),

                    Expanded(
                      child: TextField(
                        controller: provider
                            .messageController,

                        style:
                        const TextStyle(
                          color:
                          Colors.white,
                        ),

                        decoration:
                        const InputDecoration(
                          hintText:
                          "Ask me anything...",

                          hintStyle:
                          TextStyle(
                            color:
                            Color(
                              0xff94A3B8,
                            ),
                          ),

                          border:
                          InputBorder
                              .none,
                        ),
                      ),
                    ),

                    const Icon(
                      Icons.mic_rounded,
                      color: Color(
                        0xff94A3B8,
                      ),
                    ),

                    spaceWidth(12),

                    Container(
                      width: 46,
                      height: 46,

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

                      child: const Icon(
                        Icons.send_rounded,
                        color: Color(
                          0xff0A192F,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _leadActionButton({
    required IconData icon,
    required String title,
    required Color color,
  }) {
    return Container(
      height: 38,

      decoration: BoxDecoration(
        borderRadius:
        BorderRadius.circular(
          14,
        ),

        color:
        color.withOpacity(0.12),

        border: Border.all(
          color:
          color.withOpacity(0.3),
        ),
      ),

      child: Row(
        mainAxisAlignment:
        MainAxisAlignment.center,

        children: [
          Icon(
            icon,
            size: 15,
            color: color,
          ),

          spaceWidth(6),

          Text(
            title,

            style: TextStyle(
              color: color,
              fontSize: 11,
              fontWeight:
              FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _scoreTag(
      int score,
      ) {
    return Container(
      padding:
      const EdgeInsets.symmetric(
        horizontal: 10,
        vertical: 5,
      ),

      decoration: BoxDecoration(
        borderRadius:
        BorderRadius.circular(30),

        color:
        const Color(
          0xff64FFDA,
        ).withOpacity(0.15),
      ),

      child: Text(
        "Score: $score%",

        style: const TextStyle(
          color: Color(
            0xff64FFDA,
          ),
          fontSize: 11,
          fontWeight:
          FontWeight.w700,
        ),
      ),
    );
  }

  Widget _statRow(
      String title,
      String value,
      Color color,
      ) {
    return Padding(
      padding:
      const EdgeInsets.only(
        bottom: 12,
      ),

      child: Row(
        mainAxisAlignment:
        MainAxisAlignment
            .spaceBetween,

        children: [
          Text(
            title,

            style:
            const TextStyle(
              color:
              Color(
                0xff94A3B8,
              ),
              fontSize: 13,
            ),
          ),

          Text(
            value,

            style: TextStyle(
              color: color,
              fontSize: 14,
              fontWeight:
              FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}

class _OnlineDot
    extends StatefulWidget {
  const _OnlineDot();

  @override
  State<_OnlineDot> createState() =>
      _OnlineDotState();
}

class _OnlineDotState
    extends State<_OnlineDot>
    with
        SingleTickerProviderStateMixin {
  late AnimationController
  controller;

  @override
  void initState() {
    controller =
    AnimationController(
      vsync: this,
      duration:
      const Duration(
        milliseconds: 900,
      ),
    )..repeat(reverse: true);

    super.initState();
  }

  @override
  Widget build(
      BuildContext context) {
    return FadeTransition(
      opacity: controller,

      child: Container(
        width: 10,
        height: 10,

        decoration:
        const BoxDecoration(
          color: Color(
            0xff10B981,
          ),
          shape:
          BoxShape.circle,
        ),
      ),
    );
  }
}