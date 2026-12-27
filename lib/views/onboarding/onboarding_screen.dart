//import 'package:flutter/material.dart';
//import 'package:shared_preferences/shared_preferences.dart';
//import '../../core/theme/app_colors.dart';
//import '../home/home_screen.dart';
//
//class OnboardingScreen extends StatefulWidget {
//  const OnboardingScreen({super.key});
//
//  @override
//  State<OnboardingScreen> createState() => _OnboardingScreenState();
//}
//
//class _OnboardingScreenState extends State<OnboardingScreen> {
//  final PageController _controller = PageController();
//  int _currentIndex = 0;
//
//  final _pages = [  {
//  'icon': Icons.public_rounded,
//  'title': 'Stay Informed Globally',
//  'desc': 'Get the latest headlines from trusted news sources around the world.',
//  },
//  {
//  'icon': Icons.grid_view_rounded,
//  'title': 'Explore Categories & Sources',
//  'desc': 'Browse Sports, Tech, Business, and more—or switch between your favorite sources.',
//  },
//  {
//  'icon': Icons.translate_rounded,
//  'title': 'Read in Arabic & English',
//  'desc': 'Enjoy full bilingual support with Light & Dark Mode tailored to your eyes.',
//  },
//  ];
//
//  Future<void> _finishOnboarding() async {
//    final prefs = await SharedPreferences.getInstance();
//    await prefs.setBool('seenOnboarding', true);
//    if (!mounted) return;
//    Navigator.pushReplacement(
//      context,
//      MaterialPageRoute(builder: (_) => const HomeScreen()),
//    );
//  }
//
//  @override
//  void dispose() {
//    _controller.dispose();
//    super.dispose();
//  }
//
//  @override
//  Widget build(BuildContext context) {
//    final isLast = _currentIndex == _pages.length - 1;
//
//    return Scaffold(
//      appBar: AppBar(
//        actions: [
//          if (!isLast)
//            TextButton(
//              onPressed: _finishOnboarding,
//              child: const Text('Skip'),
//            ),
//        ],
//      ),
//      body: SafeArea(
//        child: Padding(
//          padding: const EdgeInsets.all(24),
//          child: Column(
//            children: [
//              Expanded(
//                child: PageView.builder(
//                  controller: _controller,
//                  itemCount: _pages.length,
//                  onPageChanged: (index) => setState(() => _currentIndex = index),
//                  itemBuilder: (context, index) {
//                    final page = _pages[index];
//                    return Column(
//                      mainAxisAlignment: MainAxisAlignment.center,
//                      children: [
//                        Container(
//                          width: 160,
//                          height: 160,
//                          decoration: BoxDecoration(
//                            color: AppColors.primaryBlue.withValues(alpha: 0.1),
//                            borderRadius: BorderRadius.circular(32),
//                          ),
//                          child: Icon(
//                            page['icon'] as IconData,
//                            size: 80,
//                            color: AppColors.primaryBlue,
//                          ),
//                        ),
//                        const SizedBox(height: 32),
//                        Text(
//                          page['title'] as String,
//                          textAlign: TextAlign.center,
//                          style: const TextStyle(
//                            fontSize: 24,
//                            fontWeight: FontWeight.bold,
//                          ),
//                        ),
//                        const SizedBox(height: 16),
//                        Text(
//                          page['desc'] as String,
//                          textAlign: TextAlign.center,
//                          style: const TextStyle(
//                            fontSize: 15,
//                            color: Colors.blueGrey,
//                            height: 1.5,
//                          ),
//                        ),
//                      ],
//                    );
//                  },
//                ),
//              ),
//              Row(
//                mainAxisAlignment: MainAxisAlignment.center,
//                children: List.generate(
//                  _pages.length,
//                      (index) => AnimatedContainer(
//                    duration: const Duration(milliseconds: 250),
//                    margin: const EdgeInsets.symmetric(horizontal: 4),
//                    height: 8,
//                    width: _currentIndex == index ? 24 : 8,
//                    decoration: BoxDecoration(
//                      color: _currentIndex == index
//                          ? AppColors.accentCoral
//                          : Colors.grey.shade300,
//                      borderRadius: BorderRadius.circular(8),
//                    ),
//                  ),
//                ),
//              ),
//              const SizedBox(height: 24),
//              ElevatedButton(
//                onPressed: () {
//                  if (isLast) {
//                    _finishOnboarding();
//                  } else {
//                    _controller.nextPage(
//                      duration: const Duration(milliseconds: 300),
//                      curve: Curves.easeInOut,
//                    );
//                  }
//                },
//                child: Text(isLast ? 'Get Started' : 'Next'),
//              ),
//            ],
//          ),
//        ),
//      ),
//    );
//  }
//}

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../core/theme/app_theme.dart';
import '../../view_models/onboarding_cubit.dart';
import '../home/home_screen.dart';
import '../../l10n/app_localizations.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final _controller = PageController();


  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _finish() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('onboarding_done', true);
    if (!mounted) return;
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const HomeScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => OnboardingCubit(),
      child: BlocBuilder<OnboardingCubit, int>(
        builder: (context, page) {
          final l = AppLocalizations.of(context)!;
          final pages = [
            (l.title1, l.desc1),
            (l.title2, l.desc2),
            (l.title3, l.desc3),
          ];
          final isLast = page == pages.length - 1;
          return Scaffold(
            body: SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    Align(
                      alignment: AlignmentDirectional.centerEnd,
                      child: TextButton(
                          onPressed: _finish, child: Text(l.skip)),
                    ),
                    Expanded(
                      child: PageView.builder(
                        controller: _controller,
                        itemCount: pages.length,
                        onPageChanged:
                        context.read<OnboardingCubit>().changePage,
                        itemBuilder: (_, i) => Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Image.asset('assets/images/onboarding${i + 1}.png',
                                height: 250,
                                errorBuilder: (_, _, _) =>
                                const Icon(Icons.image, size: 120)),
                            const SizedBox(height: 32),
                            Text(pages[i].$1,
                                textAlign: TextAlign.center,
                                style: const TextStyle(
                                    fontSize: 24, fontWeight: FontWeight.bold)),
                            const SizedBox(height: 12),
                            Text(pages[i].$2, textAlign: TextAlign.center),
                          ],
                        ),
                      ),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(
                        pages.length,
                            (i) => AnimatedContainer(
                          duration: const Duration(milliseconds: 250),
                          margin: const EdgeInsets.symmetric(horizontal: 4),
                          width: i == page ? 24 : 8,
                          height: 8,
                          decoration: BoxDecoration(
                            color: i == page ? AppColors.orange : Colors.grey,
                            borderRadius: BorderRadius.circular(4),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),
                    SizedBox(
                      width: double.infinity,
                      height: 52,
                      child: FilledButton(
                        style: FilledButton.styleFrom(
                          backgroundColor: AppColors.orange,
                          foregroundColor: AppColors.navy,
                        ),
                        onPressed: isLast
                            ? _finish
                            : () => _controller.nextPage(
                          duration: const Duration(milliseconds: 300),
                          curve: Curves.easeInOut,
                        ),
                        child:Text(isLast ? l.getStarted : l.next),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

