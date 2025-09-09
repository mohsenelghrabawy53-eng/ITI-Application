import 'package:flutter/material.dart';
import 'package:introduction_screen/introduction_screen.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  Widget _buildIcon(IconData icon) {
    return Container(
      height: 220,
      alignment: Alignment.center,
      child: Container(
        padding: const EdgeInsets.all(28),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: Colors.white.withAlpha(40),
          border: Border.all(color: Colors.white24),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withAlpha(40),
              blurRadius: 20,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: Icon(icon, size: 120, color: Colors.white),
      ),
    );
  }

  PageDecoration get _pageDecoration => const PageDecoration(
        titleTextStyle: TextStyle(
          fontSize: 28,
          fontWeight: FontWeight.w700,
          color: Colors.white,
          letterSpacing: 0.2,
        ),
        bodyTextStyle: TextStyle(
          fontSize: 16,
          color: Colors.white70,
          height: 1.4,
        ),
        imagePadding: EdgeInsets.only(top: 12, bottom: 24),
        contentMargin: EdgeInsets.symmetric(horizontal: 20),
      );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Gradient background
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF0F2027), Color(0xFF203A43), Color(0xFF2C5364)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),
          SafeArea(
            child: IntroductionScreen(
              globalBackgroundColor: Colors.transparent,
              pages: [
                PageViewModel(
                  title: "Welcome",
                  body: "Discover amazing products with Untitled4.",
                  image: _buildIcon(Icons.shopping_bag),
                  decoration: _pageDecoration,
                ),
                PageViewModel(
                  title: "Categories",
                  body: "Browse products by categories from API.",
                  image: _buildIcon(Icons.category),
                  decoration: _pageDecoration,
                ),
                PageViewModel(
                  title: "Get Started",
                  body: "Create an account and start exploring.",
                  image: _buildIcon(Icons.login),
                  decoration: _pageDecoration,
                ),
              ],
              showSkipButton: true,
              skip: const Text(
                "Skip",
                style: TextStyle(color: Colors.white70, fontWeight: FontWeight.w600),
              ),
              next: Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.white.withAlpha(40),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.arrow_forward, color: Colors.white),
              ),
              done: Container(
                padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(24),
                ),
                child: const Text(
                  "Start",
                  style: TextStyle(
                    color: Color(0xFF203A43),
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              onDone: () => Navigator.pushReplacementNamed(context, '/login'),
              dotsDecorator: DotsDecorator(
                color: Colors.white54,
                activeColor: Colors.white,
                size: const Size(8, 8),
                activeSize: const Size(22, 8),
                spacing: const EdgeInsets.symmetric(horizontal: 4),
                activeShape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(25),
                ),
              ),
              controlsMargin: const EdgeInsets.all(16),
              controlsPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              curve: Curves.easeInOutCubic,
              animationDuration: 450,
            ),
          ),
        ],
      ),
    );
  }
}