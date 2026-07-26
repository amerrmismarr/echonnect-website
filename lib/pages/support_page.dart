import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../theme/app_colors.dart';

class SupportPage extends StatelessWidget {
  const SupportPage({super.key});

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
                  'Support',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 42,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 12),

                const Text(
                  'Need help with Echonnect? We are here to help.',
                  style: TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 18,
                    height: 1.6,
                  ),
                ),

                const SizedBox(height: 50),

                _card(
                  icon: Icons.email_outlined,
                  title: 'Email Support',
                  body:
                      'If you have any questions, feedback, or encounter any issues while using Echonnect, please contact us at:\n\nechonnectapp@gmail.com\n\nWe aim to respond within 48 hours.',
                ),

                const SizedBox(height: 40),

                const Text(
                  'Frequently Asked Questions',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 25),

                _faq(
                  'How do I report inappropriate content?',
                  'Use the report option available on each thought or comment.',
                ),

                _faq(
                  'How do I delete my account?',
                  'Account deletion will be available within the application settings.',
                ),

                _faq(
                  'Why is my location required?',
                  'Location is only used when creating a thought so it can be associated with the place where it was posted.',
                ),

                _faq(
                  'How long does support take?',
                  'We aim to respond to all enquiries within 48 hours.',
                ),

                const SizedBox(height: 60),

                const Center(
                  child: Text(
                    '© 2026 Echonnect',
                    style: TextStyle(
                      color: AppColors.textSecondary,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  static Widget _card({
    required IconData icon,
    required String title,
    required String body,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(.03),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: Colors.white.withOpacity(.08),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          Icon(
            icon,
            color: AppColors.primary,
            size: 34,
          ),

          const SizedBox(height: 20),

          Text(
            title,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 12),

          Text(
            body,
            style: const TextStyle(
              color: AppColors.textSecondary,
              fontSize: 17,
              height: 1.7,
            ),
          ),
        ],
      ),
    );
  }

  static Widget _faq(String question, String answer) {
  return Padding(
    padding: const EdgeInsets.only(bottom: 18),
    child: Container(
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(.03),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: AppColors.primary.withOpacity(.25),
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withOpacity(.12),
            blurRadius: 30,
            spreadRadius: -8,
          ),
        ],
      ),
      child: Theme(
        data: ThemeData().copyWith(
          dividerColor: Colors.transparent,
          splashColor: Colors.transparent,
          highlightColor: Colors.transparent,
        ),
        child: ExpansionTile(
          tilePadding: const EdgeInsets.symmetric(
            horizontal: 24,
            vertical: 6,
          ),

          childrenPadding: const EdgeInsets.fromLTRB(
            24,
            0,
            24,
            24,
          ),

          collapsedIconColor: AppColors.primary,
          iconColor: AppColors.primary,

          title: Text(
            question,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w600,
              fontSize: 18,
            ),
          ),

          children: [
            Text(
              answer,
              style: const TextStyle(
                color: AppColors.textSecondary,
                fontSize: 16,
                height: 1.7,
              ),
            ),
          ],
        ),
      ),
    ),
  );
}
}