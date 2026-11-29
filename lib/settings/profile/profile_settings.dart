import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_application_3/models/profile_model.dart';
import 'package:flutter_application_3/widgets/edit_field_dialog.dart';
import 'package:flutter_application_3/widgets/confirm_dialog.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart';
import 'package:flutter/services.dart';
import 'package:image_cropper/image_cropper.dart';

class ProfileSettings extends StatefulWidget {
  const ProfileSettings({super.key});

  @override
  State<ProfileSettings> createState() => _ProfileSettingsState();
}

class _ProfileSettingsState extends State<ProfileSettings> {
  ProfileModel _profile = ProfileModel(
    name: 'Essam',
    streak: 1,
    highestStreak: 1,
    followersCount: 0,
    followingCount: 0,
  );

  final TextEditingController _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _showFollowListSheet({
    required bool isFollowing,
    required bool isDark,
    required Color titleColor,
    required Color primaryAccent,
  }) {
    final followedUsers = _suggestedFriends
        .where((friend) => friend['followed'] == true)
        .toList();

    showModalBottomSheet(
      context: context,
      backgroundColor: isDark ? const Color(0xFF171C22) : Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
      ),
      builder: (sheetContext) {
        return SafeArea(
          child: SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.fromLTRB(20.w, 16.h, 20.w, 24.h),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    isFollowing ? 'Following' : 'Followers',
                    style: TextStyle(
                      fontSize: 24.sp,
                      fontWeight: FontWeight.bold,
                      color: titleColor,
                    ),
                  ),
                  SizedBox(height: 12.h),
                  if (!isFollowing)
                    Padding(
                      padding: EdgeInsets.symmetric(vertical: 16.h),
                      child: Text(
                        'No followers yet.',
                        style: TextStyle(fontSize: 24.sp, color: primaryAccent),
                      ),
                    )
                  else if (followedUsers.isEmpty)
                    Padding(
                      padding: EdgeInsets.symmetric(vertical: 16.h),
                      child: Text(
                        'You are not following anyone yet.',
                        style: TextStyle(fontSize: 20.sp, color: primaryAccent),
                      ),
                    )
                  else
                    ...followedUsers.map(
                      (friend) => ListTile(
                        leading: CircleAvatar(
                          radius: 30.r,
                          backgroundColor: primaryAccent.withValues(
                            alpha: 0.14,
                          ),
                          child: Text(
                            friend['name'].toString()[0].toUpperCase(),
                            style: TextStyle(
                              color: primaryAccent,
                              fontWeight: FontWeight.bold,
                              fontSize: 20.sp,
                            ),
                          ),
                        ),
                        title: Text(
                          friend['name'].toString(),
                          style: TextStyle(color: titleColor, fontSize: 20.sp),
                        ),
                        subtitle: Text(
                          friend['handle'].toString(),
                          style: TextStyle(fontSize: 14.sp),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  final List _suggestedFriends = [
    {'name': 'Omar Al-Hasan', 'handle': '@omar_h', 'followed': false},
    {'name': 'Lina Mansour', 'handle': '@lina_m', 'followed': false},
    {'name': 'Tariq Darwish', 'handle': '@tariq_d', 'followed': false},
    {'name': 'Nour Khalil', 'handle': '@nour_k', 'followed': false},
  ];

  void _showAddFriendsSheet(
    bool isDark,
    Color titleColor,
    Color primaryAccent,
  ) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: isDark ? const Color(0xFF171C22) : Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
      ),
      builder: (sheetContext) {
        final bottomInset = MediaQuery.of(sheetContext).viewInsets.bottom;
        return SafeArea(
          child: Padding(
            padding: EdgeInsets.fromLTRB(20.w, 16.h, 20.w, 16.h + bottomInset),
            child: StatefulBuilder(
              builder: (sheetBuilderContext, setSheetState) {
                final query = _searchController.text.trim().toLowerCase();
                final filteredFriends = _suggestedFriends.where((friend) {
                  final name = friend['name'].toString().toLowerCase();
                  final handle = friend['handle'].toString().toLowerCase();
                  return name.contains(query) || handle.contains(query);
                }).toList();

                return Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 40.w,
                      height: 4.h,
                      decoration: BoxDecoration(
                        color: isDark ? Colors.white24 : Colors.black12,
                        borderRadius: BorderRadius.circular(8.r),
                      ),
                    ),
                    SizedBox(height: 14.h),
                    Text(
                      'Add friends',
                      style: TextStyle(
                        fontSize: 18.sp,
                        fontWeight: FontWeight.bold,
                        color: titleColor,
                      ),
                    ),
                    SizedBox(height: 10.h),
                    TextField(
                      controller: _searchController,
                      decoration: InputDecoration(
                        hintText: 'Search by username or name',
                        hintStyle: TextStyle(
                          color: isDark
                              ? Colors.grey.shade400
                              : const Color.fromARGB(255, 117, 117, 117),
                          fontSize: 13.sp,
                        ),
                      ),
                      onChanged: (value) => setSheetState(() {}),
                    ),
                    SizedBox(height: 12.h),
                    Row(
                      children: [
                        Expanded(
                          child: Material(
                            color: primaryAccent.withValues(alpha: 0.12),
                            borderRadius: BorderRadius.circular(12.r),
                            child: InkWell(
                              borderRadius: BorderRadius.circular(12.r),
                              onTap: () async {
                                final messenger = ScaffoldMessenger.of(context);
                                await Clipboard.setData(
                                  ClipboardData(
                                    text:
                                        'https://app.example.com/u/${Uri.encodeComponent(_profile.name.toLowerCase())}',
                                  ),
                                );
                                if (!mounted) return;
                                messenger.showSnackBar(
                                  const SnackBar(
                                    content: Text('Profile link copied!'),
                                  ),
                                );
                              },
                              child: Padding(
                                padding: EdgeInsets.symmetric(
                                  horizontal: 10.w,
                                  vertical: 8.h,
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(
                                      Icons.share_rounded,
                                      fontWeight: FontWeight.bold,
                                      size: 18.sp,
                                      color: titleColor,
                                    ),
                                    SizedBox(width: 8.w),
                                    Text(
                                      'Share link',
                                      style: TextStyle(
                                        fontSize: 18.sp,
                                        fontWeight: FontWeight.bold,
                                        color: primaryAccent,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                        SizedBox(width: 10.w),
                        Expanded(
                          child: Material(
                            color: primaryAccent.withValues(alpha: 0.12),
                            borderRadius: BorderRadius.circular(12.r),
                            child: InkWell(
                              borderRadius: BorderRadius.circular(12.r),
                              onTap: () {
                                final username =
                                    '@${_profile.name.trim().toLowerCase().replaceAll(' ', '_')}';
                                showDialog(
                                  context: context,
                                  builder: (dialogContext) {
                                    return AlertDialog(
                                      backgroundColor: isDark
                                          ? const Color(0xFF171C22)
                                          : Colors.white,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(
                                          20.r,
                                        ),
                                      ),
                                      title: Text(
                                        'Profile QR Code',
                                        textAlign: TextAlign.center,
                                        style: TextStyle(
                                          fontSize: 18.sp,
                                          fontWeight: FontWeight.bold,
                                          color: titleColor,
                                        ),
                                      ),
                                      content: Column(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Container(
                                            padding: EdgeInsets.all(16.w),
                                            decoration: BoxDecoration(
                                              color: primaryAccent.withValues(
                                                alpha: 0.1,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(16.r),
                                            ),
                                            child: Icon(
                                              Icons.qr_code_2_rounded,
                                              size: 130.sp,
                                              color: primaryAccent,
                                            ),
                                          ),
                                          SizedBox(height: 12.h),
                                          Text(
                                            username,
                                            style: TextStyle(
                                              fontSize: 16.sp,
                                              fontWeight: FontWeight.w600,
                                              color: titleColor,
                                            ),
                                          ),
                                        ],
                                      ),
                                      actions: [
                                        TextButton(
                                          onPressed: () =>
                                              Navigator.pop(dialogContext),
                                          child: Text(
                                            'Close',
                                            style: TextStyle(
                                              color: primaryAccent,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ),
                                      ],
                                    );
                                  },
                                );
                              },
                              child: Padding(
                                padding: EdgeInsets.symmetric(
                                  horizontal: 10.w,
                                  vertical: 8.h,
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(
                                      Icons.qr_code_2_rounded,
                                      fontWeight: FontWeight.bold,
                                      size: 18.sp,
                                      color: titleColor,
                                    ),
                                    SizedBox(width: 8.w),
                                    Text(
                                      'QR code',
                                      style: TextStyle(
                                        fontSize: 18.sp,
                                        fontWeight: FontWeight.bold,
                                        color: primaryAccent,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 10.h),
                    Expanded(
                      child: AnimatedSwitcher(
                        duration: const Duration(milliseconds: 180),
                        child: filteredFriends.isEmpty
                            ? Center(
                                key: const ValueKey('empty_friends'),
                                child: Text(
                                  'No matching friends',
                                  style: TextStyle(
                                    fontSize: 14.sp,
                                    color: isDark
                                        ? Colors.grey.shade400
                                        : Colors.grey.shade600,
                                  ),
                                ),
                              )
                            : ListView.builder(
                                key: ValueKey(
                                  'friends_${filteredFriends.length}',
                                ),
                                keyboardDismissBehavior:
                                    ScrollViewKeyboardDismissBehavior.onDrag,
                                itemCount: filteredFriends.length,
                                itemBuilder: (context, index) {
                                  final friend = filteredFriends[index];
                                  final isFollowed = friend['followed'] == true;
                                  return ListTile(
                                    leading: CircleAvatar(
                                      radius: 25.r,
                                      backgroundColor: primaryAccent.withValues(
                                        alpha: 0.14,
                                      ),
                                      child: Text(
                                        friend['name']
                                                .toString()
                                                .trim()
                                                .isNotEmpty
                                            ? friend['name']
                                                  .toString()
                                                  .trim()[0]
                                                  .toUpperCase()
                                            : '?',
                                        style: TextStyle(
                                          color: primaryAccent,
                                          fontWeight: FontWeight.bold,
                                          fontSize: 18.sp,
                                        ),
                                      ),
                                    ),
                                    title: Text(
                                      friend['name'].toString(),
                                      style: TextStyle(
                                        fontSize: 14.sp,
                                        color: titleColor,
                                      ),
                                    ),
                                    subtitle: Text(friend['handle'].toString()),
                                    trailing: TextButton(
                                      onPressed: () {
                                        final nextFollowed = !isFollowed;
                                        friend['followed'] = nextFollowed;
                                        final delta = nextFollowed ? 1 : -1;
                                        final nextCount =
                                            (_profile.followingCount + delta)
                                                .clamp(0, 999999);

                                        setState(() {
                                          _profile = _profile.copyWith(
                                            followingCount: nextCount,
                                          );
                                        });
                                        setSheetState(() {});
                                      },
                                      child: Text(
                                        isFollowed ? 'Following' : 'Follow',
                                        style: TextStyle(
                                          fontSize: 18.sp,
                                          color: primaryAccent,
                                        ),
                                      ),
                                    ),
                                  );
                                },
                              ),
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        );
      },
    );
  }

  final ImagePicker _picker = ImagePicker();

  ImageProvider? _buildAvatarImage(String? avatarUrl) {
    if (avatarUrl == null || avatarUrl.isEmpty) {
      return null;
    }
    if (avatarUrl.startsWith('http://') || avatarUrl.startsWith('https://')) {
      return NetworkImage(avatarUrl);
    }
    return FileImage(File(avatarUrl));
  }

  Future<void> _pickImage(ImageSource source) async {
    final XFile? picked = await _picker.pickImage(source: source);
    if (picked == null || !mounted) return;

    final CroppedFile? cropped = await ImageCropper().cropImage(
      sourcePath: picked.path,
      aspectRatio: const CropAspectRatio(ratioX: 1, ratioY: 1),
      uiSettings: [
        AndroidUiSettings(
          toolbarTitle: 'Crop Profile Image',
          lockAspectRatio: false,
        ),
        IOSUiSettings(title: 'Crop Profile Image'),
      ],
    );

    if (cropped == null || !mounted) return;
    setState(() {
      _profile = _profile.copyWith(avatarUrl: cropped.path);
    });
  }

  Widget _buildSourceOption({
    required BuildContext sheetContext,
    required IconData icon,
    required String label,
    required Color accentColor,
    required bool isDark,
    required VoidCallback onSelected,
  }) {
    final cardBg = isDark ? const Color(0xFF1F262E) : const Color(0xFFF3F6F9);
    final borderColor = accentColor.withValues(alpha: isDark ? 0.45 : 0.3);

    return Expanded(
      child: Material(
        color: cardBg,
        borderRadius: BorderRadius.circular(16.r),
        child: InkWell(
          borderRadius: BorderRadius.circular(16.r),
          onTap: () {
            Navigator.pop(sheetContext);
            onSelected();
          },
          child: Container(
            padding: EdgeInsets.symmetric(vertical: 14.h, horizontal: 12.w),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16.r),
              border: Border.all(color: borderColor, width: 1.2),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  padding: EdgeInsets.all(14.w),
                  decoration: BoxDecoration(
                    color: accentColor.withValues(alpha: 0.14),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(icon, size: 30.sp, color: accentColor),
                ),
                SizedBox(height: 10.h),
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 15.sp,
                    fontWeight: FontWeight.w600,
                    color: isDark ? Colors.white : Colors.black87,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _showImageSourceSheet(
    bool isDark,
    Color primaryAccent,
    Color secondaryAccent,
  ) {
    showModalBottomSheet(
      context: context,
      backgroundColor: isDark ? const Color(0xFF171C22) : Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
      ),
      builder: (sheetContext) {
        return SafeArea(
          child: Padding(
            padding: EdgeInsets.fromLTRB(20.w, 16.h, 20.w, 24.h),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 40.w,
                  height: 4.h,
                  decoration: BoxDecoration(
                    color: isDark ? Colors.white24 : Colors.black12,
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                ),
                SizedBox(height: 14.h),
                Text(
                  'Choose image source',
                  style: TextStyle(
                    fontSize: 17.sp,
                    fontWeight: FontWeight.bold,
                    color: isDark ? Colors.white : Colors.black87,
                  ),
                ),
                SizedBox(height: 18.h),
                Row(
                  children: [
                    _buildSourceOption(
                      sheetContext: sheetContext,
                      icon: Icons.camera_alt_rounded,
                      label: 'Camera',
                      accentColor: secondaryAccent,
                      isDark: isDark,
                      onSelected: () => _pickImage(ImageSource.camera),
                    ),
                    SizedBox(width: 14.w),
                    _buildSourceOption(
                      sheetContext: sheetContext,
                      icon: Icons.photo_library_rounded,
                      label: 'Gallery',
                      accentColor: primaryAccent,
                      isDark: isDark,
                      onSelected: () => _pickImage(ImageSource.gallery),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bgColor = isDark ? const Color(0xFF0F1318) : const Color(0xFFF8FAFC);
    final titleColor = isDark ? Colors.amber.shade200 : const Color(0xFF1E3A5F);
    final primaryAccent = isDark
        ? const Color(0xFF2DD4BF)
        : const Color(0xFF0F766E);
    final secondaryAccent = isDark
        ? const Color(0xFF60A5FA)
        : const Color(0xFF1D4ED8);
    final labelColor = isDark
        ? Colors.white.withValues(alpha: 0.85)
        : const Color(0xFF334155);
    final flameColor = isDark ? Colors.orangeAccent : Colors.deepOrange;

    final avatarImage = _buildAvatarImage(_profile.avatarUrl);

    return Scaffold(
      backgroundColor: bgColor,
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(vertical: 20.h),
        child: Column(
          children: [
            Center(
              child: Container(
                padding: EdgeInsets.all(3.w),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: primaryAccent.withValues(alpha: 0.45),
                    width: 2,
                  ),
                ),
                child: CircleAvatar(
                  radius: 72.r,
                  backgroundColor: primaryAccent.withValues(alpha: 0.12),
                  backgroundImage: avatarImage,
                  child: avatarImage == null
                      ? Icon(
                          Icons.person_rounded,
                          size: 72.sp,
                          color: primaryAccent,
                        )
                      : null,
                ),
              ),
            ),
            SizedBox(height: 8.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(width: 28.w),
                Text(
                  _profile.name,
                  style: TextStyle(
                    fontSize: 22.sp,
                    fontWeight: FontWeight.bold,
                    color: titleColor,
                  ),
                ),
                SizedBox(width: 2.w),
                IconButton(
                  onPressed: _showNameDialog,
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                  icon: Icon(
                    Icons.edit_rounded,
                    size: 19.sp,
                    color: primaryAccent,
                  ),
                ),
              ],
            ),
            SizedBox(height: 2.h),
            TextButton(
              onPressed: () =>
                  _showImageSourceSheet(isDark, primaryAccent, secondaryAccent),
              child: Text(
                'Change image',
                style: TextStyle(
                  fontSize: 17.sp,
                  fontWeight: FontWeight.bold,
                  color: primaryAccent,
                ),
              ),
            ),
            SizedBox(height: 14.h),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: Row(
                children: [
                  Expanded(
                    child: Material(
                      color: primaryAccent.withValues(
                        alpha: isDark ? 0.12 : 0.09,
                      ),
                      borderRadius: BorderRadius.circular(14.r),
                      child: InkWell(
                        borderRadius: BorderRadius.circular(14.r),
                        onTap: () => _showFollowListSheet(
                          isFollowing: false,
                          isDark: isDark,
                          titleColor: titleColor,
                          primaryAccent: primaryAccent,
                        ),
                        child: Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: 12.w,
                            vertical: 10.h,
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                '${_profile.followersCount}',
                                style: TextStyle(
                                  fontSize: 20.sp,
                                  fontWeight: FontWeight.bold,
                                  color: titleColor,
                                ),
                              ),
                              SizedBox(width: 8.w),
                              Flexible(
                                child: Text(
                                  'Followers',
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    fontSize: 15.sp,
                                    fontWeight: FontWeight.w600,
                                    color: primaryAccent,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: 12.w),
                  Expanded(
                    child: Material(
                      color: primaryAccent.withValues(
                        alpha: isDark ? 0.12 : 0.09,
                      ),
                      borderRadius: BorderRadius.circular(14.r),
                      child: InkWell(
                        borderRadius: BorderRadius.circular(14.r),
                        onTap: () => _showFollowListSheet(
                          isFollowing: true,
                          isDark: isDark,
                          titleColor: titleColor,
                          primaryAccent: primaryAccent,
                        ),
                        child: Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: 12.w,
                            vertical: 10.h,
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                '${_profile.followingCount}',
                                style: TextStyle(
                                  fontSize: 20.sp,
                                  fontWeight: FontWeight.bold,
                                  color: titleColor,
                                ),
                              ),
                              SizedBox(width: 8.w),
                              Flexible(
                                child: Text(
                                  'Following',
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    fontSize: 15.sp,
                                    fontWeight: FontWeight.w600,
                                    color: primaryAccent,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 18.h),
            InkWell(
              borderRadius: BorderRadius.circular(12.r),
              onTap: () =>
                  _showAddFriendsSheet(isDark, titleColor, primaryAccent),
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'Add friends',
                      style: TextStyle(
                        fontSize: 20.sp,
                        fontWeight: FontWeight.bold,
                        color: primaryAccent,
                      ),
                    ),
                    SizedBox(width: 8.w),
                    Icon(
                      Icons.person_add_alt_1_rounded,
                      size: 23.sp,
                      color: titleColor,
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 16.h),
            Divider(
              indent: 48.w,
              endIndent: 48.w,
              thickness: 1,
              color: isDark ? Colors.white10 : Colors.black12,
            ),
            SizedBox(height: 14.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.local_fire_department_rounded,
                  size: 24.sp,
                  color: flameColor,
                ),
                SizedBox(width: 8.w),
                Text(
                  'Daily Activity',
                  style: TextStyle(
                    fontSize: 20.sp,
                    fontWeight: FontWeight.w600,
                    color: labelColor,
                  ),
                ),
                SizedBox(width: 4.w),
                Text(
                  '${_profile.streak}',
                  style: TextStyle(
                    fontSize: 22.sp,
                    fontWeight: FontWeight.bold,
                    color: titleColor,
                  ),
                ),
              ],
            ),
            SizedBox(height: 12.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.local_fire_department_rounded,
                  size: 24.sp,
                  color: flameColor,
                ),
                SizedBox(width: 8.w),
                Text(
                  'Highest Activity',
                  style: TextStyle(
                    fontSize: 20.sp,
                    fontWeight: FontWeight.w600,
                    color: labelColor,
                  ),
                ),
                SizedBox(width: 4.w),
                Text(
                  '${_profile.highestStreak}',
                  style: TextStyle(
                    fontSize: 22.sp,
                    fontWeight: FontWeight.bold,
                    color: titleColor,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _showNameDialog() {
    showDialog(
      context: context,
      builder: (dialogContext) => EditFieldDialog(
        title: 'Edit Name',
        fieldLabel: 'Name',
        currentValue: _profile.name,
        emptyErrorText: 'Please enter a name',
        onSave: (newName) {
          showDialog(
            context: dialogContext,
            builder: (confirmContext) => ConfirmDialog(
              title: 'Confirm Name Change',
              message: 'Are you sure you want to save "$newName"?',
              confirmText: 'Confirm',
              onConfirm: () {
                setState(() {
                  _profile = ProfileModel(
                    name: newName,
                    streak: _profile.streak,
                  );
                });
              },
            ),
          );
        },
      ),
    );
  }
}
