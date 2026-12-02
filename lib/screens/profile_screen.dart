import 'package:conde_mobprog/constants.dart';
import 'package:conde_mobprog/providers/profile_provider.dart';
import 'package:conde_mobprog/widgets/custom_button.dart';
import 'package:conde_mobprog/widgets/custom_info.dart';
import 'package:conde_mobprog/widgets/custom_text.dart';
import 'package:conde_mobprog/widgets/post_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  Widget build(BuildContext context) {
    final profileProvider = context.watch<ProfileProvider>();

    return DefaultTabController(
      length: 3,
      child: Container(
        color: Colors.white,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Stack(
                clipBehavior: Clip.none,
                children: [
                  Container(
                    height: 200.h,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Colors.grey[300],
                      image: const DecorationImage(
                        image: NetworkImage(
                          'https://picsum.photos/seed/profile_cover/800/400',
                        ),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: -50.h,
                    left: 20.w,
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        CircleAvatar(
                          radius: 50.w,
                          backgroundImage: const NetworkImage(
                            'https://i.redd.it/vxjoya9vcd841.jpg',
                          ),
                        ),
                        Positioned(
                          bottom: 0,
                          right: 0,
                          child: CircleAvatar(
                            radius: 15.r,
                            backgroundColor: Colors.grey[300],
                            child: Icon(
                              Icons.camera_alt,
                              size: 16.sp,
                              color: Colors.black,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(height: 55.h),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText(
                      text: 'Victor Von Doom',
                      fontSize: 15.sp,
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                    ),
                    SizedBox(height: 10.h),
                    Row(
                      children: [
                        CustomText(
                          text: profileProvider.formattedFollowers,
                          fontSize: 15.sp,
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                        SizedBox(width: 10.w),
                        CustomText(
                          text: 'Followers',
                          fontSize: 15.sp,
                          color: Colors.grey,
                          fontWeight: FontWeight.w100,
                        ),
                        SizedBox(width: 5.w),
                        Icon(
                          Icons.circle,
                          size: 5.sp,
                          color: Colors.grey,
                        ),
                        SizedBox(width: 5.w),
                        CustomText(
                          text: '${profileProvider.followingCount}',
                          fontSize: 15.sp,
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                        SizedBox(width: 10.w),
                        CustomText(
                          text: 'Following',
                          fontSize: 15.sp,
                          color: Colors.grey,
                          fontWeight: FontWeight.w100,
                        ),
                      ],
                    ),
                    SizedBox(height: 10.h),
                    Row(
                      children: [
                        CustomButton(
                          buttonName:
                              profileProvider.isFollowing ? 'Following' : 'Follow',
                          buttonType:
                              profileProvider.isFollowing ? 'outlined' : 'elevated',
                          fontColor:
                              profileProvider.isFollowing ? Colors.black : Colors.white,
                          onPressed: () {
                            context.read<ProfileProvider>().toggleFollow();
                          },
                        ),
                        SizedBox(width: 10.w),
                        CustomButton(
                          buttonName: 'Message',
                          buttonType: 'outlined',
                          onPressed: () {},
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(height: 10.h),
              TabBar(
                indicatorColor: fbDarkPrimary,
                tabs: [
                  Tab(
                    child: CustomText(
                      text: 'Posts',
                      fontSize: 15.sp,
                      color: Colors.black,
                    ),
                  ),
                  Tab(
                    child: CustomText(
                      text: 'About',
                      fontSize: 15.sp,
                      color: Colors.black,
                    ),
                  ),
                  Tab(
                    child: CustomText(
                      text: 'Photos',
                      fontSize: 15.sp,
                      color: Colors.black,
                    ),
                  ),
                ],
              ),
              SizedBox(
                height: 900.h,
                child: TabBarView(
                  children: [
                    _posts(),
                    _about(),
                    _photos(),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _posts() {
    return const Column(
      children: [
        PostCard(
          userName: 'Victor Von Doom',
          postContent: 'Exploring the mysteries of the multiverse.',
          date: 'Today at 10:30 AM',
          numOfLikes: 1200,
          avatarImage:
              'https://api.dicebear.com/9.x/avataaars/png?seed=Victor',
        ),
        PostCard(
          userName: 'Victor Von Doom',
          postContent: 'Unveiling the secrets of time travel.',
          date: 'Yesterday at 3:45 PM',
          numOfLikes: 850,
          avatarImage:
              'https://api.dicebear.com/9.x/avataaars/png?seed=Victor',
        ),
        PostCard(
          userName: 'Victor Von Doom',
          postContent: 'Mastering the art of interdimensional travel.',
          date: '2 days ago at 1:15 PM',
          numOfLikes: 950,
          avatarImage:
              'https://api.dicebear.com/9.x/avataaars/png?seed=Victor',
        ),
      ],
    );
  }

  Widget _about() {
    return const Column(
      children: [
        CustomInfo(
          name: 'Works',
          post: 'King of Latveria',
          description: 'Ruler of the nation of Latveria',
          avatarImage:
              'https://api.dicebear.com/9.x/avataaars/png?seed=Victor',
        ),
        CustomInfo(
          name: 'Education',
          post: 'Doctorate in Science',
          description: 'Studied at Empire State University',
          avatarImage:
              'https://api.dicebear.com/9.x/avataaars/png?seed=Victor',
        ),
        CustomInfo(
          name: 'Hobbies',
          post: 'Inventing and Experimenting',
          description: 'Passionate about scientific research and innovation',
          avatarImage:
              'https://api.dicebear.com/9.x/avataaars/png?seed=Victor',
        ),
      ],
    );
  }

  Widget _photos() {
    return GridView.count(
      primary: false,
      padding: EdgeInsets.all(20.w),
      crossAxisSpacing: 10.w,
      mainAxisSpacing: 10.h,
      crossAxisCount: 2,
      children: <Widget>[
        Image.network(
          'https://picsum.photos/seed/photo1/200/300',
          fit: BoxFit.cover,
        ),
        Container(
          padding: EdgeInsets.all(8.w),
          color: Colors.teal[100],
          child: Image.network(
            'https://picsum.photos/seed/photo2/200/300',
            fit: BoxFit.cover,
          ),
        ),
        Container(
          padding: EdgeInsets.all(8.w),
          color: Colors.teal[200],
          child: Image.network(
            'https://picsum.photos/seed/photo3/200/300',
            fit: BoxFit.cover,
          ),
        ),
        Container(
          padding: EdgeInsets.all(8.w),
          color: Colors.teal[300],
          child: Image.network(
            'https://picsum.photos/seed/photo4/200/300',
            fit: BoxFit.cover,
          ),
        ),
      ],
    );
  }
}