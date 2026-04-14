import 'package:flutter/material.dart';

class Courses extends StatefulWidget {
  const Courses({super.key});

  @override
  State<Courses> createState() => _CoursesState();
}

class _CoursesState extends State<Courses> {
  var date = [
    '20/02/2023',
    '15/03/2023',
    '13/04/2023',
    '14/05/2023',
    '25/06/2023',
    '05/07/2023'
  ];
  var event_name = [
    'IT workshop 2: Dr. Shishupal Kumar',
    'Control Systems: Dr. Chandrashekhar Sakode',
    'Electromagnetics: Dr. Paritosh Peshwe',
    'Hardware Description Language: Dr. Vipin M. Kamble',
    'Computer Architecture and Organization: Dr. Mayur R. Parate',
    'Digital Signal Processing: Dr. Nikhil Agrawal'
  ];
  var description = [
    'It will enhance the skills of students',
    'A control system is a set of mechanical or electronic devices that regulates other devices or systems by way of control loops. Typically, control systems are computerized. Control systems are a central part of industry and of automation.',
    'Electromagnetic theory is a core course in Electrical Engineering curriculum. The course covers static and dynamic electric and magnetic fields and their interaction. Major topics include Electromagnetic Waves, Transmission Lines, Waveguides, and Antenna fundamentals.',
    'Hardware Description Languages for Logic Design enables students to design circuits using VHDL and Verilog, the most widespread design methods for FPGA Design. It uses natural learning processes to make learning the languages easy.',
    'Introduces Machine Architecture with coverage of digital logic, machine level data and instruction representation, ALU design, and organization of the processor datapath and control. Examines performance analysis, memory system hierarchy, pipelining, and communication. ',
    'The course covers theory and methods for digital signal processing including basic principles governing the analysis and design of discrete-time systems as signal processing devices. Review of discrete-time linear, time-invariant systems, Fourier transforms and z-transforms.'
  ];
  var images = [
    'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSkGrGhipa5X3OpuUZ9r1Ni44xV2y8N4w64CA&usqp=CAU',
    "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQRYGAK_eEcgAUO6kVC8vktiSu9pTe_ciSBsQ&usqp=CAU",
    'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTISL8V8GgYtfZHacUypm7Md0xISgYSrLKc5A&usqp=CAU',
    'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcT2yR155gKLtDW39MLFFnmrhTsvxRaSqKOXcw&usqp=CAU',
    'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQIRbpdWK0UtD9uwRHwwiCPMevA7XGuFV3vZg&usqp=CAU',
    'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQWMjcZbTsdIqR9tAKpcxJD7kwr7dgB94SDlQ&usqp=CAU'
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF5E1),
      appBar: AppBar(
        title: const Text(
          "📚 COURSES",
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
      ),
      body: Column(children: <Widget>[
        Padding(
          padding: const EdgeInsets.all(12.0),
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
                hintText: 'Search courses...',
                icon: Padding(
                  padding: EdgeInsets.only(left: 12.0),
                  child: Icon(Icons.search, color: Color(0xFFD4A574)),
                ),
                border: InputBorder.none,
                contentPadding: EdgeInsets.symmetric(vertical: 12.0),
              ),
            ),
          ),
        ),
        Expanded(
            child: ListView.builder(
          itemCount: event_name.length,
          padding: const EdgeInsets.all(8.0),
          itemBuilder: (BuildContext context, int index) {
            final courseColors = [
              const Color(0xFFE8D5B7),
              const Color(0xFFF5E6D3),
              const Color(0xFFEBDCC8),
              const Color(0xFFF0E4D2),
              const Color(0xFFE5D7BB),
              const Color(0xFFEDD9C3),
            ];
            final courseEmojis = ['💻', '⚙️', '⚡', '🔧', '🖥️', '📊'];

            return Padding(
              padding: const EdgeInsets.only(bottom: 12.0),
              child: Container(
                decoration: BoxDecoration(
                  color: courseColors[index % courseColors.length],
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
                  onTap: () {},
                  child: Padding(
                    padding: const EdgeInsets.all(14.0),
                    child: Column(
                      children: [
                        Row(
                          children: <Widget>[
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 10,
                                      vertical: 6,
                                    ),
                                    decoration: BoxDecoration(
                                      color: const Color(0xFFD4A574)
                                          .withOpacity(0.2),
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    child: Text(
                                      date[index],
                                      style: const TextStyle(
                                        fontWeight: FontWeight.w600,
                                        color: Color(0xFFD4A574),
                                        fontSize: 12,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 10),
                                  Row(
                                    children: [
                                      Text(
                                        courseEmojis[index],
                                        style: const TextStyle(
                                          fontSize: 20,
                                        ),
                                      ),
                                      const SizedBox(width: 8),
                                      Expanded(
                                        child: Text(
                                          event_name[index],
                                          style: const TextStyle(
                                            fontSize: 18,
                                            fontWeight: FontWeight.w700,
                                            color: Color(0xFF3E2723),
                                            height: 1.3,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 8),
                                  Text(
                                    description[index],
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                      color: const Color(0xFF3E2723)
                                          .withOpacity(0.6),
                                      fontSize: 13,
                                      height: 1.4,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 12),
                            Container(
                              width: 100,
                              height: 100,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(12),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withOpacity(0.1),
                                    blurRadius: 8,
                                    offset: const Offset(0, 2),
                                  ),
                                ],
                              ),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(12),
                                child: Image.network(
                                  images[index],
                                  fit: BoxFit.cover,
                                  errorBuilder: (context, error, stackTrace) {
                                    return Container(
                                      color: const Color(0xFFD4A574)
                                          .withOpacity(0.2),
                                      child: const Icon(
                                        Icons.image_not_supported,
                                        color: Color(0xFFD4A574),
                                      ),
                                    );
                                  },
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Container(
                          height: 1,
                          color: const Color(0xFFD4A574).withOpacity(0.15),
                        ),
                        const SizedBox(height: 10),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            _courseActionButton(
                              icon: Icons.bookmark_outline,
                              label: 'Save',
                              onTap: () {},
                            ),
                            _courseActionButton(
                              icon: Icons.share_outlined,
                              label: 'Share',
                              onTap: () {},
                            ),
                            _courseActionButton(
                              icon: Icons.open_in_browser,
                              label: 'View',
                              onTap: () {},
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        )
            // : new Center(
            //     child: new Column(
            //       mainAxisAlignment: MainAxisAlignment.center,
            //       children: [
            //         new Icon(Icons.chrome_reader_mode,
            //             color: Colors.grey, size: 60.0),
            //         new Text(
            //           "No articles saved",
            //           style: new TextStyle(
            //               fontSize: 24.0, color: Colors.grey),
            //         ),
            //       ],
            //     ),
            //   ),
            )
      ]),
    );
  }

  Widget _courseActionButton({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: const Color(0xFFD4A574).withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(
              icon,
              color: const Color(0xFFD4A574),
              size: 20,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: const TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w600,
              color: Color(0xFFD4A574),
            ),
          ),
        ],
      ),
    );
  }
}
