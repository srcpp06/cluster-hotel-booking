import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/top_bar.dart';

enum LegalDocument {
  terms('Terms & Conditions'),
  privacy('Privacy Policy');

  const LegalDocument(this.title);
  final String title;
}

/// "Terms & Conditions" / "Privacy Policy" reader.
class LegalPage extends StatelessWidget {
  const LegalPage({super.key, required this.document});

  final LegalDocument document;

  static const _para =
      'lorem ipsum dolor sit amet lorem ipsum dolor sit amet lorem ipsum dolor sit amet lorem ipsum dolor sit amet sit amet';

  @override
  Widget build(BuildContext context) {
    final body = AppTextStyles.paragraph1;
    Widget bullet(String t) => Padding(
          padding: EdgeInsets.only(left: 8.w),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('•', style: body),
              SizedBox(width: 8.w),
              Expanded(child: Text(t, style: body)),
            ],
          ),
        );

    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            TopBar(title: document.title, subtitle: 'Updated at 01 May 2025'),
            Expanded(
              child: ListView(
                padding: EdgeInsets.fromLTRB(24.w, 16.w, 16.w, 24.w),
                children: [
                  Text('1. Topic A', style: AppTextStyles.title2),
                  SizedBox(height: 16.w),
                  Text(_para, style: body),
                  SizedBox(height: 16.w),
                  Text('2. Topic B', style: AppTextStyles.title2),
                  SizedBox(height: 16.w),
                  Text(_para, style: body),
                  bullet('sit amet'),
                  bullet('lorem ipsum'),
                  bullet('dolor sit'),
                  SizedBox(height: 16.w),
                  Text(_para, style: body),
                  SizedBox(height: 16.w),
                  Text('3. Topic C', style: AppTextStyles.title2),
                  SizedBox(height: 16.w),
                  Text(_para, style: body),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
