import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

// ini class buat halaman onboard
class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _controller = PageController();

  int _currentPage = 0; // buat nandain kita lagi di halaman ke brp

  // ini buat nyimpen judul, deskripsi, sama gambar ditiap halaman
  final List<Map<String, String>> pages = [
    {
      'title': 'A little space\nfor cat lovers.',
      'description':
          'A cozy little corner made for everyone who loves cats.',
      'image': 'assets/icon/pertama.png',
    },
    {
      'title': 'Discover the\nlittle things.',
      'description':
          'Find little moments and lovely details that make every day brighter.',
      'image': 'assets/icon/kedua.png',
    },
    {
      'title': 'Make yourself\nat home.',
      'description':
          'Take a moment, explore, and enjoy your own cozy corner.',
      'image': 'assets/icon/ketiga.png',
    },
  ]; // ini isi dari 3 halaman onboardny

  // fungsi bwt pindah ke halaman selanjutnya
  void nextPage() {
    if (_currentPage < pages.length - 1) {
      _controller.nextPage(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
    } else {
      finishOnboarding(); // kalau udah halaman terakhir, langsung ke home
    }
  }

  // ini buat masuk ke halaman home setelah onboard selesai
  void finishOnboarding() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => const HomeScreen(),
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose(); // nutup controller kalau udah ga dipake
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white, 
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 28),
          child: Column(
            children: [

              // buat nampilin halaman onboard yg bisa digeser
              Expanded(
                child: PageView.builder(
                  controller: _controller,
                  itemCount: pages.length,
                  onPageChanged: (index) {
                    setState(() {
                      _currentPage = index; // update halaman kalau digeser
                    });
                  },
                  itemBuilder: (context, index) {
                    return Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [

                        // nampilin gambar sesuai halaman yg lagi dibuka
                        Container(
                          width: 250,
                          height: 250,
                          decoration: const BoxDecoration(
                            color: Color(0xFFF3F3F3),
                            shape: BoxShape.circle,
                          ),
                          child: Center(
                            child: Image.asset(
                              pages[index]['image']!,
                              width: 230,
                              height: 230,
                              fit: BoxFit.contain,
                            ),
                          ),
                        ),

                        const SizedBox(height: 40),

                        // judul buat tiap halaman onboard
                        Text(
                          pages[index]['title']!,
                          textAlign: TextAlign.center,
                          style: GoogleFonts.poppins(
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                            height: 1.3,
                          ),
                        ),

                        const SizedBox(height: 14),

                        // deskripsi singkat di bawah judul
                        Text(
                          pages[index]['description']!,
                          textAlign: TextAlign.center,
                          style: GoogleFonts.poppins(
                            fontSize: 14,
                            color: Colors.black54,
                            height: 1.7,
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),

              // titik-titik buat nunjukin lagi di halaman ke brp
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(
                  pages.length,
                  (index) => AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    margin: const EdgeInsets.symmetric(horizontal: 5),
                    width: _currentPage == index ? 22 : 9,
                    height: 9,
                    decoration: BoxDecoration(
                      color: _currentPage == index
                          ? Colors.black
                          : Colors.grey.shade300,
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 28),

              // ini tu tombol next  buat ke halaman selnajutnya, trs kalau halaman terakhir langsung ke home (?)
              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  onPressed: nextPage,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.black,
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  child: Text(
                    _currentPage == pages.length - 1
                        ? 'GET STARTED'
                        : 'NEXT  →',
                    style: GoogleFonts.poppins(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 25),
            ],
          ),
        ),
      ),
    );
  }
}

// ini halaman yg bakal muncul kalaw onboard selesai
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              'assets/icon/icon.png',
              width: 100,
              height: 100,
              fit: BoxFit.contain,
            ),

            const SizedBox(height: 20),

            // sambutan di halaman home
            Text(
              'Welcome to Kuroneko!',
              style: GoogleFonts.poppins(
                fontSize: 23,
                fontWeight: FontWeight.bold,
              ),
            ),

            Text(
              'A little space for cat lovers.',
              style: GoogleFonts.poppins(
                color: Colors.black54,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// susah banget yh