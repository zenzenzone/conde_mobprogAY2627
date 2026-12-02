import 'package:conde_mobprog/constants.dart';
import 'package:conde_mobprog/widgets/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PostCard extends StatefulWidget {
  final String userName;
  final String postContent;
  final String date;
  final int numOfLikes;
  final String avatarImage;

  const PostCard({
    super.key,
    required this.userName,
    required this.postContent,
    required this.date,
    required this.numOfLikes,
    required this.avatarImage,
  });

  @override
  State<PostCard> createState() => _PostCardState();
}

class _PostCardState extends State<PostCard> {
  late int _likes;
  bool _isLiked = false;

  @override
  void initState() {
    super.initState();
    _likes = widget.numOfLikes;
  }

  void _toggleLike() {
    setState(() {
      _isLiked = !_isLiked;
      _likes += _isLiked ? 1 : -1;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.symmetric(horizontal: 15.w, vertical: 8.h),
      color: Colors.white,
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10.r)),
      child: Padding(
        padding: EdgeInsets.all(12.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  radius: 20.r,
                  backgroundImage: NetworkImage(widget.avatarImage),
                ),
                SizedBox(width: 10.w),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText(
                      text: widget.userName,
                      fontSize: 14.sp,
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                    ),
                    CustomText(
                      text: widget.date,
                      fontSize: 11.sp,
                      color: Colors.grey,
                    ),
                  ],
                ),
              ],
            ),
            SizedBox(height: 10.h),
            CustomText(
              text: widget.postContent,
              fontSize: 13.sp,
              color: Colors.black,
            ),
            SizedBox(height: 10.h),
            const Divider(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                InkWell(
                  onTap: _toggleLike,
                  child: Row(
                    children: [
                      Icon(
                        _isLiked ? Icons.thumb_up : Icons.thumb_up_outlined,
                        size: 16.sp,
                        color: _isLiked ? fbPrimary : Colors.grey,
                      ),
                      SizedBox(width: 6.w),
                      CustomText(
                        text: '$_likes Likes',
                        fontSize: 12.sp,
                        color: _isLiked ? fbPrimary : Colors.grey,
                      ),
                    ],
                  ),
                ),
                Row(
                  children: [
                    Icon(Icons.comment_outlined, size: 16.sp, color: Colors.grey),
                    SizedBox(width: 6.w),
                    CustomText(
                      text: 'Comment',
                      fontSize: 12.sp,
                      color: Colors.grey,
                    ),
                  ],
                ),
                Row(
                  children: [
                    Icon(Icons.share_outlined, size: 16.sp, color: Colors.grey),
                    SizedBox(width: 6.w),
                    CustomText(
                      text: 'Share',
                      fontSize: 12.sp,
                      color: Colors.grey,
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}