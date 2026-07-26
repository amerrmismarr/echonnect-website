import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../theme/app_colors.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final isDesktop = width > 900;

    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [

            // Hero
            Container(
              width: double.infinity,
              decoration: const BoxDecoration(
                gradient: RadialGradient(
                  center: Alignment(0.9, -0.8),
                  radius: 1.3,
                  colors: [
                    Color(0xFF3A1A7A), // Purple glow
                    Color(0xFF1B1038), // Dark purple
                    Color.fromRGBO(15, 17, 23, 1),
                  ],
                  stops: [0.0, 0.35, 1.0],
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 40,
                  vertical: 70,
                ),
                child: Column(
                  children: [
                
                    Padding(
                    padding: const EdgeInsets.only(bottom: 80),
                    child: Row(
                      children: [

                        Image.asset(
                          'assets/images/logo.png',
                          height: 42,
                        ),

                        const SizedBox(width: 12),

                        const Text(
                          'Echonnect',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const Spacer(),

                        TextButton(
                          onPressed: () {},
                          child: const Text("Home"),
                        ),

                        TextButton(
                          onPressed: () {
                            context.go('/privacy');
                          },
                          child: const Text("Privacy"),
                        ),

                        TextButton(
                          onPressed: () {
                            context.go('/support');
                          },
                          child: const Text("Support"),
                        ),
                      ],
                    ),
                  ),

                  Image.asset(
                      'assets/images/logo.png',
                      height: 110,
                    ),
                
                    const SizedBox(height: 24),
                
                    const Text(
                      'Echonnect',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 46,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                
                    const SizedBox(height: 18),
                
                    SizedBox(
                      width: 650,
                      child: Text(
                        'Discover the world through thoughts.',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: AppColors.textSecondary,
                          fontSize: isDesktop ? 24 : 20,
                          height: 1.5,
                        ),
                      ),
                    ),
                
                    const SizedBox(height: 18),
                
                    SizedBox(
                      width: 650,
                      child: Text(
                        'Explore ideas shared from real locations around the world. '
                        'Share your own perspective, discover what people are thinking, '
                        'and watch conversations spread through Echoes.',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: AppColors.textSecondary,
                          fontSize: 18,
                          height: 1.6,
                        ),
                      ),
                    ),
                
                    const SizedBox(height: 40),
                
                    ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 34,
                          vertical: 20,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                      child: const Text(
                        'Coming Soon on the App Store',
                        style: TextStyle(fontSize: 18),
                      ),
                    ),
                            ],
                          ),
              ),
        ),

            Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(
              vertical: 80,
            ),
            child: Column(
              children: [

                const Text(
                  "Explore Echonnect",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 38,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 18),

                Text(
                  "Discover every feature through the app.",
                  style: TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 18,
                  ),
                ),

                const SizedBox(height: 50),

                SizedBox(
                  height: 700,
                  child: ListView.separated(
                    padding: const EdgeInsets.symmetric(horizontal: 50),
                    scrollDirection: Axis.horizontal,
                    itemCount: 6,
                    separatorBuilder: (_, __) => const SizedBox(width: 30),
                    itemBuilder: (context, index) {
                      return Container(
                        decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(28),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(.35),
                            blurRadius: 35,
                            offset: Offset(0, 20),
                          ),
                        ],
                      ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(30),
                          child: Image.asset(
                            'assets/images/screenshot${index + 1}.png',
                            fit: BoxFit.cover,
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),

          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(
              vertical: 80,
              horizontal: 30,
            ),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(.03),
              border: Border(
                top: BorderSide(
                  color: Colors.white.withOpacity(.08),
                ),
              ),
            ),
            child: Column(
              children: [

                Image.asset(
                  'assets/images/logo.png',
                  height: 70,
                ),

                const SizedBox(height: 20),

                const Text(
                  'Discover the world through thoughts.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 18,
                  ),
                ),

                const SizedBox(height: 40),

                Wrap(
                  spacing: 30,
                  alignment: WrapAlignment.center,
                  children: [

                    TextButton(
                      onPressed: () => context.go('/privacy'),
                      child: const Text('Privacy Policy'),
                    ),

                    TextButton(
                      onPressed: () => context.go('/support'),
                      child: const Text('Support'),
                    ),
                    TextButton(
                    onPressed: () => context.go('/terms'),
                    child: const Text('Terms of Service'),
                  ),

                  ],
                ),

                const SizedBox(height: 40),

                Container(
                  height: 1,
                  color: Colors.white.withOpacity(.08),
                ),

                const SizedBox(height: 25),

                const Text(
                  '© 2026 Echonnect. All rights reserved.',
                  style: TextStyle(
                    color: AppColors.textSecondary,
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