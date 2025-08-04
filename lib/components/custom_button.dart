// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hip_physio/utils/constants/colors.dart';
import 'package:hip_physio/utils/constants/image_strings.dart';

class CustomButton extends StatelessWidget {
  final VoidCallback onTap;
  double? width;
  double? height;
  final String btnText;
  String? icon;
  CustomButton({
    super.key,
    this.icon,
    required this.onTap,
    this.width,
    this.height,
    required this.btnText,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        width: width ?? double.infinity.w,
        height: height ?? 56.h,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16.r),
          color: AppColors.secondary,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              btnText,
              style: TextStyle(
                fontSize: 16.0.sp,
                fontWeight: FontWeight.w500,
                color: AppColors.white,
              ),
            ),
            SizedBox(width: 5.w),
            SvgPicture.asset(
              icon ?? AppImages.forward_arrow,
              color: AppColors.white,
            ),
          ],
        ),
      ),
    );
  }
}
