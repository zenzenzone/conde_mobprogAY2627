import 'package:conde_mobprog/utils/image_helper.dart';
import 'package:conde_mobprog/widgets/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class NotificationWidget extends StatelessWidget {
  final String name;
  final String post;
  final String description;
  final String? avatarPath;

  const NotificationWidget({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    this.avatarPath,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      tileColor: Colors.white,
      leading: CircleAvatar(
        radius: 22.r,
        backgroundImage: resolveImageProvider(avatarPath),
      ),
      title: CustomText(
        text: '$name $description',
        fontSize: 14.sp,
        color: Colors.black,
        fontWeight: FontWeight.w500,
      ),
      subtitle: CustomText(
        text: post,
        fontSize: 12.sp,
        color: Colors.grey,
      ),
    );
  }
}