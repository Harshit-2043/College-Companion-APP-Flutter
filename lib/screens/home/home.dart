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

Future<void> launchURL(String url) async {
  final Uri uri = Uri.parse(url);
  if (!await launchUrl(uri)) {
    throw 'Could not launch $url';
  }
}

class Home extends StatelessWidget {
  final AuthService _auth = AuthService();

  Home({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 222, 238, 250),
      appBar: AppBar(
        title: const Text('IIIT Nagpur'),
        backgroundColor: Colors.blue,
        elevation: 0.0,
        actions: <Widget>[
          TextButton.icon(
            icon: const Icon(Icons.logout, color: Colors.white),
            label: const Text('Logout',
                style: TextStyle(color: Colors.white)),
            onPressed: () async {
              await _auth.signOut();
            },
          ),
        ],
      ),
      body: ListView(
        children: [
          Container(
            width: double.infinity,
            padding:
                const EdgeInsets.symmetric(horizontal: 30, vertical: 30),
            child: Column(
              children: [
                const Text(
                  "Welcome To IIIT Nagpur",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.blue,
                    fontSize: 24,
                  ),
                ),
                const SizedBox(height: 20),
                Image.asset("assets/welcome.png"),
              ],
            ),
          ),

          buildCard(context, "Student Profile", StudentProfile()),
          buildCard(context, "Courses", Courses()),
          buildCard(context, "Contacts", contacts()),
          buildCard(context, "Events", events()),
          buildCard(context, "Calendar", Calendar()),
          buildCard(context, "Fees", FeePage()),
          buildCard(context, "Results", Result()),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        items: const [
          BottomNavigationBarItem(
              icon: Icon(Icons.mail), label: 'Mail'),
          BottomNavigationBarItem(
              icon: Icon(Icons.chat), label: 'Chat'),
          BottomNavigationBarItem(
              icon: Icon(Icons.group), label: 'Spaces'),
          BottomNavigationBarItem(
              icon: Icon(Icons.video_call), label: 'Meet'),
        ],
      ),
    );
  }

  Widget buildCard(BuildContext context, String title, Widget page) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => page),
        );
      },
      child: Card(
        color: Colors.blue,
        child: ListTile(
          leading: const Icon(Icons.arrow_forward, color: Colors.white),
          title:
              Text(title, style: const TextStyle(color: Colors.white)),
        ),
      ),
    );
  }
}