import 'dart:html' as html; // Web specific

import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart'; // kIsWeb check
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';

void main() {
  runApp(const BwPortfolioApp());
}

class BwPortfolioApp extends StatelessWidget {
  const BwPortfolioApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "JAY SARDHARA'S PORTFOLIO",
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: Colors.black,
        textTheme: GoogleFonts.spaceGroteskTextTheme(
          Theme.of(context).textTheme,
        ).apply(bodyColor: Colors.white, displayColor: Colors.white),
      ),
      home: const MouseHomePage(),
    );
  }
}

class MouseHomePage extends StatefulWidget {
  const MouseHomePage({super.key});

  @override
  State<MouseHomePage> createState() => _MouseHomePageState();
}

class _MouseHomePageState extends State<MouseHomePage> {
  Offset _mousePos = Offset.zero;

  // Keys for scrolling
  final GlobalKey _homeKey = GlobalKey();
  final GlobalKey _skillsKey = GlobalKey();
  final GlobalKey _servicesKey = GlobalKey();
  final GlobalKey _experienceKey = GlobalKey();
  final GlobalKey _workKey = GlobalKey();
  final GlobalKey _contactKey = GlobalKey();

  // State Variables
  int _selectedSkillIndex = 0;
  bool _showAllProjects = false;

  // --- DATA SECTIONS ---

  final List<Map<String, String>> myExperience = [
    {
      "year": "2024 - Present",
      "role": "Senior Flutter Developer",
      "company": "Fablead Developers Technolab",
      "desc":
          "Leading a team of developers, building scalable apps using Clean Architecture.",
    },
    {
      "year": "2022 - 2024",
      "role": "Mobile App Developer",
      "company": "Fablead Developers Technolab",
      "desc":
          "Developed 10+ mobile applications for startups, focusing on UI/UX and Firebase integration.",
    },
    {
      "year": "2021 - 2022",
      "role": "Junior Developer",
      "company": "Fablead Developers Technolab",
      "desc":
          "Started journey with Flutter, worked on bug fixing and API integration.",
    },
  ];

  final List<Map<String, dynamic>> myServices = [
    {
      "title": "Mobile App Dev",
      "icon": Icons.phone_android,
      "desc": "Building high-quality iOS & Android apps.",
    },
    {
      "title": "Web Development",
      "icon": Icons.web,
      "desc": "Responsive web applications using Flutter Web.",
    },
    {
      "title": "UI/UX Design",
      "icon": Icons.design_services,
      "desc":
          "Converting Figma, Photoshop or any designs into pixel-perfect code.",
    },
    {
      "title": "Backend Integration",
      "icon": Icons.cloud_sync,
      "desc": "Seamless integration with Firebase & APIs.",
    },
  ];

  final List<Map<String, String>> mySkills = [
    {
      "name": "Flutter",
      "detail":
          "Expert in building high-performance, cross-platform mobile and web applications using Flutter framework with complex UI animations.",
    },
    {
      "name": "Dart",
      "detail":
          "Deep understanding of Dart language concepts including asynchronous programming, null safety, and object-oriented principles.",
    },
    {
      "name": "Firebase",
      "detail":
          "Proficient in Firestore, Realtime Database, Cloud Functions, Authentication, and Push Notifications setup.",
    },
    {
      "name": "GetX / Hive",
      "detail":
          "Strong command over state management solutions like GetX for simple apps and Hive for complex enterprise applications.",
    },
    {
      "name": "Git & GitHub",
      "detail":
          "Proficient in version control, branching strategies, pull requests, and resolving merge conflicts in team environments.",
    },
    {
      "name": "Google Maps",
      "detail":
          "Experience integrating Google Maps API, custom markers, polyline tracking, and location-based services.",
    },
    {
      "name": "Payment Gateways",
      "detail":
          "Implemented secure payment processing using Stripe, Razorpay, and other local payment gateway providers.",
    },
    {
      "name": "Figma / Photoshop",
      "detail":
          "Designed high-fidelity user interfaces, wireframes, and interactive prototypes to visualize application flow and user experience.",
    },
  ];

