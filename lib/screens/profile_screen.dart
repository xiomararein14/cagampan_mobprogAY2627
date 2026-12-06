import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:cagampan_mobprog/widgets/custom_button.dart';
import 'package:cagampan_mobprog/widgets/custom_text.dart';
import 'package:cagampan_mobprog/constants.dart';
import 'package:cagampan_mobprog/widgets/post_card.dart';
import 'package:cagampan_mobprog/widgets/custom_info.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  Widget build(BuildContext context) {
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
                    height: 200,
                    decoration: BoxDecoration(
                      color: Colors.grey[300],
                      image: const DecorationImage(
                        image: NetworkImage(
                          'https://i.pinimg.com/736x/2d/62/13/2d62136ed455998c7792733a7a571c90.jpg',
                        ),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: -50,
                    left: ScreenUtil().setWidth(20),
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        CircleAvatar(
                          radius: ScreenUtil().setWidth(50),
                          backgroundImage: const NetworkImage(
                            'https://i.pinimg.com/736x/60/0c/c9/600cc9ea6010d64dda06c84e52fea991.jpg',
                          ),
                        ),
                        Positioned(
                          bottom: 0,
                          right: 0,
                          child: CircleAvatar(
                            radius: 15,
                            backgroundColor: Colors.grey[300],
                            child: Icon(
                              Icons.camera_alt,
                              size: 16,
                              color: Colors.black,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(height: ScreenUtil().setHeight(55)),
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: ScreenUtil().setWidth(20),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText(
                      text: 'Xiomara Rein Cagampan',
                      fontSize: ScreenUtil().setSp(15),
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                    ),
                    SizedBox(height: ScreenUtil().setHeight(10)),
                    Row(
                      children: [
                        CustomText(
                          text: '7K',
                          fontSize: ScreenUtil().setSp(15),
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(10)),
                        CustomText(
                          text: 'Followers',
                          fontSize: ScreenUtil().setSp(15),
                          color: Colors.grey,
                          fontWeight: FontWeight.w100,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(5)),
                        Icon(
                          Icons.circle,
                          size: ScreenUtil().setSp(5),
                          color: Colors.grey,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(5)),
                        CustomText(
                          text: '815',
                          fontSize: ScreenUtil().setSp(15),
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(10)),
                        CustomText(
                          text: 'Following',
                          fontSize: ScreenUtil().setSp(15),
                          color: Colors.grey,
                          fontWeight: FontWeight.w100,
                        ),
                      ],
                    ),
                    SizedBox(height: ScreenUtil().setHeight(10)),
                    Row(
                      children: [
                        CustomButton(
                          buttonName: "Follow",
                          onPressed: () {
                            // Handle follow button press
                          },
                        ),
                        SizedBox(width: ScreenUtil().setWidth(10)),
                        CustomButton(
                          buttonName: "Message",
                          onPressed: () {
                            // Handle message button press
                          },
                          buttonType: 'outlined',
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(height: ScreenUtil().setHeight(10)),
              TabBar(
                indicatorColor: fbDarkPrimary,
                tabs: [
                  Tab(
                    child: CustomText(
                      text: 'Posts',
                      fontSize: ScreenUtil().setSp(15),
                      color: Colors.black,
                    ),
                  ),
                  Tab(
                    child: CustomText(
                      text: 'About',
                      fontSize: ScreenUtil().setSp(15),
                      color: Colors.black,
                    ),
                  ),
                  Tab(
                    child: CustomText(
                      text: 'Photos',
                      fontSize: ScreenUtil().setSp(15),
                      color: Colors.black,
                    ),
                  ),
                ],
              ),
              SizedBox(
                height: ScreenUtil().setHeight(2500),
                child: TabBarView(children: [_posts(), _about(), _photos()]),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /*
 * Used both asset and network images to demonstrate
 * the flexibility of the PostCard widget in displaying
 * different image sources.
 */
  Widget _posts() {
    return Column(
      children: [
        PostCard(
          userName: 'Xiomara Rein Cagampan',
          postContent: 'A little too relatable.',
          date: 'December 3, 2026',
          numOfLikes: 508,
          avatarPath: 'assets/icons/user.jpg',
          imagePath: 'assets/images/olivia.jpg',
        ),
        PostCard(
          userName: 'Xiomara Rein Cagampan',
          postContent: 'Sprinkling kindness like confetti <3',
          date: 'December 1, 2026',
          numOfLikes: 602,
          avatarPath: 'assets/icons/user.jpg',
        ),
        PostCard(
          userName: 'Xiomara Rein Cagampan',
          postContent: 'Somewhere between the sea and serenity.',
          date: 'November 30, 2026',
          numOfLikes: 725,
          avatarPath: 'assets/icons/user.jpg',
          imagePath: 'assets/images/seaside.jpg',
        ),
        PostCard(
          userName: 'Xiomara Rein Cagampan',
          postContent: 'Painting is poetry that is seen rather than felt, and poetry is painting that is felt rather than seen.',
          date: 'November 29, 2026',
          numOfLikes: 980,
          avatarPath: 'assets/icons/user.jpg',
          imagePath: 'https://i.pinimg.com/1200x/7e/74/07/7e7407e9477d0d0253692e20c0995d8d.jpg',
        ),
        PostCard(
          userName: 'Xiomara Rein Cagampan',
          postContent: 'Poise, grace, and a little sparkle – the essentials of a fabulous day.',
          date: 'November 25, 2026',
          numOfLikes: 503,
          avatarPath: 'assets/icons/user.jpg',
        ),
        PostCard(
          userName: 'Xiomara Rein Cagampan',
          postContent: 'There is beauty in simplicity.',
          date: 'November 23, 2026',
          numOfLikes: 648,
          avatarPath: 'assets/icons/user.jpg',
          imagePath: 'assets/images/flower_art.jpg',
        ),
      ],
    );
  }

  Widget _about() {
    return Column(
      children: [
        CustomInfo(
          name: 'Works',
          post: 'Aspiring Front-End Developer',
          description: 'Passionate about web development and UI/UX design',
          avatarImage: 'https://i.pinimg.com/736x/60/0c/c9/600cc9ea6010d64dda06c84e52fea991.jpg',
          showPostLabel: false,
        ),
        CustomInfo(
          name: 'Education',
          post: 'BS Information Technology',
          description: 'Currently studying at National University',
          avatarImage: 'https://i.pinimg.com/736x/60/0c/c9/600cc9ea6010d64dda06c84e52fea991.jpg',
          showPostLabel: false,
        ),
        CustomInfo(
          name: 'Hobbies',
          post: 'Reading, Music, and Designing',
          description: 'Enjoys literature, art, and creative activities',
          avatarImage: 'https://i.pinimg.com/736x/60/0c/c9/600cc9ea6010d64dda06c84e52fea991.jpg',
          showPostLabel: false,
        ),
        CustomInfo(
          name: 'Location',
          post: 'Metro Manila, Philippines',
          description: 'Based in the National Capital Region',
          avatarImage: 'https://i.pinimg.com/736x/60/0c/c9/600cc9ea6010d64dda06c84e52fea991.jpg',
          showPostLabel: false,
        ),
        CustomInfo(
          name: 'Birthday',
          post: 'February 14, 2005',
          description: "A Valentine's Day baby",
          avatarImage: 'https://i.pinimg.com/736x/60/0c/c9/600cc9ea6010d64dda06c84e52fea991.jpg',
          showPostLabel: false,
        ),
        CustomInfo(
          name: 'Favorite Book',
          post: 'Pride and Prejudice',
          description: 'Written by Jane Austen',
          avatarImage: 'https://i.pinimg.com/736x/60/0c/c9/600cc9ea6010d64dda06c84e52fea991.jpg',
          showPostLabel: false,
        ),
        CustomInfo(
          name: 'Favorite Artist',
          post: 'Lana Del Rey',
          description: 'I love her poetic lyrics and cinematic music',
          avatarImage: 'https://i.pinimg.com/736x/60/0c/c9/600cc9ea6010d64dda06c84e52fea991.jpg',
          showPostLabel: false,
        ),
      ],
    );
  }

  Widget _photos() {
    return GridView.count(
      primary: false,
      padding: const EdgeInsets.all(20),
      crossAxisSpacing: 10,
      mainAxisSpacing: 10,
      crossAxisCount: 2,
      children: <Widget>[
        Container(
          padding: const EdgeInsets.all(8),
          color: Colors.teal[100],
          child: Image.network(
            'https://i.pinimg.com/736x/19/6b/1b/196b1b5681e271aad8c3eea2773faf52.jpg',
            fit: BoxFit.cover,
          ),
        ),
        Container(
          padding: const EdgeInsets.all(8),
          color: Colors.teal[200],
          child: Image.network(
            'https://i.pinimg.com/736x/a2/a1/1e/a2a11e9932de09e515d970f4c9e2b394.jpg',
            fit: BoxFit.cover,
          ),
        ),
        Container(
          padding: const EdgeInsets.all(8),
          color: Colors.teal[300],
          child: Image.network(
            'https://i.pinimg.com/736x/8d/2a/9f/8d2a9fba1340e381b320d5f5be318129.jpg',
            fit: BoxFit.cover,
          ),
        ),
        Container(
          padding: const EdgeInsets.all(8),
          color: Colors.teal[400],
          child: Image.network(
            'https://i.pinimg.com/736x/d2/c4/96/d2c49658ee5eb2e6ff49872e1834f15f.jpg',
            fit: BoxFit.cover,
          ),
        ),
        Container(
          padding: const EdgeInsets.all(8),
          color: Colors.teal[500],
          child: Image.network(
            'https://i.pinimg.com/736x/03/3a/75/033a75ce83583e6ee1f70a37ed4c781f.jpg',
            fit: BoxFit.cover,
          ),
        ),
        Container(
          padding: const EdgeInsets.all(8),
          color: Colors.teal[600],
          child: Image.network(
            'https://i.pinimg.com/736x/44/d9/e3/44d9e38d2ae78cf9d5bdb60fa5ff405c.jpg',
            fit: BoxFit.cover,
          ),
        ),
      ],
    );
  }
}
