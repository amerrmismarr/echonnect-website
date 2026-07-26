import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../theme/app_colors.dart';

class PrivacyPage extends StatelessWidget {
  const PrivacyPage({super.key});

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
                  label: const Text("Back to Home"),
                ),

                const SizedBox(height: 30),

                const Text(
                  "Privacy Policy",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 42,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 10),

                const Text(
                  "Last updated: July 2026",
                  style: TextStyle(
                    color: AppColors.textSecondary,
                  ),
                ),

                const SizedBox(height: 40),

                _section(
                  "Introduction",
                  "Echonnect values your privacy. This Privacy Policy explains what information we collect, how we use it, and the choices available to you when using the application.",
                ),

                _section(
                  "Information We Collect",
                  "When you use Echonnect, we may collect your anonymous account identifier, thoughts you publish, comments, likes, Echoes, your approximate location when creating a thought, and basic technical information required for the app to function.",
                ),

                _section(
                  "Location",
                  "Echonnect uses your device's location only when you create a thought. Your location is used to associate your thought with the place where it was created. We do not continuously track your location.",
                ),

                _section(
                  "Notifications",
                  "If you allow notifications, Echonnect may send notifications when other users interact with your content, such as likes, comments, or Echoes.",
                ),

                _section(
                  "How We Use Information",
                  "We use the collected information to provide the service, display location-based thoughts, improve the app, prevent abuse, and maintain security.",
                ),

                _section(
                  "Data Storage",
                  "Your information is securely stored using Google Firebase services. Reasonable measures are taken to protect user data from unauthorized access.",
                ),

                _section(
                  "Your Content",
                  "Thoughts, comments, and other content you publish may be visible to other users within the application.",
                ),

                _section(
                  "Your Rights",
                  "You may stop using Echonnect at any time. If account deletion becomes available within the app, associated data will be removed according to our retention policies.",
                ),

                _section(
                  "Contact",
                  "If you have questions regarding this Privacy Policy, please contact us at:\n\nechonnectapp@gmail.com",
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