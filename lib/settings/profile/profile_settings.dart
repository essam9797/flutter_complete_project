import 'package:flutter/material.dart';
import 'package:flutter_application_3/models/profile_model.dart';
import 'package:flutter_application_3/widgets/pop_up_page.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProfileSettings extends StatefulWidget {
  const ProfileSettings({super.key});

  @override
  State<ProfileSettings> createState() => _ProfileSettingsState();
}

class _ProfileSettingsState extends State<ProfileSettings> {
  ProfileModel _profile = ProfileModel(
    name: 'Essam',
    streak: 1,
    friendsCount: 0,
  );

  @override
  Widget build(BuildContext context) {
    final avatarUrl = _profile.avatarUrl;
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
              _profile.name,
              style: TextStyle(
                fontSize: 20.sp,
                fontWeight: FontWeight.bold,
                color: isDark ? Colors.amber.shade200 : Colors.indigo,
              ),
            ),
            SizedBox(width: 4.sp),
            IconButton(
              onPressed: () => _showNameDialog(),
              icon: Icon(
                Icons.edit,
                color: isDark ? Colors.redAccent.shade100 : Colors.indigo,
              ),
            ),
          ],
        ),
        centerTitle: true,
        backgroundColor: appBarBg,
        elevation: 4.h,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(bottom: Radius.circular(16.r)),
        ),
      ),
      body: Column(
        children: [
          SizedBox(height: 16.h),
          Center(
            child: CircleAvatar(
              radius: 75.r,
              backgroundColor: Colors.indigo.withValues(alpha: 0.15),
              backgroundImage: (avatarUrl != null && avatarUrl.isNotEmpty)
                  ? NetworkImage(avatarUrl)
                  : null,
              child: Icon(Icons.person, size: 75.sp, color: Colors.indigo),
            ),
          ),
          SizedBox(height: 8.h),
          TextButton(
            onPressed: () {},
            child: Text(
              'Change image',
              style: TextStyle(
                fontSize: 18.sp,
                fontWeight: FontWeight.bold,
                color: Colors.green.shade400,
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showNameDialog() {
    showDialog(
      context: context,
      builder: (dialogContext) {
        return PopUpPage(
          title: 'Edit Name',
          message: "Note: Once you change your name, you can't change it again for 3 months.",
          hasInput: true,
          onConfirm: (newName, _, _) {
            showDialog<bool>(
              context: dialogContext,
              builder: (confirmContext) {
                return PopUpPage(
                  title: 'Confirm Name Change',
                  message:
                      "Are you sure you want to save the new name \"$newName\"? Once you change your name, you cannot change it again for 3 months.",
                  onConfirm: (_, _, _) {
                    Navigator.pop(confirmContext, true);
                    return false;
                  },
                );
              },
            ).then((confirmed) {
              if (confirmed == true && mounted) {
                setState(() {
                  _profile = _profile.copyWith(name: newName);
                });
                if (dialogContext.mounted) {
                  Navigator.pop(dialogContext);
                }
              }
            });
            return false;
          },
        );
      },
    );
  }
}
