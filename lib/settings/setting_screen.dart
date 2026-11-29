import 'package:flutter/material.dart';
import 'package:flutter_application_3/main.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_application_3/settings/profile/profile_settings.dart';
import 'package:flutter_application_3/settings/account/account_settings.dart';

class SettingScreen extends StatefulWidget {
  const SettingScreen({super.key});

  @override
  State<SettingScreen> createState() => _SettingScreenState();
}

class _SettingScreenState extends State<SettingScreen> {
  bool _isSoundOn = true;
  bool _isVibrationOn = true;
  bool _isNotificationOn = true;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bgColor = isDark ? const Color(0xFF121212) : Colors.white;
    final appBarBg = isDark
        ? const Color(0xFF1E242B)
        : const Color.fromARGB(255, 191, 205, 212);
    final textColor = isDark ? Colors.white : Colors.black87;
    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Settings',
              style: TextStyle(
                fontSize: 20.sp,
                color: isDark ? Colors.blue.shade200 : Colors.indigo,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(width: 10.sp),
            Icon(
              Icons.tune_rounded,
              size: 25.sp,
              color: isDark ? Colors.blue.shade200 : Colors.indigo,
            ),
          ],
        ),
        centerTitle: true,
        backgroundColor: appBarBg,
        elevation: 4.h,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(bottom: Radius.circular(16.r)),
        ),
        actions: [
          IconButton(
            onPressed: () {
              themeNotifier.value = isDark ? ThemeMode.light : ThemeMode.dark;
              setState(() {});
            },
            icon: Icon(
              isDark ? Icons.dark_mode : Icons.light_mode,
              color: isDark ? Colors.amber.shade200 : Colors.indigo,
            ),
          ),
        ],
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Column(
                    children: [
                      Stack(
                        clipBehavior: Clip.none,
                        children: [
                          CircleAvatar(
                            radius: 38.r,
                            backgroundColor: Colors.indigo.withValues(
                              alpha: 0.15,
                            ),
                            child: Icon(
                              Icons.person,
                              size: 40.sp,
                              color: Colors.indigo,
                            ),
                          ),
                          Positioned(
                            bottom: 0,
                            right: 0,
                            child: GestureDetector(
                              onTap: () {},
                              child: Container(
                                padding: EdgeInsets.all(5.r),
                                decoration: BoxDecoration(
                                  color: Colors.indigo,
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: isDark ? bgColor : Colors.indigo,
                                    width: 2.w,
                                  ),
                                ),
                                child: Icon(
                                  Icons.camera_alt,
                                  size: 14.sp,
                                  color: isDark
                                      ? Colors.blue.shade100
                                      : Colors.white,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 8.h),
                      Text(
                        'User Name',
                        style: TextStyle(
                          fontSize: 18.sp,
                          fontWeight: FontWeight.bold,
                          color: textColor,
                        ),
                      ),
                      TextButton.icon(
                        onPressed: () {
                          Navigator.push(
                            context,
                            PageRouteBuilder(
                              transitionDuration: const Duration(
                                milliseconds: 160,
                              ),
                              reverseTransitionDuration: const Duration(
                                milliseconds: 160,
                              ),
                              pageBuilder: (
                                context,
                                animation,
                                secondaryAnimation,
                              ) => const ProfileSettings(),
                              transitionsBuilder:
                                  (
                                    context,
                                    animation,
                                    secondaryAnimation,
                                    child,
                                  ) {
                                    return FadeTransition(
                                      opacity: animation,
                                      child: child,
                                    );
                                  },
                            ),
                          );
                        },
                        icon: Icon(
                          Icons.edit,
                          size: 16.sp,
                          color: isDark ? Colors.blue.shade200 : Colors.indigo,
                        ),
                        label: Text(
                          'Edit Profile',
                          style: TextStyle(
                            fontSize: 14.sp,
                            color: isDark
                                ? Colors.blue.shade200
                                : Colors.indigo,
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(width: 12.w),
                  Expanded(
                    child: Column(
                      children: [
                        Material(
                          color: Colors.purple.withValues(alpha: 0.12),
                          borderRadius: BorderRadius.circular(12.r),
                          child: InkWell(
                            borderRadius: BorderRadius.circular(12.r),
                            onTap: () {
                              Navigator.push(
                                context,
                                PageRouteBuilder(
                                  transitionDuration: const Duration(
                                    milliseconds: 160,
                                  ),
                                  reverseTransitionDuration: const Duration(
                                    milliseconds: 160,
                                  ),
                                  pageBuilder: (
                                    context,
                                    animation,
                                    secondaryAnimation,
                                  ) => const AccountSettings(),
                                  transitionsBuilder:
                                      (
                                        context,
                                        animation,
                                        secondaryAnimation,
                                        child,
                                      ) {
                                        return FadeTransition(
                                          opacity: animation,
                                          child: child,
                                        );
                                      },
                                ),
                              );
                            },
                            child: Padding(
                              padding: EdgeInsets.symmetric(
                                horizontal: 10.w,
                                vertical: 8.h,
                              ),
                              child: Row(
                                children: [
                                  Icon(
                                    Icons.manage_accounts_outlined,
                                    color: isDark
                                        ? Colors.purple.shade200
                                        : Colors.purple.shade700,
                                    size: 18.sp,
                                  ),
                                  SizedBox(width: 8.w),
                                  Expanded(
                                    child: Text(
                                      'Account Settings',
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: TextStyle(
                                        fontSize: 14.sp,
                                        fontWeight: FontWeight.bold,
                                        color: isDark
                                            ? Colors.purple.shade200
                                            : Colors.purple.shade800,
                                      ),
                                    ),
                                  ),
                                  Icon(
                                    Icons.arrow_forward_ios,
                                    size: 12.sp,
                                    color: isDark
                                        ? Colors.purple.shade200
                                        : Colors.purple.shade700,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                        SizedBox(height: 6.h),
                        Material(
                          color: Colors.cyan.withValues(alpha: 0.12),
                          borderRadius: BorderRadius.circular(12.r),
                          child: InkWell(
                            borderRadius: BorderRadius.circular(12.r),
                            onTap: () {},
                            child: Padding(
                              padding: EdgeInsets.symmetric(
                                horizontal: 10.w,
                                vertical: 8.h,
                              ),
                              child: Row(
                                children: [
                                  Icon(
                                    Icons.language,
                                    color: isDark
                                        ? Colors.cyan.shade200
                                        : Colors.cyan.shade700,
                                    size: 18.sp,
                                  ),
                                  SizedBox(width: 8.w),
                                  Expanded(
                                    child: Text(
                                      'Language',
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: TextStyle(
                                        fontSize: 14.sp,
                                        fontWeight: FontWeight.bold,
                                        color: isDark
                                            ? Colors.cyan.shade200
                                            : Colors.cyan.shade800,
                                      ),
                                    ),
                                  ),
                                  Icon(
                                    Icons.arrow_forward_ios,
                                    size: 12.sp,
                                    color: isDark
                                        ? Colors.cyan.shade200
                                        : Colors.cyan.shade700,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(height: 3.h),
              ListTile(
                contentPadding: EdgeInsets.symmetric(horizontal: 12.w),
                leading: Icon(
                  _isSoundOn ? Icons.volume_up : Icons.volume_off,
                  color: _isSoundOn ? Colors.green.shade400 : Colors.grey,
                ),
                title: Text(
                  'Sound',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 18.sp,
                    color: textColor,
                  ),
                ),
                trailing: Switch(
                  value: _isSoundOn,
                  activeThumbColor: Colors.green.shade300,
                  activeTrackColor: Colors.green.shade300.withValues(
                    alpha: 0.4,
                  ),
                  onChanged: (newValue) {
                    setState(() {
                      _isSoundOn = newValue;
                    });
                  },
                ),
              ),
              SizedBox(height: 3.h),
              ListTile(
                contentPadding: EdgeInsets.symmetric(horizontal: 12.w),
                leading: Icon(
                  _isVibrationOn ? Icons.vibration_outlined : Icons.smartphone,
                  color: _isVibrationOn ? Colors.orange.shade400 : Colors.grey,
                ),
                title: Text(
                  'Vibration',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 18.sp,
                    color: textColor,
                  ),
                ),
                trailing: Switch(
                  value: _isVibrationOn,
                  activeThumbColor: Colors.orange.shade300,
                  activeTrackColor: Colors.orange.shade300.withValues(
                    alpha: 0.4,
                  ),
                  onChanged: (newValue) {
                    setState(() {
                      _isVibrationOn = newValue;
                    });
                  },
                ),
              ),
              SizedBox(height: 3.h),
              ListTile(
                contentPadding: EdgeInsets.symmetric(horizontal: 12.w),
                leading: Icon(
                  _isNotificationOn
                      ? Icons.notifications_active
                      : Icons.notification_important,
                  color: _isNotificationOn ? Colors.blue.shade400 : Colors.grey,
                ),
                title: Text(
                  'Notifications',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 18.sp,
                    color: textColor,
                  ),
                ),
                trailing: Switch(
                  value: _isNotificationOn,
                  activeThumbColor: Colors.blue.shade300,
                  activeTrackColor: Colors.blue.shade300.withValues(alpha: 0.4),
                  onChanged: (newValue) {
                    setState(() {
                      _isNotificationOn = newValue;
                    });
                  },
                ),
              ),
              Divider(
                thickness: 1.h,
                color: Colors.blueGrey.withValues(alpha: 0.2),
              ),
              ListTile(
                visualDensity: VisualDensity.compact,
                onTap: () {},
                leading: Icon(
                  Icons.privacy_tip_outlined,
                  color: isDark ? Colors.blue.shade200 : Colors.indigo,
                ),
                title: Text(
                  'Privacy Policy',
                  style: TextStyle(fontSize: 16.sp, color: textColor),
                ),
                trailing: Icon(
                  Icons.arrow_forward_ios,
                  size: 16.sp,
                  color: isDark ? Colors.blue.shade200 : Colors.indigo,
                ),
              ),
              ListTile(
                visualDensity: VisualDensity.compact,
                onTap: () {},
                leading: Icon(
                  Icons.description_outlined,
                  color: isDark ? Colors.blue.shade200 : Colors.indigo,
                ),
                title: Text(
                  'Terms & Conditions',
                  style: TextStyle(fontSize: 16.sp, color: textColor),
                ),
                trailing: Icon(
                  Icons.arrow_forward_ios,
                  size: 16.sp,
                  color: isDark ? Colors.blue.shade200 : Colors.indigo,
                ),
              ),
              ListTile(
                visualDensity: VisualDensity.compact,
                onTap: () {},
                leading: Icon(
                  Icons.support_agent,
                  color: isDark ? Colors.blue.shade200 : Colors.indigo,
                ),
                title: Text(
                  'Contact Us',
                  style: TextStyle(fontSize: 16.sp, color: textColor),
                ),
                trailing: Icon(
                  Icons.arrow_forward_ios,
                  size: 16.sp,
                  color: isDark ? Colors.blue.shade200 : Colors.indigo,
                ),
              ),
              ListTile(
                visualDensity: VisualDensity.compact,
                onTap: () {},
                leading: Icon(
                  Icons.chat_bubble_outline,
                  color: isDark ? Colors.blue.shade200 : Colors.indigo,
                ),
                title: Text(
                  'Talk to support',
                  style: TextStyle(fontSize: 16.sp, color: textColor),
                ),
                trailing: Icon(
                  Icons.arrow_forward_ios,
                  size: 16.sp,
                  color: isDark ? Colors.blue.shade200 : Colors.indigo,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
