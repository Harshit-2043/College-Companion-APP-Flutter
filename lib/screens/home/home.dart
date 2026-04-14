import 'package:college_management/pages/academic_calendar.dart';
import 'package:college_management/pages/courses.dart';
import 'package:college_management/pages/events.dart';
import 'package:college_management/pages/fees.dart';
import 'package:college_management/pages/result.dart';
import 'package:college_management/pages/student_profile.dart';
import 'package:college_management/services/auth.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:college_management/pages/contacts.dart';
import 'package:college_management/pages/chat.dart';
import 'package:college_management/pages/meet.dart';
import 'package:college_management/pages/spaces.dart';
import 'package:college_management/pages/mail.dart';

Future<void> launchURL(String url) async {
  final Uri uri = Uri.parse(url);
  if (!await launchUrl(uri)) {
    throw 'Could not launch $url';
  }
}

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  _HomeState createState() => _HomeState();
}

class _HomeState extends State<Home> {
  final AuthService _auth = AuthService();
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF5E1),
      appBar: AppBar(
        title: const Text(
          'Sharda University',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.w700,
            color: Colors.white,
            letterSpacing: 0.5,
          ),
        ),
        backgroundColor: const Color(0xFFD4A574),
        elevation: 0,
        centerTitle: true,
        actions: <Widget>[
          Padding(
            padding: const EdgeInsets.only(right: 8.0),
            child: Center(
              child: TextButton.icon(
                icon: const Icon(Icons.logout, color: Colors.white, size: 20),
                label: const Text(
                  'Logout',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                  ),
                ),
                onPressed: () async {
                  await _auth.signOut();
                },
              ),
            ),
          ),
        ],
      ),
      body: ListView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
        children: [
          // Header Section with Gradient
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  const Color(0xFFD4A574).withOpacity(0.1),
                  const Color(0xFFD4A574).withOpacity(0.05),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: const Color(0xFFD4A574).withOpacity(0.2),
                width: 1,
              ),
            ),
            child: Column(
              children: [
                const Text(
                  "Welcome To Sharda University",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontWeight: FontWeight.w700,
                    color: Color(0xFFD4A574),
                    fontSize: 22,
                    letterSpacing: 0.3,
                  ),
                ),
                const SizedBox(height: 16),
                ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: Image.asset(
                    "assets/welcome.png",
                    height: 180,
                    fit: BoxFit.cover,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 28),
          buildCard(context, "Student Profile", const StudentProfile()),
          buildCard(context, "Courses", const Courses()),
          buildCard(context, "Contacts", const contacts()),
          buildCard(context, "Events", const events()),
          buildCard(context, "Calendar", const Calendar()),
          buildCard(context, "Fees", FeePage()),
          buildCard(context, "Results", const Result()),
          const SizedBox(height: 20),
        ],
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          border: Border(
            top: BorderSide(
              color: const Color(0xFFD4A574).withOpacity(0.2),
              width: 1,
            ),
          ),
          color: Colors.white,
        ),
        child: BottomNavigationBar(
          backgroundColor: Colors.white,
          elevation: 0,
          type: BottomNavigationBarType.fixed,
          currentIndex: _currentIndex,
          selectedItemColor: const Color(0xFFD4A574),
          unselectedItemColor: Colors.grey[400],
          onTap: (index) {
            setState(() {
              _currentIndex = index;
            });
            Widget page;
            switch (index) {
              case 0:
                page = const MailPage();
                break;
              case 1:
                page = const ChatPage();
                break;
              case 2:
                page = const SpacesPage();
                break;
              case 3:
                page = const MeetPage();
                break;
              default:
                page = const MailPage();
            }
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => page),
            );
          },
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.mail), label: 'Mail'),
            BottomNavigationBarItem(icon: Icon(Icons.chat), label: 'Chat'),
            BottomNavigationBarItem(icon: Icon(Icons.group), label: 'Spaces'),
            BottomNavigationBarItem(
                icon: Icon(Icons.video_call), label: 'Meet'),
          ],
        ),
      ),
    );
  }

  Widget buildCard(BuildContext context, String title, Widget page) {
    final Map<String, Color> cardColors = {
      "Student Profile": const Color(0xFFE8D5B7),
      "Courses": const Color(0xFFF5E6D3),
      "Contacts": const Color(0xFFEBDCC8),
      "Events": const Color(0xFFF0E4D2),
      "Calendar": const Color(0xFFE5D7BB),
      "Fees": const Color(0xFFEDD9C3),
      "Results": const Color(0xFFF3E8D8),
    };

    final Map<String, String> cardEmojis = {
      "Student Profile": "👤",
      "Courses": "📚",
      "Contacts": "👥",
      "Events": "🎉",
      "Calendar": "📅",
      "Fees": "💳",
      "Results": "📊",
    };

    final bgColor = cardColors[title] ?? const Color(0xFFE8D5B7);
    final emoji = cardEmojis[title] ?? "";

    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: GestureDetector(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => page),
          );
        },
        child: Container(
          decoration: BoxDecoration(
            color: bgColor,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFFD4A574).withOpacity(0.15),
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
            ],
            border: Border.all(
              color: const Color(0xFFD4A574).withOpacity(0.1),
              width: 1,
            ),
          ),
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => page),
                );
              },
              borderRadius: BorderRadius.circular(16),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 18,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "$emoji $title",
                      style: const TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF333333),
                        letterSpacing: 0.2,
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: const Color(0xFFD4A574).withOpacity(0.2),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Icon(
                        Icons.arrow_forward_ios,
                        color: Color(0xFFD4A574),
                        size: 16,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
