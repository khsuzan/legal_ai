import 'package:flutter/material.dart';
import '../../../core/config/app_colors.dart';

class TermsPage extends StatelessWidget {
  const TermsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Terms & Privacy'),
        centerTitle: true,
        backgroundColor: AppColors.background,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSection(
              'Terms of Service',
              'By using this application, you agree to our terms of service. This is a legal AI assistant, but it does not replace professional legal advice. Always consult with a qualified attorney for critical legal matters.',
            ),
            const SizedBox(height: 24),
            _buildSection(
              'Privacy Policy',
              'We respect your privacy. All your conversations are processed securely. We do not share your personal data with third parties without your consent. Data is encrypted in transit and at rest.',
            ),
            const SizedBox(height: 24),
            _buildSection(
              'Disclaimer',
              'The information provided by this specific AI model is for educational and informational purposes only. No attorney-client relationship is formed by using this app.',
            ),
            const SizedBox(height: 48),
            const Center(
              child: Text(
                'Last updated: February 2026',
                style: TextStyle(color: AppColors.textTertiary),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSection(String title, String content) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: AppColors.textPrimary,
          ),
        ),
        const SizedBox(height: 12),
        Text(
          content,
          style: const TextStyle(
            fontSize: 16,
            height: 1.5,
            color: AppColors.textSecondary,
          ),
        ),
      ],
    );
  }
}
