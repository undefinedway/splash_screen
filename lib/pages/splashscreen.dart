
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:splash_screen/pages/onboard.dart';

class SplashScreen extends StatefulWidget { 
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
} //pakai stateful soalnya buat indikator titiknya biar bisa berubah sesuai halaman onboard yg lagi ditampilin

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();

    Future.delayed(const Duration(seconds: 2), () {
      if (!mounted) return; 

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => const OnboardingScreen(),
        ),
      ); // ini buat pindah ke halaman onboard setelah 2 detik
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 255, 255, 255),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            // Anak pertama: Logo aplikasi
            Image.asset(
              'assets/icon/icon.png',
              width: 250,
              height: 250,
              fit: BoxFit.contain,
            ),

            const SizedBox(height: 20),

            // Anak kedua: Nama aplikasi
            Text(
              'Kuroneko',
              style: GoogleFonts.poppins(
                fontSize: 30,
                fontWeight: FontWeight.bold,
                letterSpacing: 3,
                color: Colors.black,
              ),
            ),

            const SizedBox(height: 10),

            // Anak ketiga: Slogan aplikasi
            Text(
              'A little space for cat lovers.',
              style: GoogleFonts.poppins(
                fontSize: 14,
                color: Colors.black54,
                letterSpacing: 1,
              ),
            ),

          ],
        ),
      ),
    );
  }
}
