import 'package:fawn_dairy_app/features/screens/ai/ai_screen.dart';
import 'package:fawn_dairy_app/features/screens/home/home_screen.dart';
import 'package:fawn_dairy_app/features/screens/leads/lead_screen.dart';
import 'package:fawn_dairy_app/features/screens/profile/profile_screen.dart';
import 'package:fawn_dairy_app/features/screens/task/task_screen.dart';
import 'package:flutter/material.dart';

import '../features/screens/achievement/achievement_screen.dart';
import '../features/screens/help_support/help_support_screen.dart';
import '../features/screens/my_performance/my_performance_screen.dart';
import '../features/screens/offline_data/offline_data_screen.dart';
import '../features/screens/peronsal_information/peronsal_information_screen.dart';
import '../features/screens/team/team_screen.dart';
import '../features/screens/terms_privacy_support/terms_privacy_support_screen.dart';

final List<Map<String, String>> pages = [
  {
    "title": "AI That Sells For You",
    "subtitle":
        "Automated lead scoring & smart recommendations powered by advanced AI",
    "emoji": "🤖",
  },
  {
    "title": "Real-time Team Sync",
    "subtitle":
        "Seamless collaboration across devices with instant updates and offline support",
    "emoji": "🌐",
  },
  {
    "title": "Scale Your Business",
    "subtitle": "From startup to enterprise - grow with intelligent insights",
    "emoji": "🚀",
  },
];

final List<Map<String, dynamic>> navItems = [
  {"icon": Icons.home_rounded, "label": "Dashboard", 'screen': HomeScreen()},
  {"icon": Icons.groups_rounded, "label": "Leads", 'screen': LeadScreen()},
  {"icon": Icons.task_alt_rounded, "label": "Tasks", 'screen': TaskScreen()},
  {"icon": Icons.chat_bubble_rounded, "label": "AI", 'screen': AiScreen()},
  {"icon": Icons.person_rounded, "label": "Profile", 'screen': ProfileScreen()},
];

final List<Map<String, dynamic>> stats = [
  {
    "label": "Today's Leads",
    "value": "48",
    "trend": "+12%",
    "icon": Icons.person_add_alt_1_rounded,
    "colors": [const Color(0xff00F2FE), const Color(0xff4FACFE)],
  },
  {
    "label": "Hot Leads",
    "value": "23",
    "trend": "+8%",
    "icon": Icons.local_fire_department_rounded,
    "colors": [const Color(0xffF97316), const Color(0xffEF4444)],
  },
  {
    "label": "Revenue",
    "value": "₹12.48L",
    "trend": "+23%",
    "icon": Icons.currency_rupee_rounded,
    "colors": [const Color(0xff10B981), const Color(0xff00F2FE)],
  },
  {
    "label": "Tasks",
    "value": "15/24",
    "trend": "62%",
    "progress": 62.0,
    "icon": Icons.task_alt_rounded,
    "colors": [const Color(0xff9D4EDD), const Color(0xff64FFDA)],
  },
];

final List<Map<String, dynamic>> quickActions = [
  {
    "title": "Call Lead",
    "icon": Icons.call_rounded,
    "color": const Color(0xff64FFDA),
  },
  {
    "title": "WhatsApp Lead",
    "icon": Icons.message_rounded,
    "color": const Color(0xff10B981),
  },
  {
    "title": "Create Note",
    "icon": Icons.sticky_note_2_rounded,
    "color": const Color(0xff9D4EDD),
  },
  {
    "title": "Meeting",
    "icon": Icons.calendar_month_rounded,
    "color": const Color(0xff4FACFE),
  },
];

final List<Map<String, dynamic>> activities = [
  {
    "text": "🔥 Hot lead: Rajesh Kumar called back",
    "time": "2 min ago",
    "badge": "Interested",
  },
  {
    "text": "✅ Task completed: Follow-up with Priya",
    "time": "1 hour ago",
    "badge": "Done",
  },
  {
    "text": "📊 Report generated: Weekly performance",
    "time": "3 hours ago",
    "badge": "Report",
  },
];