  final List<Map<String, String>> myProjects = [
    {
      "number": "01",
      "title": "Bellissemo App",
      "desc":
          "A comprehensive e-commerce platform featuring dynamic product catalogs and multi-product views. Includes seamless selling capabilities and secure payment gateway integration.",
      "image":
          "https://raw.githubusercontent.com/jaysardhara34/onlinepics/refs/heads/main/bsmapp.png",
    },
    {
      "number": "02",
      "title": "The Advice Center",
      "desc":
          "A specialized CRM solution with deep Zoho integration. tailored for advisory services. Features custom subscription management and precise tracking for monthly advice timing.",
      "image":
          "https://raw.githubusercontent.com/jaysardhara34/onlinepics/refs/heads/main/crm.png",
    },
    {
      "number": "03",
      "title": "E-Bike App",
      "desc":
          "An end-to-end electric bike rental platform built from scratch. Features real-time availability tracking, payment integration, and smart geofencing for custom ride and parking zones.",
      "image":
          "https://raw.githubusercontent.com/jaysardhara34/onlinepics/refs/heads/main/E-bike.png",
    },
    {
      "number": "04",
      "title": "Nova Blaze",
      "desc":
          "An advanced fitness tracking application integrated with Google Maps. Offers real-time run monitoring, accurate calorie counting, and precision pace analysis.",
      "image":
          "https://raw.githubusercontent.com/jaysardhara34/onlinepics/refs/heads/main/nova.png",
    },
    {
      "number": "05",
      "title": "Tedungal App",
      "desc":
          "A curated lifestyle service marketplace. Allows users to easily book home and personal services, ranging from beauty treatments to AC maintenance and room service.",
      "image":
          "https://raw.githubusercontent.com/jaysardhara34/onlinepics/refs/heads/main/tedungal.png",
    },
    {
      "number": "06",
      "title": "Art Gallery App",
      "desc":
          "A digital hub for art enthusiasts to discover gallery events and competitions. Features interactive location mapping for venues and a seamless RSVP management system.",
      "image":
          "https://raw.githubusercontent.com/jaysardhara34/onlinepics/refs/heads/main/art.png",
    },
  ];

  void _scrollToSection(GlobalKey key) {
    Scrollable.ensureVisible(
      key.currentContext!,
      duration: const Duration(seconds: 1),
      curve: Curves.easeInOut,
    );
  }

