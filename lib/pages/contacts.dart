import 'package:college_management/pages/models/userModel.dart';
import 'package:college_management/pages/userDetail.dart';
import 'package:flutter/material.dart';

class contacts extends StatefulWidget {
  const contacts({super.key});

  @override
  State<contacts> createState() => _contactsState();
}

class _contactsState extends State<contacts> {
  final List<User> user = [
    User(
        name: "Dr. Chandrashekhar Sakode",
        phoneNumber: "8767734978",
        imgUrl: "assets/chandrashekarsakode.jpg"),
    User(
        name: "Dr. Nikhil Agrawal",
        phoneNumber: "39488924838",
        imgUrl: "assets/nikhilagrawal.jpg"),
    User(
        name: "Dr. Paritosh Peshwe",
        phoneNumber: "74718974832",
        imgUrl: "assets/paritoshpeshwe.jpeg"),
    User(
        name: "Dr. Shishupal Kumar",
        phoneNumber: "641898973247",
        imgUrl: "assets/shisupalkumar.jpg"),
    User(
        name: "Dr. Vipin Kamble",
        phoneNumber: "3248878423948",
        imgUrl: "assets/vipinKamble.jpg"),
    User(
        name: "Dr. Prasad Joshi",
        phoneNumber: "374627864687",
        imgUrl: "assets/prasadjoshi.png"),
    User(
        name: "Dr. Mayur Parate",
        phoneNumber: "34267768327",
        imgUrl: "assets/mayurparate.jpg"),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: const Color(0xFFFFF5E1),
        appBar: AppBar(
          backgroundColor: const Color(0xFFD4A574),
          title: const Text(
            "👥 CONTACTS",
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.w700,
              color: Colors.white,
              letterSpacing: 0.5,
            ),
          ),
          centerTitle: true,
          elevation: 0,
        ),
        body: ListView(children: <Widget>[
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 16, 12, 16),
            child: Row(
              children: [
                Expanded(
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(
                          color: const Color(0xFFD4A574).withOpacity(0.1),
                          blurRadius: 8,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: const TextField(
                      decoration: InputDecoration(
                        border: InputBorder.none,
                        hintText: "Search faculty...",
                        hintStyle: TextStyle(fontWeight: FontWeight.normal),
                        prefixIcon:
                            Icon(Icons.search, color: Color(0xFFD4A574)),
                        contentPadding: EdgeInsets.symmetric(vertical: 12.0),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: const Color(0xFFD4A574),
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFFD4A574).withOpacity(0.2),
                        blurRadius: 8,
                      ),
                    ],
                  ),
                  child: const Icon(Icons.add, color: Colors.white, size: 24),
                ),
              ],
            ),
          ),
          Column(
            children: user.map((user) {
              return ContactCard(user: user);
            }).toList(),
          )
        ]));
  }
}

class ContactCard extends StatelessWidget {
  final User user;
  const ContactCard({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    final contactColors = [
      const Color(0xFFE8D5B7),
      const Color(0xFFF5E6D3),
      const Color(0xFFEBDCC8),
      const Color(0xFFF0E4D2),
      const Color(0xFFE5D7BB),
      const Color(0xFFEDD9C3),
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 6.0),
      child: Container(
        decoration: BoxDecoration(
          color: contactColors
                  .asMap()
                  .containsKey(user.name.length % contactColors.length)
              ? contactColors[user.name.length % contactColors.length]
              : contactColors[0],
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
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => UserDetails(user: user),
              ),
            );
          },
          child: Padding(
            padding: const EdgeInsets.all(12.0),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(3),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFFD4A574).withOpacity(0.3),
                        blurRadius: 8,
                      ),
                    ],
                  ),
                  child: CircleAvatar(
                    radius: 30,
                    backgroundColor: const Color(0xFFD4A574).withOpacity(0.1),
                    backgroundImage: AssetImage(user.imgUrl),
                    onBackgroundImageError: (exception, stackTrace) {},
                    child: Icon(
                      Icons.person,
                      color: const Color(0xFFD4A574),
                      size: 30,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        user.name,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF3E2723),
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        user.phoneNumber,
                        style: TextStyle(
                          fontSize: 13,
                          color: const Color(0xFF3E2723).withOpacity(0.6),
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                Column(
                  children: [
                    _contactActionIcon(Icons.call, () {}),
                    const SizedBox(height: 8),
                    _contactActionIcon(Icons.message, () {}),
                    const SizedBox(height: 8),
                    _contactActionIcon(Icons.video_call, () {}),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _contactActionIcon(IconData icon, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: const Color(0xFFD4A574).withOpacity(0.15),
          shape: BoxShape.circle,
        ),
        child: Icon(
          icon,
          color: const Color(0xFFD4A574),
          size: 18,
        ),
      ),
    );
  }
}
