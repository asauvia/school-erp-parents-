import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_radius.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_text_styles.dart';

class PrivacyPolicyPage extends StatelessWidget {
  const PrivacyPolicyPage({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Privacy Policy'),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 860),
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: Container(
              padding: const EdgeInsets.all(AppSpacing.lg),
              decoration: BoxDecoration(
                color: isDark ? AppColors.surfaceDark : AppColors.surfaceLight,
                borderRadius: BorderRadius.circular(AppRadius.lg),
                border: Border.all(
                  color: isDark ? AppColors.borderDark : AppColors.borderLight,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Vidyasphere Parent Portal — Privacy Policy', style: AppTextStyles.h2),
                  const SizedBox(height: 6),
                  Text(
                    'Effective Date: December 12, 2026 • Operated by Asauvia',
                    style: AppTextStyles.caption.copyWith(color: AppColors.textSecondaryLight),
                  ),
                  const Divider(height: 32),
                  const _ParentPolicySection(
                    title: '1. Overview',
                    body:
                        'Vidyasphere Parent Portal allows verified parents and guardians to view their child\'s school attendance, homework, exam timetables, report cards, school notices, and fee payments. We respect your family\'s privacy and protect all student and parent data.',
                  ),
                  const _ParentPolicySection(
                    title: '2. Information We Collect',
                    body:
                        '• Parent Account Details: Name, email address, phone number, and residential address.\n'
                        '• Student Academic Data: Linked student name, class, section, roll number, attendance percentage, homework status, exam marks, and fee invoices.\n'
                        '• Payment & Leave Records: Fee payment receipts, transaction references, and leave requests submitted through the portal.',
                  ),
                  const _ParentPolicySection(
                    title: '3. How We Use Information',
                    body:
                        '• To display real-time academic progress, attendance, homework, and school announcements.\n'
                        '• To process and display fee payment history and leave request statuses.\n'
                        '• To keep your account authenticated securely using encrypted local storage.',
                  ),
                  const _ParentPolicySection(
                    title: '4. Data Sharing & Children\'s Privacy',
                    body:
                        'We never sell or share student or parent personal information with third-party advertisers. Student data is accessible only to authorized school personnel and the child\'s verified parent/guardian.',
                  ),
                  const _ParentPolicySection(
                    title: '5. Contact Us',
                    body:
                        'For data correction or account deletion requests, please contact your school administrator or email us at:\n\n'
                        'Email: support@asauvia.com',
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _ParentPolicySection extends StatelessWidget {
  final String title;
  final String body;

  const _ParentPolicySection({required this.title, required this.body});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: AppTextStyles.titleLarge.copyWith(fontWeight: FontWeight.bold)),
          const SizedBox(height: 6),
          Text(body, style: AppTextStyles.bodyMedium.copyWith(height: 1.5)),
        ],
      ),
    );
  }
}