  Future<void> openLink(String urlStr) async {
    if (urlStr.isEmpty) return;
    final url = Uri.parse(urlStr);
    if (kIsWeb) {
      html.window.open(url.toString(), "_blank");
    } else {
      if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
        throw Exception("Could not launch $url");
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final isMobile = width < 800;
    const showEffects = true;

    // Logic for View All
    final visibleProjects = _showAllProjects
        ? myProjects
        : myProjects.take(3).toList();

    return Scaffold(
      backgroundColor: Colors.black,
      body: MouseRegion(
        onHover: (event) {
          setState(() {
            _mousePos = event.position;
          });
        },
        child: GestureDetector(
          onPanUpdate: (details) {
            setState(() {
              _mousePos = details.globalPosition;
            });
          },
          onTapDown: (details) {
            setState(() {
              _mousePos = details.globalPosition;
            });
          },
          child: Stack(
            children: [
              // 1. Background Spotlight
              if (showEffects)
                Container(
                  decoration: BoxDecoration(
                    gradient: RadialGradient(
                      center: Alignment(
                        (_mousePos.dx / width) * 2 - 1,
                        (_mousePos.dy / MediaQuery.of(context).size.height) *
                                2 -
                            1,
                      ),
                      radius: 0.8,
                      colors: [Colors.white.withOpacity(0.15), Colors.black],
                      stops: const [0.0, 1.0],
                    ),
                  ),
                ),

              // 2. Main Layout
              Column(
                children: [
                  // --- FIXED HEADER ---
                  Container(
                    width: double.infinity,
                    color: Colors.black.withOpacity(0.9),
                    padding: EdgeInsets.symmetric(
                      horizontal: isMobile ? 20 : 50,
                      vertical: 20,
                    ),
                    child: _buildHeader(isMobile),
                  ),

                  // --- SCROLLABLE CONTENT ---
                  Expanded(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.only(top: 50),
                      child: Column(
                        children: [
                          Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: isMobile ? 20 : 50,
                            ),
                            constraints: const BoxConstraints(maxWidth: 1000),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                // Intro Section
                                Container(
                                  key: _homeKey,
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        "HELLO, I AM",
                                        style: TextStyle(
                                          color: Colors.grey[600],
                                          letterSpacing: 2,
                                          fontSize: isMobile ? 14 : 16,
                                        ),
                                      ),
                                      const SizedBox(height: 10),
                                      Text(
                                        "JAY\nSARDHARA",
                                        style: TextStyle(
                                          fontSize: isMobile ? 40 : 90,
                                          fontWeight: FontWeight.w900,
                                          height: 0.9,
                                          letterSpacing: -2,
                                        ),
                                      ),
                                      const SizedBox(height: 10),
                                      Text(
                                        "FLUTTER DEVELOPER",
                                        style: TextStyle(
                                          fontSize: isMobile ? 30 : 70,
                                          fontWeight: FontWeight.w900,
                                          height: 0.9,
                                          letterSpacing: -2,
                                          color: Colors.grey[800],
                                        ),
                                      ),
                                      const SizedBox(height: 40),
                                      Text(
                                        "I build high-performance, cross-platform apps and websites using Flutter. With a strong foundation in Figma and Photoshop, I bridge the gap between design and development to deliver pixel-perfect user experiences.\n\nCheck out my latest work below.",
                                        textAlign: TextAlign.center,
                                        style: TextStyle(
                                          fontSize: isMobile ? 16 : 18,
                                          color: Colors.grey,
                                          height: 1.5,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),

                                const SizedBox(height: 80),

                                // Statistics
                                Wrap(
                                  spacing: 40,
                                  runSpacing: 20,
                                  children: [
                                    _buildStatItem("3.5+", "YEARS EXP."),
                                    _buildStatItem("20+", "PROJECTS DONE"),
                                    _buildStatItem("15+", "HAPPY CLIENTS"),
                                  ],
                                ),

                                const SizedBox(height: 100),

                                // --- SKILLS SECTION ---
                                Container(
                                  key: _skillsKey,
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      const Divider(color: Colors.white24),
                                      const SizedBox(height: 50),
                                      Text(
                                        "MY EXPERTISE / TECH STACK",
                                        style: TextStyle(
                                          fontSize: isMobile ? 12 : 14,
                                          letterSpacing: 2,
                                          color: Colors.white,
                                        ),
                                      ),
                                      const SizedBox(height: 30),
                                      Wrap(
                                        spacing: 15,
                                        runSpacing: 15,
                                        children: List.generate(
                                          mySkills.length,
                                          (index) {
                                            return _buildInteractiveSkillItem(
                                              index,
                                            );
                                          },
                                        ),
                                      ),
                                      const SizedBox(height: 30),
                                      AnimatedSwitcher(
                                        duration: const Duration(
                                          milliseconds: 300,
                                        ),
                                        child: Container(
                                          key: ValueKey<int>(
                                            _selectedSkillIndex,
                                          ),
                                          width: double.infinity,
                                          padding: const EdgeInsets.all(25),
                                          decoration: BoxDecoration(
                                            border: Border.all(
                                              color: Colors.white,
                                              width: 1,
                                            ),
                                            borderRadius: BorderRadius.circular(
                                              15,
                                            ),
                                            color: Colors.white.withOpacity(
                                              0.05,
                                            ),
                                          ),
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                mySkills[_selectedSkillIndex]['name']!,
                                                style: const TextStyle(
                                                  fontSize: 22,
                                                  fontWeight: FontWeight.bold,
                                                  color: Colors.white,
                                                ),
                                              ),
                                              const SizedBox(height: 10),
                                              Text(
                                                mySkills[_selectedSkillIndex]['detail']!,
                                                style: const TextStyle(
                                                  fontSize: 16,
                                                  color: Colors.white70,
                                                  height: 1.5,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),

                                const SizedBox(height: 100),

                                // --- SERVICES SECTION ---
                                Container(
                                  key: _servicesKey,
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      const Divider(color: Colors.white24),
                                      const SizedBox(height: 50),
                                      Text(
                                        "WHAT I OFFER",
                                        style: TextStyle(
                                          fontSize: isMobile ? 12 : 14,
                                          letterSpacing: 2,
                                          color: Colors.white,
                                        ),
                                      ),
                                      const SizedBox(height: 30),
                                      GridView.builder(
                                        shrinkWrap: true,
                                        physics:
                                            const NeverScrollableScrollPhysics(),
                                        gridDelegate:
                                            SliverGridDelegateWithFixedCrossAxisCount(
                                              crossAxisCount: isMobile ? 1 : 2,
                                              crossAxisSpacing: 20,
                                              mainAxisSpacing: 20,
                                              childAspectRatio: isMobile
                                                  ? 1.5
                                                  : 1.8,
                                            ),
                                        itemCount: myServices.length,
                                        itemBuilder: (context, index) =>
                                            ServiceCard(
                                              title: myServices[index]['title'],
                                              desc: myServices[index]['desc'],
                                              icon: myServices[index]['icon'],
                                            ),
                                      ),
                                    ],
                                  ),
                                ),

                                const SizedBox(height: 100),

                                // --- EXPERIENCE SECTION ---
                                Container(
                                  key: _experienceKey,
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      const Divider(color: Colors.white24),
                                      const SizedBox(height: 50),
                                      Text(
                                        "MY EXPERIENCE",
                                        style: TextStyle(
                                          fontSize: isMobile ? 12 : 14,
                                          letterSpacing: 2,
                                          color: Colors.white,
                                        ),
                                      ),
                                      const SizedBox(height: 30),
                                      ...myExperience.map((exp) {
                                        return ExperienceCard(
                                          year: exp['year']!,
                                          role: exp['role']!,
                                          company: exp['company']!,
                                          desc: exp['desc']!,
                                        );
                                      }).toList(),
                                    ],
                                  ),
                                ),

                                const SizedBox(height: 100),

                                // --- WORK / PROJECTS SECTION ---
                                Container(
                                  key: _workKey,
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      const Divider(color: Colors.white24),
                                      const SizedBox(height: 50),
                                      Text(
                                        "MY RECENT WORK",
                                        style: TextStyle(
                                          fontSize: isMobile ? 12 : 14,
                                          letterSpacing: 2,
                                          color: Colors.white,
                                        ),
                                      ),
                                      const SizedBox(height: 50),
                                    ],
                                  ),
                                ),

                                // Projects Loop
                                ...visibleProjects.map((project) {
                                  return Padding(
                                    padding: const EdgeInsets.only(bottom: 80),
                                    child: _buildProjectItem(isMobile, project),
                                  );
                                }).toList(),

                                // View All Button
                                Center(
                                  child: OutlinedButton(
                                    onPressed: () {
                                      setState(() {
                                        _showAllProjects = !_showAllProjects;
                                      });
                                    },
                                    style: OutlinedButton.styleFrom(
                                      side: const BorderSide(
                                        color: Colors.white,
                                      ),
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 40,
                                        vertical: 20,
                                      ),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(50),
                                      ),
                                    ),
                                    child: Text(
                                      _showAllProjects
                                          ? "SHOW LESS"
                                          : "VIEW ALL PROJECTS",
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold,
                                        letterSpacing: 1,
                                      ),
                                    ),
                                  ),
                                ),

                                const SizedBox(height: 80),
                              ],
                            ),
                          ),

                          const SizedBox(height: 50),

                          // --- FOOTER / CONTACT ---
                          Container(
                            key: _contactKey,
                            width: double.infinity,
                            color: const Color(0xFF0A0A0A),
                            child: Column(
                              children: [
                                Container(height: 1, color: Colors.white24),
                                Padding(
                                  padding: EdgeInsets.symmetric(
                                    vertical: 80,
                                    horizontal: isMobile ? 20 : 50,
                                  ),
                                  child: Column(
                                    children: [
                                      const Text(
                                        "Have an idea?",
                                        style: TextStyle(
                                          fontSize: 16,
                                          color: Colors.grey,
                                          letterSpacing: 1,
                                        ),
                                      ),
                                      const SizedBox(height: 15),
                                      Text(
                                        "LET'S CONNECT.",
                                        textAlign: TextAlign.center,
                                        style: TextStyle(
                                          fontSize: isMobile ? 36 : 64,
                                          fontWeight: FontWeight.w900,
                                          color: Colors.white,
                                          letterSpacing: -1,
                                        ),
                                      ),
                                      const SizedBox(height: 40),

                                      // --- FIXED BUTTONS LAYOUT ---
                                      // Uses Column for mobile to prevent overflow, Row for desktop
                                      isMobile
                                          ? Column(
                                              children: [
                                                ElevatedButton(
                                                  onPressed: () => openLink(
                                                    "tel:+917041648493",
                                                  ),
                                                  style: ElevatedButton.styleFrom(
                                                    backgroundColor:
                                                        Colors.white,
                                                    foregroundColor:
                                                        Colors.black,
                                                    padding:
                                                        const EdgeInsets.symmetric(
                                                          horizontal: 30,
                                                          vertical: 20,
                                                        ),
                                                    shape: RoundedRectangleBorder(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                            50,
                                                          ),
                                                    ),
                                                  ),
                                                  child: const Text(
                                                    "Call Me",
                                                    style: TextStyle(
                                                      fontSize: 18,
                                                      fontWeight:
                                                          FontWeight.bold,
                                                    ),
                                                  ),
                                                ),
                                                const SizedBox(height: 20),
                                                ElevatedButton(
                                                  onPressed: () => openLink(
                                                    "mailto:jack.sardhara01@gmail.com",
                                                  ),
                                                  style: ElevatedButton.styleFrom(
                                                    backgroundColor:
                                                        Colors.white,
                                                    foregroundColor:
                                                        Colors.black,
                                                    padding:
                                                        const EdgeInsets.symmetric(
                                                          horizontal: 30,
                                                          vertical: 20,
                                                        ),
                                                    shape: RoundedRectangleBorder(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                            50,
                                                          ),
                                                    ),
                                                  ),
                                                  child: const FittedBox(
                                                    fit: BoxFit.scaleDown,
                                                    child: Text(
                                                      "jack.sardhara01@gmail.com",
                                                      style: TextStyle(
                                                        fontSize: 18,
                                                        fontWeight:
                                                            FontWeight.bold,
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            )
                                          : Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.center,
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.center,
                                              children: [
                                                ElevatedButton(
                                                  onPressed: () => openLink(
                                                    "tel:+917041648493",
                                                  ),
                                                  style: ElevatedButton.styleFrom(
                                                    backgroundColor:
                                                        Colors.white,
                                                    foregroundColor:
                                                        Colors.black,
                                                    padding:
                                                        const EdgeInsets.symmetric(
                                                          horizontal: 40,
                                                          vertical: 22,
                                                        ),
                                                    shape: RoundedRectangleBorder(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                            50,
                                                          ),
                                                    ),
                                                  ),
                                                  child: const Text(
                                                    "Call me ",
                                                    style: TextStyle(
                                                      fontSize: 18,
                                                      fontWeight:
                                                          FontWeight.bold,
                                                    ),
                                                  ),
                                                ),
                                                const SizedBox(width: 20),
                                                ElevatedButton(
                                                  onPressed: () => openLink(
                                                    "mailto:jack.sardhara01@gmail.com",
                                                  ),
                                                  style: ElevatedButton.styleFrom(
                                                    backgroundColor:
                                                        Colors.white,
                                                    foregroundColor:
                                                        Colors.black,
                                                    padding:
                                                        const EdgeInsets.symmetric(
                                                          horizontal: 40,
                                                          vertical: 22,
                                                        ),
                                                    shape: RoundedRectangleBorder(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                            50,
                                                          ),
                                                    ),
                                                  ),
                                                  child: const Text(
                                                    "jack.sardhara01@gmail.com",
                                                    style: TextStyle(
                                                      fontSize: 18,
                                                      fontWeight:
                                                          FontWeight.bold,
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),

                                      const SizedBox(height: 60),
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          _buildCircularSocialIcon(
                                            Icons.code,
                                            "https://github.com/jaysardhara34",
                                          ),
                                          const SizedBox(width: 20),
                                          _buildCircularSocialIcon(
                                            CupertinoIcons.chat_bubble_text,
                                            "https://wa.me/917041648493", // Opens WhatsApp directly to this number
                                          ),
                                          const SizedBox(width: 20),
                                          _buildCircularSocialIcon(
                                            Icons.link,
                                            "https://www.linkedin.com/in/jay-sardhara-161804252",
                                          ),
                                        ],
                                      ),
                                      const SizedBox(height: 60),
                                      const Divider(color: Colors.white10),
                                      const SizedBox(height: 30),
                                      Text(
                                        "© 2025 Jay Sardhara. All Rights Reserved.",
                                        style: TextStyle(
                                          fontSize: 12,
                                          color: Colors.grey[700],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),

              // 3. Mouse Pointer
              if (showEffects)
                Positioned(
                  left: _mousePos.dx - 20,
                  top: _mousePos.dy - 20,
                  child: IgnorePointer(
                    child: Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white, width: 2),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.white.withOpacity(0.3),
                            blurRadius: 20,
                            spreadRadius: 2,
                          ),
                        ],
                      ),
                      child: Center(
                        child: Container(
                          width: 5,
                          height: 5,
                          decoration: const BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  // --- Helper Widgets ---

  Widget _buildCircularSocialIcon(IconData icon, String url) {
    return InkWell(
      onTap: () => openLink(url),
      borderRadius: BorderRadius.circular(50),
      child: Container(
        width: 50,
        height: 50,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: Colors.white24),
          color: Colors.white.withOpacity(0.05),
        ),
        child: Icon(icon, color: Colors.white, size: 20),
      ),
    );
  }

  Widget _buildHeader(bool isMobile) {
    List<Widget> navLinks = [
      _navLink("Home", () => _scrollToSection(_homeKey)),
      _navLink("Skills", () => _scrollToSection(_skillsKey)),
      _navLink("Services", () => _scrollToSection(_servicesKey)),
      _navLink("Experience", () => _scrollToSection(_experienceKey)),
      _navLink("Work", () => _scrollToSection(_workKey)),
      _navLink("Contact", () => _scrollToSection(_contactKey)),
    ];

    if (isMobile) {
      return Column(
        children: [
          const Text(
            "JS.",
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
          ),
          const SizedBox(height: 20),
          Wrap(
            spacing: 15,
            runSpacing: 10,
            alignment: WrapAlignment.center,
            children: navLinks,
          ),
        ],
      );
    } else {
      return Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Text(
            "JS.",
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
          ),
          Row(
            children: navLinks
                .map(
                  (e) => Padding(
                    padding: const EdgeInsets.only(left: 20),
                    child: e,
                  ),
                )
                .toList(),
          ),
        ],
      );
    }
  }

  Widget _navLink(String text, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 5),
        child: Text(
          text,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 16,
            color: Colors.white,
          ),
        ),
      ),
    );
  }

  Widget _buildInteractiveSkillItem(int index) {
    final bool isSelected = _selectedSkillIndex == index;
    final String name = mySkills[index]['name']!;

    return InkWell(
      onTap: () {
        setState(() {
          _selectedSkillIndex = index;
        });
      },
      borderRadius: BorderRadius.circular(50),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        decoration: BoxDecoration(
          border: Border.all(
            color: isSelected ? Colors.white : Colors.white24,
            width: isSelected ? 2 : 1,
          ),
          borderRadius: BorderRadius.circular(50),
          color: isSelected ? Colors.white : Colors.white.withOpacity(0.05),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: Colors.white.withOpacity(0.3),
                    blurRadius: 10,
                    spreadRadius: 1,
                  ),
                ]
              : [],
        ),
        child: Text(
          name,
          style: TextStyle(
            color: isSelected ? Colors.black : Colors.white,
            fontSize: 14,
            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
          ),
        ),
      ),
    );
  }

  Widget _buildStatItem(String count, String label) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          count,
          style: const TextStyle(
            fontSize: 40,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        Text(
          label,
          style: const TextStyle(
            fontSize: 14,
            color: Colors.grey,
            letterSpacing: 1.5,
          ),
        ),
      ],
    );
  }

  Widget _buildProjectItem(bool isMobile, Map<String, String> project) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: double.infinity,
          height: isMobile ? 200 : 400,
          decoration: BoxDecoration(
            color: Colors.grey[900],
            image: DecorationImage(
              image: NetworkImage(project['image']!),
              fit: BoxFit.contain,
            ),
            border: Border.all(color: Colors.white24),
            borderRadius: BorderRadius.circular(isMobile ? 10 : 0),
          ),
        ),
        const SizedBox(height: 20),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            isMobile
                ? Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: _buildProjectContent(isMobile, project),
                  )
                : Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: _buildProjectContent(isMobile, project),
                  ),
          ],
        ),
      ],
    );
  }

  List<Widget> _buildProjectContent(
    bool isMobile,
    Map<String, String> project,
  ) {
    if (isMobile) {
      return [
        Text(
          project['number']!,
          style: const TextStyle(fontSize: 16, color: Colors.white),
        ),
        const SizedBox(height: 5),
        Text(
          project['title']!,
          style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 10),
        Text(
          project['desc']!,
          style: const TextStyle(fontSize: 14, color: Colors.grey),
        ),
      ];
    } else {
      return [
        Text(
          project['number']!,
          style: const TextStyle(fontSize: 20, color: Colors.grey),
        ),
        const SizedBox(width: 20),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                project['title']!,
                style: const TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                project['desc']!,
                style: const TextStyle(fontSize: 16, color: Colors.grey),
              ),
            ],
          ),
        ),
      ];
    }
  }
}

