
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:jiji_assignment/common/containers/rounded_container.dart';
import 'package:jiji_assignment/core/constants/colors.dart';

class JijiSearchField extends StatelessWidget {
  const JijiSearchField({
    super.key,
    required this.size,
    required this.theme,
  });

  final Size size;
  final TextTheme theme;

  @override
  Widget build(BuildContext context) {
    return TRoundedContainer(
      height: 50,
      width: size.width,
      backgroundColor: AppColors.white,
      radius: 12,
      boxShadow: [
        BoxShadow(
          color: AppColors.black.withValues(alpha: 0.1),
          blurRadius: 5,
          offset: const Offset(1, 1),
        ),
      ],
      child: TextField(
        decoration: InputDecoration(
          border: InputBorder.none,
          enabledBorder: InputBorder.none,
          focusedBorder: InputBorder.none,
          errorBorder: InputBorder.none,
    
          prefixIcon: Padding(
            padding: const EdgeInsets.only(left: 12, right: 10),
            child: Icon(
              CupertinoIcons.search,
              color: AppColors.hint,
              size: 20,
            ),
          ),
    
          prefixIconConstraints: const BoxConstraints(
            minWidth: 0,
            minHeight: 0,
          ),
    
          suffixIcon: IconButton(
            onPressed: () {},
            icon: Icon(
              CupertinoIcons.paperplane_fill,
              color: AppColors.primary,
              size: 25,
            ),
          ),
    
          contentPadding: const EdgeInsets.only(
            top: 14,
            bottom: 14,
            right: 16,
          ),
    
          hintText: 'Ask me anything...',
          hintStyle: theme.bodyLarge!.copyWith(
            color: AppColors.hint,
            fontSize: 15,
          ),
        ),
      ),
    );
  }
}
