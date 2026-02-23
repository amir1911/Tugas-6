import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  runApp(const MyApp());
}

////////////////////////////////////////////////////////////
/// MODEL
////////////////////////////////////////////////////////////

class NewsModel {
  final String title;
  final String image;
  final String category;

  const NewsModel({
    required this.title,
    required this.image,
    required this.category,
  });
}

////////////////////////////////////////////////////////////
/// APP
////////////////////////////////////////////////////////////

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: NewsWelcomePage(),
    );
  }
}

////////////////////////////////////////////////////////////
/// WELCOME PAGE
////////////////////////////////////////////////////////////

class NewsWelcomePage extends StatelessWidget {
  const NewsWelcomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset('assets/gambar 1.png', height: 320),
              const SizedBox(height: 40),

              Text(
                "Yuk, Membaca Bersama\nPM News",
                textAlign: TextAlign.center,
                style: GoogleFonts.poppins(
                    fontSize: 20, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 10),

              Text(
                "Berita Terpercaya, Di Ujung Jari Anda",
                style: GoogleFonts.poppins(
                    fontSize: 14, color: Colors.black54),
              ),

              const SizedBox(height: 40),

              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const HomeNewsPage(),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF3B82C4),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10)),
                  ),
                  child: Text("Masuk",
                      style: GoogleFonts.poppins(color: Colors.white)),
                ),
              ),

              const SizedBox(height: 15),

              SizedBox(
                width: double.infinity,
                height: 50,
                child: OutlinedButton(
                  onPressed: () {},
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(
                        color: Color(0xFF3B82C4), width: 1.5),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10)),
                  ),
                  child: Text("Mendaftar",
                      style: GoogleFonts.poppins(
                          color: const Color(0xFF3B82C4))),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

////////////////////////////////////////////////////////////
/// HOME PAGE
////////////////////////////////////////////////////////////

class HomeNewsPage extends StatelessWidget {
  const HomeNewsPage({super.key});

  final List<NewsModel> newsList = const [
    NewsModel(
      title:
          "Microsoft launches a deepfake detector tool ahead of US election",
      image: "assets/gambar3.png",
      category: "TECHNOLOGY",
    ),
    NewsModel(
      title: "Insurtech startup PasarPolis gets \$54 million — Series B",
      image: "assets/gambar2.png",
      category: "TECHNOLOGY",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              const SizedBox(height: 20),

              /// HEADER
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const CircleAvatar(
                    backgroundColor: Colors.black,
                    child: Icon(Icons.menu, color: Colors.white),
                  ),
                  Text("NewsApp",
                      style: GoogleFonts.poppins(
                          fontWeight: FontWeight.bold)),
                  const SizedBox(width: 40)
                ],
              ),

              const SizedBox(height: 30),

