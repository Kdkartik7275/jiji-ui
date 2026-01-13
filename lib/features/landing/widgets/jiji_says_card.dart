import 'package:flutter/material.dart';
import 'package:jiji_assignment/common/containers/rounded_container.dart';
import 'package:jiji_assignment/core/constants/app_images.dart';
import 'package:jiji_assignment/core/constants/colors.dart';
import 'package:jiji_assignment/features/landing/widgets/bullet_point.dart';
import 'package:jiji_assignment/features/landing/widgets/resource_row.dart';

class JijiSaysCard extends StatelessWidget {
  final double width;
  final double height;
  const JijiSaysCard({super.key, required this.width, required this.height});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;

    return TRoundedContainer(
      width: width,
      padding: EdgeInsets.symmetric(
        horizontal: width * 0.04,
        vertical: height * 0.02,
      ),
      backgroundColor: AppColors.white,
      radius: 12,
      boxShadow: [
        BoxShadow(
          color: AppColors.black.withValues(alpha: .1),
          blurRadius: 5,
          offset: const Offset(1, 1),
        ),
      ],
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Jiji says', style: theme.titleMedium),
          SizedBox(height: height * 0.015),
          TRoundedContainer(
            radius: 12,
            showBorder: true,
            borderColor: AppColors.border.withValues(alpha: 0.3),
            backgroundColor: AppColors.background.withValues(alpha: 0.3),
            padding: EdgeInsets.symmetric(
              horizontal: width * 0.03,
              vertical: height * 0.02,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                RichText(
                  text: TextSpan(
                    text: 'Retrieval-Augmented Generation (RAG)',
                    style: theme.titleSmall!.copyWith(color: AppColors.text),
                    children: [
                      TextSpan(
                        text:
                            ' combines search with large language models to improve the accuracy of generated answers by providing relevant information from external data sources.',
                        style: theme.bodyMedium,
                      ),
                    ],
                  ),
                ),
                SizedBox(height: height * 0.012),
                BulletPoint(text: "Retrieves data from external sources"),
                SizedBox(height: height * 0.004),
                BulletPoint(
                  text:
                      "Uses a language model to generate answers using this data",
                ),
                SizedBox(height: height * 0.004),
                BulletPoint(text: "Enhances the accuracy of responses"),
                SizedBox(height: height * 0.012),
                TRoundedContainer(
                  width: width,
                  padding: EdgeInsets.fromLTRB(
                    0,
                    height * 0.01,
                    width * 0.03,
                    height * 0.01,
                  ),
                  backgroundColor: AppColors.white,
                  radius: 12,
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.black.withValues(alpha: 0.1),
                      blurRadius: 5,
                      offset: const Offset(1, 1),
                    ),
                  ],
                  child: Column(
                    children: [
                      ResourceRow(
                        imagePath: AppImages.powerpoint,
                        title: 'Presentation on RAG',
                        subtitle: 'PowerPoint Presentation',
                        buttonText: 'Open',
                        width: width,
                      ),
                      Padding(
                        padding: EdgeInsets.only(left: width * 0.03),
                        child: Divider(
                          thickness: 1,
                          color: AppColors.border.withValues(alpha: 0.3),
                        ),
                      ),

                      ResourceRow(
                        imagePath: AppImages.youtube,
                        title: 'RAG Video Tutorial',
                        subtitle: 'YouTube Video',
                        buttonText: 'Watch',
                        width: width,
                        backgroundColor: const Color(0xFF3A8BC9),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
