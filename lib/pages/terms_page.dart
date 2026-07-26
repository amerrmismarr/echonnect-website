import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../theme/app_colors.dart';

class TermsPage extends StatelessWidget {
  const TermsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Center(
          child: Container(
            constraints: const BoxConstraints(maxWidth: 900),
            padding: const EdgeInsets.symmetric(
              horizontal: 30,
              vertical: 60,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextButton.icon(
                  onPressed: () => context.go('/'),
                  icon: const Icon(Icons.arrow_back),
                  label: const Text('Back to Home'),
                ),

                const SizedBox(height: 30),

                const Text(
                  'Terms of Service',
                  style: TextStyle(
                    fontSize: 42,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),

                const SizedBox(height: 10),

                const Text(
                  'Last updated: July 2026',
                  style: TextStyle(
                    color: AppColors.textSecondary,
                  ),
                ),

                const SizedBox(height: 40),

                _section(
                  'Acceptance of Terms',
                  'By accessing or using Echonnect, you agree to these Terms of Service. If you do not agree, please do not use the application.',
                ),

                _section(
                  'Use of the Service',
                  'Echonnect is a location-based social platform that allows users to share thoughts, interact with others, and discover content from around the world.',
                ),

                _section(
                  'User Content',
                  'You are responsible for the thoughts, comments, and other content you publish. By posting content, you confirm that you have the right to share it and that it does not violate applicable laws or the rights of others.',
                ),

                _section(
                  'Prohibited Conduct',
                  'Users may not post illegal, abusive, hateful, threatening, misleading, or harmful content. Spam, impersonation, harassment, or attempts to interfere with the operation or security of Echonnect are also prohibited.',
                ),

                _section(
                  'Content Moderation',
                  'We reserve the right to remove content or restrict access to the service if content violates these Terms or applicable laws.',
                ),

                _section(
                  'Intellectual Property',
                  'The Echonnect application, branding, logos, and software are protected by applicable intellectual property laws. Users retain ownership of the content they create.',
                ),

                _section(
                  'Disclaimer',
                  'Echonnect is provided on an "as is" and "as available" basis without warranties of any kind. We do not guarantee uninterrupted or error-free service.',
                ),

                _section(
                  'Limitation of Liability',
                  'To the maximum extent permitted by law, Echonnect shall not be liable for any indirect, incidental, or consequential damages arising from the use of the application.',
                ),

                _section(
                  'Changes to these Terms',
                  'We may update these Terms from time to time. Continued use of Echonnect after changes become effective constitutes acceptance of the updated Terms.',
                ),

                _section(
                  'Contact',
                  'If you have any questions regarding these Terms of Service, please contact us at:\n\nechonnectapp@gmail.com',
                ),

                const SizedBox(height: 60),
              ],
            ),
          ),
        ),
      ),
    );
  }

  static Widget _section(String title, String body) {
  return Padding(
    padding: const EdgeInsets.only(bottom: 28),
    child: Container(
      width: double.infinity,
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(.03),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: AppColors.primary.withOpacity(.15),
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withOpacity(.08),
            blurRadius: 30,
            spreadRadius: -10,
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 5,
            height: 70,
            decoration: BoxDecoration(
              color: AppColors.primary,
              borderRadius: BorderRadius.circular(20),
            ),
          ),

          const SizedBox(width: 20),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 14),

                Text(
                  body,
                  style: const TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 17,
                    height: 1.8,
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