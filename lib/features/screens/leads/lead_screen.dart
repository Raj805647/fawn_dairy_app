import 'package:flutter/material.dart';

import '../../../core/utils.dart';
import '../../../widget/custom_textfield.dart';
import '../../../widget/help_widget.dart';
import 'package:provider/provider.dart';

import 'leads_provider.dart';

class LeadScreen extends StatelessWidget {
  const LeadScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<LeadsProvider>();

    return Scaffold(
      backgroundColor: const Color(0xff0A192F),

      floatingActionButton: Container(
        width: 64,
        height: 64,

        decoration: BoxDecoration(
          shape: BoxShape.circle,

          gradient: const LinearGradient(
            colors: [Color(0xff64FFDA), Color(0xff9D4EDD)],
          ),

          boxShadow: [
            BoxShadow(
              color: const Color(0xff64FFDA).withOpacity(0.35),

              blurRadius: 18,
              spreadRadius: 2,
            ),
          ],
        ),

        child: IconButton(
          onPressed: () {},

          icon: const Icon(
            Icons.add_rounded,
            color: Color(0xff0A192F),
            size: 34,
          ),
        ),
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.only(bottom: 120),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [
              /// HEADER
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 24,
                ),

                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [Color(0xff0A192F), Color(0xff1E2A47)],
                  ),
                ),

                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,

                      children: [
                        const Text(
                          "Leads",

                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        Row(
                          children: [
                            _circleIconButton(Icons.filter_alt_outlined),

                            spaceWidth(12),

                            _circleIconButton(Icons.search_rounded),
                          ],
                        ),
                      ],
                    ),

                    spaceHeight(22),

                    /// SEARCH
                    customTextField(
                      provider.searchController,
                      "Search by name, company...",

                      prefixIcon: Icons.search_rounded,
                    ),
                  ],
                ),
              ),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [
                    spaceHeight(22),

                    /// FILTERS
                    SizedBox(
                      height: 46,

                      child: ListView.separated(
                        scrollDirection: Axis.horizontal,

                        itemBuilder: (context, index) {
                          final filter = leadFilters[index];

                          final isSelected = provider.selectedFilter == index;

                          return GestureDetector(
                            onTap: () {
                              provider.changeFilter(index);
                            },

                            child: AnimatedContainer(
                              duration: const Duration(milliseconds: 250),

                              padding: const EdgeInsets.symmetric(
                                horizontal: 18,
                                vertical: 10,
                              ),

                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(30),

                                gradient: isSelected
                                    ? const LinearGradient(
                                        colors: [
                                          Color(0xff64FFDA),
                                          Color(0xff9D4EDD),
                                        ],
                                      )
                                    : null,

                                color: isSelected
                                    ? null
                                    : const Color(0xff112240),

                                border: Border.all(
                                  color: isSelected
                                      ? Colors.transparent
                                      : const Color(0xff334155),
                                ),
                              ),

                              child: Text(
                                filter,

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

                        separatorBuilder: (context, index) => spaceWidth(10),

                        itemCount: leadFilters.length,
                      ),
                    ),

                    spaceHeight(26),

                    /// LEADS LIST
                    ListView.separated(
                      shrinkWrap: true,

                      physics: const NeverScrollableScrollPhysics(),

                      itemBuilder: (context, index) {
                        final lead = dummyLeads[index];

                        return Container(
                          padding: const EdgeInsets.all(18),

                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.06),

                            borderRadius: BorderRadius.circular(26),

                            border: Border(
                              left: BorderSide(
                                color: lead["borderColor"],

                                width: 5,
                              ),
                            ),
                          ),

                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,

                            children: [
                              /// TOP
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,

                                children: [
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,

                                      children: [
                                        Wrap(
                                          spacing: 8,
                                          runSpacing: 8,

                                          children: [
                                            _tag(
                                              lead["badge"],
                                              lead["badgeColor"],
                                            ),

                                            _tag(
                                              "AI Score ${lead["aiScore"]}%",
                                              const Color(0xff64FFDA),
                                            ),
                                          ],
                                        ),

                                        spaceHeight(14),

                                        Text(
                                          lead["name"],

                                          style: const TextStyle(
                                            color: Colors.white,
                                            fontSize: 20,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),

                                  IconButton(
                                    onPressed: () {},

                                    icon: const Icon(
                                      Icons.more_vert_rounded,
                                      color: Color(0xff94A3B8),
                                    ),
                                  ),
                                ],
                              ),

                              spaceHeight(18),

                              /// DETAILS
                              _leadDetail(Icons.call_rounded, lead["phone"]),

                              spaceHeight(10),

                              _leadText("🏢 ${lead["company"]}"),

                              spaceHeight(10),

                              _leadText(
                                "📍 ${lead["source"]} • 💡 ${lead["interest"]}",
                              ),

                              spaceHeight(22),

                              /// ACTION BUTTONS
                              Row(
                                children: [
                                  Expanded(
                                    child: _actionButton(
                                      icon: Icons.call_rounded,

                                      title: "Call",

                                      color: const Color(0xff64FFDA),
                                    ),
                                  ),

                                  spaceWidth(10),

                                  Expanded(
                                    child: _actionButton(
                                      icon: Icons.message_rounded,

                                      title: "WhatsApp",

                                      color: const Color(0xff10B981),
                                    ),
                                  ),

                                  spaceWidth(10),

                                  Expanded(
                                    child: _actionButton(
                                      icon: Icons.mail_rounded,

                                      title: "Email",

                                      color: const Color(0xff9D4EDD),
                                    ),
                                  ),
                                ],
                              ),

                              spaceHeight(18),

                              Divider(color: Colors.white.withOpacity(0.08)),

                              spaceHeight(12),

                              Text(
                                "Last contacted: ${lead["lastContact"]}",

                                style: const TextStyle(
                                  color: Color(0xff94A3B8),
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                        );
                      },

                      separatorBuilder: (context, index) => spaceHeight(18),

                      itemCount: dummyLeads.length,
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

  Widget _circleIconButton(IconData icon) {
    return Container(
      width: 44,
      height: 44,

      decoration: BoxDecoration(
        shape: BoxShape.circle,

        color: const Color(0xff112240),

        border: Border.all(color: const Color(0xff64FFDA).withOpacity(0.18)),
      ),

      child: Icon(icon, color: const Color(0xff64FFDA)),
    );
  }

  Widget _tag(String title, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),

      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(30),

        color: color.withOpacity(0.14),
      ),

      child: Text(
        title,

        style: TextStyle(
          color: color,
          fontSize: 11,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }

  Widget _leadDetail(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, size: 18, color: const Color(0xff94A3B8)),

        spaceWidth(10),

        Text(
          text,

          style: const TextStyle(color: Color(0xff94A3B8), fontSize: 14),
        ),
      ],
    );
  }

  Widget _leadText(String text) {
    return Text(
      text,

      style: const TextStyle(color: Color(0xff94A3B8), fontSize: 14),
    );
  }

  Widget _actionButton({
    required IconData icon,
    required String title,
    required Color color,
  }) {
    return Container(
      height: 46,

      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),

        color: color.withOpacity(0.12),

        border: Border.all(color: color.withOpacity(0.28)),
      ),

      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,

        children: [
          Icon(icon, size: 18, color: color),

          spaceWidth(6),

          Text(
            title,

            style: TextStyle(
              color: color,
              fontSize: 13,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
