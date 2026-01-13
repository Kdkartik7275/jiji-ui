import 'package:flutter/material.dart';
import 'package:jiji_assignment/core/constants/colors.dart';

class ResourceRow extends StatelessWidget {
  final String imagePath;
  final String title;
  final String subtitle;
  final String buttonText;
  final Color backgroundColor;
  final double width;

  const ResourceRow({
    super.key,
    required this.imagePath,
    required this.title,
    required this.subtitle,
    required this.buttonText,
    this.backgroundColor = AppColors.primary,
    required this.width,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;

    return Row(
      children: [
        Image.asset(
          imagePath,
          width: width * 0.12,
          height: width * 0.12,
          fit: BoxFit.cover,
        ),

        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: theme.titleSmall,
              ),
              Text(
                subtitle,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: theme.bodySmall!.copyWith(color: AppColors.textLight),
              ),
            ],
          ),
        ),
        ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: backgroundColor,
            side: BorderSide(color: backgroundColor),
            minimumSize: Size(50, 28),
            padding: EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            textStyle: theme.titleSmall,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
          onPressed: () {},
          child: Text(buttonText),
        ),
      ],
    );
  }
}