final List<String> leadFilters = [
  "All",
  "Hot 🔥 23",
  "Warm 🌤️ 45",
  "Cold ❄️ 12",
  "New ⭐ 8",
];

final List<Map<String, dynamic>> dummyLeads = [
  {
    "name": "Rajesh Kumar",

    "phone": "+91 98765 43210",

    "company": "Tech Solutions Inc.",

    "source": "LinkedIn Campaign",

    "interest": "Enterprise Plan",

    "status": "hot",

    "aiScore": 94,

    "lastContact": "2 hours ago",

    "badge": "🔥 HOT",

    "badgeColor": const Color(0xffF97316),

    "borderColor": const Color(0xffF97316),
  },

  {
    "name": "Priya Sharma",

    "phone": "+91 87654 32109",

    "company": "Innovate Labs",

    "source": "Website",

    "interest": "Pro Plan",

    "status": "warm",

    "aiScore": 78,

    "lastContact": "Tomorrow 10 AM",

    "badge": "🌤️ WARM",

    "badgeColor": const Color(0xffF59E0B),

    "borderColor": const Color(0xffF59E0B),
  },

  {
    "name": "Amit Patel",

    "phone": "+91 76543 21098",

    "company": "StartupXYZ",

    "source": "Referral",

    "interest": "Basic Plan",

    "status": "cold",

    "aiScore": 45,

    "lastContact": "Overdue by 3 days",

    "badge": "❄️ COLD",

    "badgeColor": const Color(0xff94A3B8),

    "borderColor": const Color(0xff94A3B8),
  },
];

final List<String> quickPrompts = [
  "Show hot leads",
  "Schedule follow-ups",
  "Meeting summary",
  "Performance report",
  "Revenue forecast",
];

final List<Map<String, dynamic>> aiMessages = [
  {
    "type": "ai",

    "text":
        "Hi Alex! 👋 I've analyzed your leads today. You have 23 hot leads ready for conversion! 🎯",

    "time": "Just now",
  },

  {
    "type": "user",

    "text": "Which lead should I call first?",

    "time": "Just now",
  },

  {
    "type": "ai",

    "text": "Based on AI scoring and real-time activity:",

    "time": "Just now",

    "leads": [
      {
        "name": "TechCorp Solutions",

        "score": 96,

        "reason": "High budget, decision maker active now",
      },

      {
        "name": "Innovate Inc",

        "score": 92,

        "reason": "Meeting scheduled at 3 PM",
      },
    ],
  },

  {
    "type": "user",

    "text": "What's today's revenue opportunity?",

    "time": "Just now",
  },

  {
    "type": "ai",

    "text": "📊 Today's Projection:",

    "time": "Just now",

    "stats": {
      "expected": "₹4,20,000",

      "probability": "87%",

      "topDeal": "₹1,80,000 (ABC Corp)",

      "closing": "3 deals",
    },
  },
];

final List<Map<String, dynamic>>
profileStats = [
  {
    "value": "48",

    "label":
    "Leads this month",
  },

  {
    "value": "124",

    "label":
    "Calls made",
  },

  {
    "value": "92%",

    "label":
    "Conversion rate",
  },
];