// --- NEW CLASSES ---

class ServiceCard extends StatefulWidget {
  final String title;
  final String desc;
  final IconData icon;

  const ServiceCard({
    super.key,
    required this.title,
    required this.desc,
    required this.icon,
  });

  @override
  State<ServiceCard> createState() => _ServiceCardState();
}

class _ServiceCardState extends State<ServiceCard> {
  bool isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => isHovered = true),
      onExit: (_) => setState(() => isHovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.all(30),
        decoration: BoxDecoration(
          color: isHovered ? Colors.white : Colors.transparent,
          border: Border.all(color: isHovered ? Colors.white : Colors.white24),
          borderRadius: BorderRadius.circular(15),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              widget.icon,
              size: 40,
              color: isHovered ? Colors.black : Colors.white,
            ),
            const SizedBox(height: 20),
            Text(
              widget.title,
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: isHovered ? Colors.black : Colors.white,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              widget.desc,
              style: TextStyle(
                fontSize: 14,
                color: isHovered ? Colors.grey[800] : Colors.grey,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ExperienceCard extends StatefulWidget {
  final String year;
  final String role;
  final String company;
  final String desc;

  const ExperienceCard({
    super.key,
    required this.year,
    required this.role,
    required this.company,
    required this.desc,
  });

  @override
  State<ExperienceCard> createState() => _ExperienceCardState();
}

class _ExperienceCardState extends State<ExperienceCard> {
  bool isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => isHovered = true),
      onExit: (_) => setState(() => isHovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        margin: const EdgeInsets.only(bottom: 20),
        padding: const EdgeInsets.all(30),
        decoration: BoxDecoration(
          color: isHovered ? Colors.white : Colors.transparent,
          border: Border.all(color: isHovered ? Colors.white : Colors.white24),
          borderRadius: BorderRadius.circular(15),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              widget.year,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: isHovered ? Colors.black : Colors.white54,
              ),
            ),
            const SizedBox(width: 30),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.role,
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: isHovered ? Colors.black : Colors.white,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    widget.company,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: isHovered ? Colors.grey[800] : Colors.cyanAccent,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    widget.desc,
                    style: TextStyle(
                      fontSize: 14,
                      color: isHovered ? Colors.grey[700] : Colors.grey,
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
}