              /// FEATURED CARD
              SizedBox(
                height: 260,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: newsList.length,
                  itemBuilder: (context, index) {
                    final news = newsList[index];

                    return GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) =>
                                NewsDetailPage(news: news),
                          ),
                        );
                      },
                      child: Container(
                        margin:
                            const EdgeInsets.only(right: 16),
                        width: 280,
                        decoration: BoxDecoration(
                          borderRadius:
                              BorderRadius.circular(20),
                          image: DecorationImage(
                            image: AssetImage(news.image),
                            fit: BoxFit.cover,
                          ),
                        ),
                        child: Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            borderRadius:
                                BorderRadius.circular(20),
                            gradient: LinearGradient(
                              colors: [
                                Colors.black.withOpacity(0.7),
                                Colors.transparent,
                              ],
                              begin:
                                  Alignment.bottomCenter,
                              end: Alignment.topCenter,
                            ),
                          ),
                          child: Column(
                            mainAxisAlignment:
                                MainAxisAlignment.spaceBetween,
                            crossAxisAlignment:
                                CrossAxisAlignment.start,
                            children: [
                              Text(news.category,
                                  style: GoogleFonts.poppins(
                                      color: Colors.white,
                                      fontSize: 12)),
                              Text(news.title,
                                  style: GoogleFonts.poppins(
                                      color: Colors.white,
                                      fontWeight:
                                          FontWeight.bold)),
                              Row(
                                children: const [
                                  Icon(Icons.chat_bubble_outline,
                                      color: Colors.white,
                                      size: 18),
                                  SizedBox(width: 15),
                                  Icon(Icons.bookmark_border,
                                      color: Colors.white,
                                      size: 18),
                                  Spacer(),
                                  Icon(Icons.share,
                                      color: Colors.white,
                                      size: 18),
                                ],
                              )
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),

              const SizedBox(height: 30),

              Text("Latest News",
                  style: GoogleFonts.poppins(
                      fontWeight: FontWeight.bold)),

              const SizedBox(height: 20),

              /// LIST
              Expanded(
                child: ListView.builder(
                  itemCount: newsList.length,
                  itemBuilder: (context, index) {
                    final news = newsList[index];

                    return GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) =>
                                NewsDetailPage(news: news),
                          ),
                        );
                      },
                      child: Container(
                        margin:
                            const EdgeInsets.only(bottom: 20),
                        child: Row(
                          children: [
                            ClipRRect(
                              borderRadius:
                                  BorderRadius.circular(15),
                              child: Image.asset(
                                news.image,
                                height: 80,
                                width: 80,
                                fit: BoxFit.cover,
                              ),
                            ),
                            const SizedBox(width: 15),
                            Expanded(
                              child: Column(
                                crossAxisAlignment:
                                    CrossAxisAlignment.start,
                                children: [
                                  Text(news.category,
                                      style:
                                          GoogleFonts.poppins(
                                              fontSize: 12,
                                              fontWeight:
                                                  FontWeight
                                                      .bold,
                                              color:
                                                  Colors.grey)),
                                  const SizedBox(height: 5),
                                  Text(news.title,
                                      style:
                                          GoogleFonts.poppins(
                                              fontWeight:
                                                  FontWeight
                                                      .bold)),
                                ],
                              ),
                            )
                          ],
                        ),
                      ),
                    );
                  },
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}

////////////////////////////////////////////////////////////
/// DETAIL PAGE
////////////////////////////////////////////////////////////

class NewsDetailPage extends StatelessWidget {
  final NewsModel news;

  const NewsDetailPage({super.key, required this.news});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment:
                CrossAxisAlignment.start,
            children: [

              ClipRRect(
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(25),
                  bottomRight: Radius.circular(25),
                ),
                child: Image.asset(
                  news.image,
                  width: double.infinity,
                  height: 300,
                  fit: BoxFit.cover,
                ),
              ),

              Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment.start,
                  children: [

                    /// AUTHOR
                    Row(
                      children: const [
                        CircleAvatar(
                          radius: 20,
                          backgroundImage:
                              AssetImage(
                                  "assets/profile.jpg"),
                        ),
                        SizedBox(width: 10),
                        Text("Samuel Newtor")
                      ],
                    ),

                    const SizedBox(height: 25),

                    Text(news.category,
                        style: GoogleFonts.poppins(
                            fontSize: 12,
                            fontWeight:
                                FontWeight.bold,
                            color: Colors.grey)),

                    const SizedBox(height: 8),

                    Text(news.title,
                        style: GoogleFonts.poppins(
                            fontSize: 22,
                            fontWeight:
                                FontWeight.bold)),

                    const SizedBox(height: 12),

                    Text("17 June 2023 — 4:49 PM",
                        style: GoogleFonts.poppins(
                            fontSize: 13,
                            color: Colors.grey)),

                    const SizedBox(height: 20),

                    Text(
                      "In the last couple of years, we’ve seen new teams in tech companies emerge that focus on responsible innovation, digital well-being, AI ethics or humane use...",
                      style: GoogleFonts.poppins(
                          fontSize: 16,
                          height: 1.6),
                    ),
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}