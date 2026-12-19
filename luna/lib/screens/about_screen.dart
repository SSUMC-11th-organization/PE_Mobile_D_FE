import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import '../view_models/about_view_model.dart';
import '../widgets/common/movie_log_app_bar.dart';

/// 앱 정보 화면(/my/about). 앱 이름·버전과 TMDB 출처, 오픈소스 라이선스를 보여준다.
class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  static const routePath = '/my/about';

  @override
  Widget build(BuildContext context) {
    final versionLabel = context.watch<AboutViewModel>().versionLabel;

    return Scaffold(
      appBar: const MovieLogAppBar(
        title: '앱 정보',
        showBackButton: true,
        centerTitle: true,
        fallbackLocation: '/my',
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(24),
          children: [
            const SizedBox(height: 48),
            Center(
              child: Image.asset(
                'assets/logos/movielog_logo.png',
                width: 84,
                semanticLabel: 'MovieLog 로고',
              ),
            ),
            const SizedBox(height: 32),
            const Text(
              'MovieLog',
              textAlign: TextAlign.center,
              style: AppTextStyles.titleLarge,
            ),
            const SizedBox(height: 12),
            Text(
              '버전 $versionLabel',
              textAlign: TextAlign.center,
              style: AppTextStyles.bodyMedium.copyWith(
                color: AppColors.neutral800,
              ),
            ),
            const SizedBox(height: 36),
            // TMDB 출처: TMDB가 MovieLog를 보증하는 것처럼 보이지 않도록 고지 문구를 함께 둔다
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                border: Border.all(color: AppColors.neutral600),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '영화 정보 · TMDB',
                    style: AppTextStyles.bodyLarge.copyWith(
                      color: AppColors.primary500,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 12),
                  // 공식 로고는 색·비율을 바꾸지 않고 너비만 지정한다
                  Image.asset(
                    'assets/logos/tmdb_logo.png',
                    width: 120,
                    semanticLabel: 'TMDB 로고',
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'This product uses the TMDB API but is not endorsed or certified by TMDB.',
                    style: AppTextStyles.bodyMedium,
                  ),
                  const SizedBox(height: 10),
                  SelectableText(
                    'https://www.themoviedb.org',
                    style: AppTextStyles.bodyMedium.copyWith(
                      color: AppColors.neutral800,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 28),
            const Text('오픈소스 라이선스', style: AppTextStyles.titleMedium),
            const SizedBox(height: 16),
            const Text(
              'Manrope · Material Symbols',
              style: AppTextStyles.bodyMedium,
            ),
            Align(
              alignment: Alignment.centerLeft,
              child: TextButton(
                onPressed: () => showLicensePage(
                  context: context,
                  applicationName: 'MovieLog',
                  applicationVersion: versionLabel,
                ),
                child: const Text('Flutter/패키지 라이선스 보기'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
