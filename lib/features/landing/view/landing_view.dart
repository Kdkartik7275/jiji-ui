import 'package:flutter/material.dart';
import 'package:jiji_assignment/core/constants/app_images.dart';
import 'package:jiji_assignment/core/constants/colors.dart';
import 'package:jiji_assignment/features/landing/widgets/jiji_says_card.dart';
import 'package:jiji_assignment/features/landing/widgets/search_field.dart';

class LandingView extends StatelessWidget {
  const LandingView({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;

    return Scaffold(
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final width = constraints.maxWidth;
            final height = constraints.maxHeight;

            return SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: width * 0.04,
                  vertical: height * 0.025,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text('Jiji', style: theme.headlineLarge),
                    SizedBox(height: height * 0.01),
                    Text(
                      'Your AI Friend',
                      style: theme.titleMedium!.copyWith(
                        color: AppColors.textLight,
                      ),
                    ),
                    SizedBox(height: height * 0.02),
                    Image.asset(
                      AppImages.ai,
                      height: height * 0.25,
                      fit: BoxFit.contain,
                    ),
                    JijiSearchField(size: Size(width, height), theme: theme),
                    SizedBox(height: height * 0.03),

                    JijiSaysCard(width: width, height: height),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