final List<Map<String, dynamic>> profileMenuItems = [
  {
    "title": "Personal Information",

    "icon": Icons.person_rounded,

    "color": const Color(0xff64FFDA),

    "screen": const PersonalInformationScreen(),
  },

  {
    "title": "My Performance",

    "icon": Icons.trending_up_rounded,

    "color": const Color(0xff4FACFE),

    "screen": const MyPerformanceScreen(),
  },

  {
    "title": "Achievements",

    "icon": Icons.workspace_premium_rounded,

    "color": const Color(0xffF59E0B),

    "screen": const AchievementScreen(),
  },

  {
    "title": "Team",

    "icon": Icons.groups_rounded,

    "color": const Color(0xff9D4EDD),

    "screen": const TeamScreen(),
  },

  {
    "title": "App Settings",

    "icon": Icons.settings_rounded,

    "color": const Color(0xff94A3B8),

    "screen": PersonalInformationScreen(),
  },

  {
    "title": "Notifications",

    "icon": Icons.notifications_rounded,

    "color": const Color(0xff64FFDA),

    "screen": PersonalInformationScreen(),
  },

  {
    "title": "Offline Data",

    "icon": Icons.storage_rounded,

    "color": const Color(0xff4FACFE),

    "screen": const OfflineDataScreen(),
  },

  {
    "title": "Help & Support",

    "icon": Icons.help_rounded,

    "color": const Color(0xff10B981),

    "screen": const HelpSupportScreen(),
  },

  {
    "title": "Terms & Privacy",

    "icon": Icons.description_rounded,

    "color": const Color(0xff94A3B8),

    "screen": const TermsPrivacyScreen(),
  },
];

final List<String> taskTabs = [
  "Today",
  "Tomorrow",
  "This Week",
  "Overdue",
];


final List<Map<String, dynamic>>
highPriorityTasks = [
  {
    "title":
    "Call Vikram Singh - ABC Corp",

    "dueTime":
    "10:00 AM • 30 minutes left",

    "status":
    "Hot Lead 🔥",

    "priority":
    "High Priority",

    "attachment":
    null,
  },

  {
    "title":
    "Send proposal to Infosys",

    "dueTime":
    "2:00 PM",

    "status":
    "Warm Lead",

    "priority":
    "High Priority",

    "attachment":
    "proposal.pdf",
  },
];


final List<Map<String, dynamic>>
followUpTasks = [
  {
    "title":
    "Follow-up with Sharma Corp",

    "lastContact":
    "Last contact: 5 days ago",
  },

  {
    "title":
    "Email Tech Mahindra team",

    "lastContact":
    "Last contact: 3 days ago",
  },
];


final List<Map<String, dynamic>>
meetingTasks = [
  {
    "title":
    "Product Demo with Tech Mahindra",

    "time":
    "3:00 PM - 4:00 PM",

    "attendees":
    "Alex, Priya, Client",
  },
];

final List<Map<String, dynamic>>
notificationsList = [
  {
    "title": "New Hot Lead 🔥",
    "message":
    "Rajesh Kumar showed strong interest in Enterprise Plan.",
    "time": "2 min ago",
    "isRead": false,
    "icon": Icons.local_fire_department_rounded,
    "gradient": [
      Color(0xffF97316),
      Color(0xffEF4444),
    ],
  },

  {
    "title": "Meeting Reminder 📅",
    "message":
    "Your product demo with Tech Mahindra starts at 3 PM.",
    "time": "15 min ago",
    "isRead": false,
    "icon": Icons.calendar_month_rounded,
    "gradient": [
      Color(0xff4FACFE),
      Color(0xff00F2FE),
    ],
  },

  {
    "title": "Revenue Milestone 💰",
    "message":
    "Congratulations! You achieved ₹12L revenue this month.",
    "time": "1 hour ago",
    "isRead": true,
    "icon": Icons.payments_rounded,
    "gradient": [
      Color(0xff10B981),
      Color(0xff64FFDA),
    ],
  },

  {
    "title": "Task Completed ✅",
    "message":
    "Proposal successfully sent to Infosys team.",
    "time": "3 hours ago",
    "isRead": true,
    "icon": Icons.task_alt_rounded,
    "gradient": [
      Color(0xff9D4EDD),
      Color(0xff64FFDA),
    ],
  },

  {
    "title": "AI Insight 🤖",
    "message":
    "23 leads are predicted to convert this week.",
    "time": "Yesterday",
    "isRead": true,
    "icon": Icons.auto_awesome_rounded,
    "gradient": [
      Color(0xff64FFDA),
      Color(0xff9D4EDD),
    ],
  },
];
