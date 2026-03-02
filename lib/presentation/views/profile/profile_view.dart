import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/constants/constants.dart';
import '../../blocs/profile/profile_bloc/user_profile_bloc.dart';
import '../../blocs/profile/profile_bloc/user_profile_event.dart';
import '../../blocs/profile/profile_bloc/user_profile_state.dart';
import 'edit_profile_view.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocBuilder<UserProfileBloc, UserProfileState>(
        builder: (context, state) {
          if (state is UserProfileLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is UserProfileLoaded) {
            final profile = state.profile;
            return Column(
              children: [
                Stack(
                  clipBehavior: Clip.none,
                  children: [
                    SizedBox(
                        height: 240.h,
                        width: double.infinity,
                        child: Image(
                          image: profile.coverPhoto != null
                              ? NetworkImage(
                                  '${Constants.imageUrl}storage/${profile.coverPhoto}')
                              : const AssetImage(
                                      'assets/images/default_avatar.png')
                                  as ImageProvider,
                          fit: BoxFit.cover,
                        )),
                    // زر القلم أعلى يمين
                    Positioned(
                      top: 20.h,
                      right: 10.w,
                      child: IconButton(
                        icon:
                            Icon(Icons.edit, color: Colors.white, size: 28.sp),
                        onPressed: () async {
                          final result = await Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  EditProfileView(profile: profile),
                            ),
                          );

                          if (result == true) {
                            // إعادة تحميل البروفايل
                            context
                                .read<UserProfileBloc>()
                                .add(GetMyProfileEvent());
                          }
                        },
                      ),
                    ),
                    // عدد الزيارات و جهات الاتصال
                    Positioned(
                      top: 140.h,
                      left: 10.w,
                      // left: MediaQuery.of(context).size.width / 2 - 20.w,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          // صورة البروفايل
                          CircleAvatar(
                            radius: 80.r,
                            backgroundImage: profile.profilePicture != null
                                ? NetworkImage(
                                    '${Constants.imageUrl}storage/${profile.profilePicture}')
                                : const AssetImage(
                                        'assets/images/default_avatar.png')
                                    as ImageProvider,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                Padding(
                  padding: EdgeInsets.only(left: 60.w),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        profile.name,
                        style: TextStyle(
                            fontSize: 20.sp, fontWeight: FontWeight.bold),
                      ),
                      SizedBox(height: 5.h),
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            '${profile.visits} visits',
                            style:
                                const TextStyle(color: Colors.lightBlueAccent),
                          ),
                          SizedBox(width: 10.w),
                          Text(
                            '${profile.contacts} contacts',
                            style:
                                const TextStyle(color: Colors.lightBlueAccent),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 15.h),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16.w),
                  child: Column(
                    crossAxisAlignment:
                        CrossAxisAlignment.start, // 👉 كله يروح لليمين
                    children: [
                      Text(
                        'About',
                        style: TextStyle(
                          fontSize: 18.sp,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 8.h), // مسافة بسيطة بينهم
                      Divider(
                        // 👉 هذا هو الخط
                        color: Colors.grey,
                        thickness: 0.1, // سماكة الخط
                      ),
                      ProfileItem(
                        value: profile.figma.toString(),
                      ),
                      ProfileItem(
                        value: profile.experience ?? 'لا يوجد',
                      ),
                      ProfileItem(
                        value: _getSeekingText(profile.seeking),
                      ),
                      Divider(
                        // 👉 هذا هو الخط
                        color: Colors.grey,
                        thickness: 0.1, // سماكة الخط
                      ),
                    ],
                  ),
                ),
                const Spacer(),
              ],
            );
          } else if (state is UserProfileError) {
            return Center(child: Text('خطأ: ${state.message}'));
          } else {
            return Center(
              child: ElevatedButton(
                onPressed: () {
                  context.read<UserProfileBloc>().add(GetMyProfileEvent());
                },
                child: const Text('عرض الملف الشخصي'),
              ),
            );
          }
        },
      ),
    );
  }

  String _getSeekingText(int seeking) {
    switch (seeking) {
      case 1:
        return 'دوام جزئي';
      case 2:
        return 'دوام كامل';
      case 3:
        return 'فريلانسر';
      default:
        return 'غير محدد';
    }
  }
}

class ProfileItem extends StatelessWidget {
  final String value;

  const ProfileItem({
    required this.value,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start, // 👉 عشان يمين
        children: [
          // النصوص
          Column(
            crossAxisAlignment: CrossAxisAlignment.start, // 👉 عشان النصوص يمين
            children: [
              Text(
                value,
                style: TextStyle(
                  fontSize: 12.sp,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          SizedBox(width: 10.w),
        ],
      ),
    );
  }
}
