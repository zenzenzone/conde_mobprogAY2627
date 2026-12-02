import 'package:conde_mobprog/widgets/custom_text.dart';
import 'package:conde_mobprog/widgets/user_avatar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomInfo extends StatelessWidget {
  final String name;
  final String post;
  final String description;
  final String? avatarImage;

  const CustomInfo({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    this.avatarImage,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: UserAvatar(avatarPath: avatarImage, radius: 20),
      title: CustomText(
        text: '$name: $post',
        fontSize: 13.sp,
        fontWeight: FontWeight.bold,
        color: Colors.black,
      ),
      subtitle: CustomText(
        text: description,
        fontSize: 12.sp,
        color: Colors.grey,
      ),
    );
  }
}