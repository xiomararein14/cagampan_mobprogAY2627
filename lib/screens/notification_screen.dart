import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:cagampan_mobprog/constants.dart';

import '../widgets/custom_info.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  // Actual profile post details
  final Map<String, Map<String, dynamic>> profilePosts = {
    'Relatable Moments': {
      'userName': 'Xiomara Rein Cagampan',
      'postContent': 'A little too relatable.',
      'date': 'December 3, 2026',
      'numOfLikes': 508,
      'imageUrl': 'assets/images/olivia.jpg',
      'profileImageUrl': 'assets/icons/user.jpg',
    },
    'Seaside Moments': {
      'userName': 'Xiomara Rein Cagampan',
      'postContent': 'Somewhere between the sea and serenity.',
      'date': 'November 30, 2026',
      'numOfLikes': 725,
      'imageUrl': 'assets/images/seaside.jpg',
      'profileImageUrl': 'assets/icons/user.jpg',
    },
    'Art and Poetry': {
      'userName': 'Xiomara Rein Cagampan',
      'postContent': 'Painting is poetry that is seen rather than felt, and poetry is painting that is felt rather than seen.',
      'date': 'November 29, 2026',
      'numOfLikes': 980,
      'imageUrl': 'https://i.pinimg.com/1200x/7e/74/07/7e7407e9477d0d0253692e20c0995d8d.jpg',
      'profileImageUrl': 'assets/icons/user.jpg',
    },
    'Beauty in Simplicity': {
      'userName': 'Xiomara Rein Cagampan',
      'postContent': 'There is beauty in simplicity.',
      'date': 'November 23, 2026',
      'numOfLikes': 648,
      'imageUrl': 'assets/images/flower_art.jpg',
      'profileImageUrl': 'assets/icons/user.jpg',
    },
  };

  // Notification details arranged from latest to oldest
  final List<Map<String, String>> notifications = [
    {
      'name': 'Summer Cagampan',
      'post': 'Relatable Moments',
      'description': 'Liked your post.',
      'avatarPath': 'assets/icons/summer.jpg',
      'date': 'December 6, 2026',
    },
    {
      'name': 'Jam Alfad',
      'post': 'Relatable Moments',
      'description': 'Commented on your post.',
      'avatarPath': 'https://api.dicebear.com/9.x/avataaars/png?seed=Jam&eyes=default&mouth=smile&skinColor=ffdbb4',
      'date': 'December 6, 2026',
    },
    {
      'name': 'Jenny Acabo',
      'post': 'Seaside Moments',
      'description': 'Liked your post.',
      'avatarPath': '',
      'date': 'December 5, 2026',
    },
    {
      'name': 'Trixie Acabo',
      'post': 'Relatable Moments',
      'description': 'Liked your post.',
      'avatarPath': 'assets/icons/trixie.jpg',
      'date': 'December 5, 2026',
    },
    {
      'name': 'Draco Malfoy',
      'post': 'Art and Poetry',
      'description': 'Liked your post.',
      'avatarPath': 'assets/icons/draco.jpg',
      'date': 'December 5, 2026',
    },
    {
      'name': 'Milo Acabo',
      'post': 'Seaside Moments',
      'description': 'Commented on your post.',
      'avatarPath': 'assets/icons/milo.jpg',
      'date': 'December 4, 2026',
    },
    {
      'name': 'Adrian Albano',
      'post': 'Relatable Moments',
      'description': 'Liked your post.',
      'avatarPath': 'assets/icons/adrian.jpg',
      'date': 'December 4, 2026',
    },
    {
      'name': 'Zara Larsson',
      'post': 'Relatable Moments',
      'description': 'Commented on your post.',
      'avatarPath': 'assets/icons/zara.jpg',
      'date': 'December 4, 2026',
    },
    {
      'name': 'Alfie Cagampan',
      'post': 'Relatable Moments',
      'description': 'Liked your post.',
      'avatarPath': 'assets/icons/alfie.jpg',
      'date': 'December 3, 2026',
    },
    {
      'name': 'Denise Marasigan',
      'post': 'Seaside Moments',
      'description': 'Commented on your post.',
      'avatarPath': 'assets/icons/denise.jpg',
      'date': 'December 3, 2026',
    },
    {
      'name': 'Daniel Caesar',
      'post': 'Beauty in Simplicity',
      'description': 'Liked your post.',
      'avatarPath': 'assets/icons/daniel.jpg',
      'date': 'December 3, 2026',
    },
    {
      'name': 'Michal Alerta',
      'post': 'Art and Poetry',
      'description': 'Liked your post.',
      'avatarPath': 'assets/icons/michal.jpg',
      'date': 'December 2, 2026',
    },
    {
      'name': 'Charlotte Bennett',
      'post': 'Seaside Moments',
      'description': 'Liked your post.',
      'avatarPath': '',
      'date': 'December 2, 2026',
    },
    {
      'name': 'Haymitch Abernathy',
      'post': 'Art and Poetry',
      'description': 'Liked your post.',
      'avatarPath': 'assets/icons/haymitch.jpg',
      'date': 'December 1, 2026',
    },
    {
      'name': 'Amelia Rose',
      'post': 'Seaside Moments',
      'description': 'Commented on your post.',
      'avatarPath': 'assets/icons/amelia.jpg',
      'date': 'December 1, 2026',
    },
    {
      'name': 'Elizabeth Bennet',
      'post': 'Art and Poetry',
      'description': 'Commented on your post.',
      'avatarPath': 'assets/icons/elizabeth.jpg',
      'date': 'November 30, 2026',
    },
    {
      'name': 'Fitzwilliam Darcy',
      'post': 'Art and Poetry',
      'description': 'Liked your post.',
      'avatarPath': 'assets/icons/darcy.jpg',
      'date': 'November 29, 2026',
    },
    {
      'name': 'Maysilee Donner',
      'post': 'Beauty in Simplicity',
      'description': 'Commented on your post.',
      'avatarPath': 'assets/icons/maysilee.jpg',
      'date': 'November 27, 2026',
    },
    {
      'name': 'Katniss Everdeen',
      'post': 'Beauty in Simplicity',
      'description': 'Liked your post.',
      'avatarPath': 'assets/icons/katniss.jpg',
      'date': 'November 26, 2026',
    },
    {
      'name': 'George Weasley',
      'post': 'Beauty in Simplicity',
      'description': 'Liked your post.',
      'avatarPath': 'assets/icons/george.jpg',
      'date': 'November 24, 2026',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      color: appBackground,
      width: ScreenUtil().screenWidth,
      child: ListView.separated(
        itemCount: notifications.length,
        separatorBuilder: (context, index) =>
            const Divider(color: appSurface, thickness: 1),
        itemBuilder: (context, index) {
          final notification = notifications[index];
          final profilePost = profilePosts[notification['post']]!;

          return CustomInfo(
            name: notification['name']!,
            post: notification['post']!,
            description: notification['description']!,
            avatarImage: notification['avatarPath'],
            date: notification['date'] ?? '',

            postOwner: profilePost['userName'],
            postCaption: profilePost['postContent'],
            postDate: profilePost['date'],
            postOwnerAvatar: profilePost['profileImageUrl'],
            numOfLikes: profilePost['numOfLikes'],
            imageUrl: profilePost['imageUrl'],
          );
        },
      ),
    );
  }
}
