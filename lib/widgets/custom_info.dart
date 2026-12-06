import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants.dart';
import '../screens/detail_screen.dart';
import 'custom_text.dart';

class CustomInfo extends StatelessWidget {
  const CustomInfo({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    this.avatarImage,
    this.icon = const Icon(Icons.person),
    this.date = '',
    this.numOfLikes = 0,
    this.atProfiles = false,
    this.imageUrl = '',
    this.showPostLabel = true,

    // Actual post information
    this.postOwner,
    this.postCaption,
    this.postDate,
    this.postOwnerAvatar,
  });

  final String? avatarImage;
  final String name;
  final String post;
  final String description;

  final Icon icon;
  final String date;
  final int numOfLikes;
  final bool atProfiles;
  final String imageUrl;
  final bool showPostLabel;

  // Actual post information
  final String? postOwner;
  final String? postCaption;
  final String? postDate;
  final String? postOwnerAvatar;

  @override
  Widget build(BuildContext context) {
    // Enhancement 2: Check if a profile image is provided
    final bool hasImage = avatarImage != null && avatarImage!.trim().isNotEmpty;

    return Container(
      padding: EdgeInsets.all(ScreenUtil().setSp(15)),
      child: InkWell(
        onTap: () {
          (atProfiles)
              ? debugPrint('Navigating to profile of $name')
              : Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => DetailScreen(
                      userName: postOwner ?? name,
                      postContent: postCaption ?? post,
                      date: postDate ?? date,
                      numOfLikes: numOfLikes,
                      imageUrl: imageUrl,
                      profileImageUrl: postOwnerAvatar ?? avatarImage ?? '',
                    ), // DetailScreen
                  ), // MaterialPageRoute
                );
        },
        child: Row(
          children: [
            // Enhancement 2: Asset or network profile image
            CircleAvatar(
              radius: ScreenUtil().setSp(25),
              backgroundImage: hasImage
                  ? (avatarImage!.startsWith('http')
                        ? NetworkImage(avatarImage!)
                        : AssetImage(avatarImage!))
                  : null,
              child: hasImage ? null : icon,
            ), // CircleAvatar

            SizedBox(width: ScreenUtil().setSp(10)),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomText(
                  text: name,
                  fontSize: ScreenUtil().setSp(20),
                  color: fbDarkPrimary,
                  fontWeight: FontWeight.w800,
                ), // CustomText
                CustomText(
                  text: showPostLabel ? 'Posted: $post' : post,
                  fontSize: ScreenUtil().setSp(13),
                  color: fbDarkPrimary,
                ), // CustomText
                CustomText(
                  text: description,
                  fontSize: ScreenUtil().setSp(12),
                  color: fbDarkPrimary,
                  fontStyle: FontStyle.italic,
                ), // CustomText
              ],
            ), // Column
            const Spacer(),
            const Icon(Icons.more_horiz),
          ],
        ), // Row
      ), // InkWell
    ); // Container
  }
}
