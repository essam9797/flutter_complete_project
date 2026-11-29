import 'package:flutter/material.dart';
import 'package:flutter_application_3/widgets/confirm_dialog.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_application_3/widgets/confirm_dialog.dart';
import 'package:flutter_application_3/widgets/edit_field_dialog.dart';
import 'package:flutter_application_3/widgets/change_password_dialog.dart';

class AccountSettings extends StatefulWidget {
  const AccountSettings({super.key});

  @override
  State<AccountSettings> createState() => _AccountSettingsState();
}

class _AccountSettingsState extends State<AccountSettings> {
  Widget _buildSectionDivider(String title, bool isDark) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 22.w),
      child: Row(
        children: [
          Expanded(
            child: Divider(
              thickness: 0.8.h,
              color: isDark ? Colors.white12 : Colors.black12,
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 10.w),
            child: Text(
              title,
              style: TextStyle(
                fontSize: 12.sp,
                fontWeight: FontWeight.w600,
                color: isDark ? Colors.grey.shade400 : Colors.grey.shade600,
              ),
            ),
          ),
          Expanded(
            child: Divider(
              thickness: 0.8.h,
              color: isDark ? Colors.white12 : Colors.black12,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoCard({
    required String label,
    required String value,
    required bool isDark,
    required Color primaryAccent,
    required Color secondaryAccent,
    VoidCallback? onTap,
  }) {
    final cardBg = isDark ? Colors.white.withValues(alpha: 0.03) : Colors.white;
    final borderColor = isDark
        ? secondaryAccent.withValues(alpha: 0.32)
        : secondaryAccent.withValues(alpha: 0.16);

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 22.w, vertical: 3.5.h),
      child: Material(
        color: cardBg,
        borderRadius: BorderRadius.circular(22.r),
        child: InkWell(
          borderRadius: BorderRadius.circular(22.r),
          onTap: onTap,
          child: Container(
            width: double.infinity,
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 7.5.h),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(22.r),
              border: Border.all(color: borderColor, width: 1.w),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        label,
                        style: TextStyle(
                          fontSize: 11.sp,
                          fontWeight: FontWeight.w500,
                          color: primaryAccent,
                        ),
                      ),
                      SizedBox(height: 1.h),
                      Text(
                        value,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 15.sp,
                          fontWeight: FontWeight.w700,
                          color: secondaryAccent,
                        ),
                      ),
                    ],
                  ),
                ),
                if (onTap != null) ...[
                  SizedBox(width: 6.w),
                  Icon(
                    Icons.chevron_right,
                    size: 16.sp,
                    color: secondaryAccent.withValues(alpha: 0.85),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildActionCard({
    required String title,
    required IconData icon,
    required bool isDark,
    required Color accentColor,
    required VoidCallback onTap,
    bool isDanger = false,
  }) {
    final cardBg = isDanger
        ? Colors.red.withValues(alpha: isDark ? 0.10 : 0.06)
        : (isDark ? Colors.white.withValues(alpha: 0.03) : Colors.white);
    final borderColor = isDanger
        ? Colors.red.withValues(alpha: isDark ? 0.36 : 0.25)
        : accentColor.withValues(alpha: isDark ? 0.26 : 0.16);
    final iconBadgeBg = isDanger
        ? Colors.red.withValues(alpha: isDark ? 0.18 : 0.12)
        : accentColor.withValues(alpha: isDark ? 0.15 : 0.10);
    final iconColor = isDanger ? Colors.redAccent : accentColor;
    final textColor = isDanger
        ? (isDark ? Colors.red.shade200 : Colors.red.shade700)
        : (isDark ? Colors.white : const Color(0xFF1E3A5F));

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 22.w, vertical: 3.5.h),
      child: Material(
        color: cardBg,
        borderRadius: BorderRadius.circular(22.r),
        child: InkWell(
          borderRadius: BorderRadius.circular(22.r),
          onTap: onTap,
          child: Container(
            width: double.infinity,
            padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 7.h),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(22.r),
              border: Border.all(color: borderColor, width: 1.w),
            ),
            child: Row(
              children: [
                Container(
                  padding: EdgeInsets.all(6.5.w),
                  decoration: BoxDecoration(
                    color: iconBadgeBg,
                    borderRadius: BorderRadius.circular(10.r),
                  ),
                  child: Icon(icon, size: 16.sp, color: iconColor),
                ),
                SizedBox(width: 12.w),
                Expanded(
                  child: Text(
                    title,
                    style: TextStyle(
                      fontSize: 15.sp,
                      fontWeight: FontWeight.w700,
                      color: textColor,
                    ),
                  ),
                ),
                if (isDanger)
                  Icon(
                    Icons.chevron_right,
                    size: 16.sp,
                    color: iconColor.withValues(alpha: 0.85),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  String _phoneNumber = '0123456789';
  String _email = 'user.1950@example.com';

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bgColor = isDark ? const Color(0xFF0B0E14) : const Color(0xFFF8FAFC);
    final primaryAccent = isDark
        ? const Color.fromARGB(255, 238, 163, 251)
        : Colors.purpleAccent.shade700;
    final secondaryAccent = isDark
        ? Colors.amber.shade200
        : const Color(0xFF1E3A5F);

    return Scaffold(
      backgroundColor: bgColor,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(vertical: 10.h),
          child: Column(
            children: [
              Text(
                'Account Settings',
                style: TextStyle(
                  fontSize: 19.sp,
                  fontWeight: FontWeight.bold,
                  color: secondaryAccent,
                ),
              ),
              SizedBox(height: 8.h),
              _buildSectionDivider('Account Info', isDark),
              SizedBox(height: 4.h),
              _buildInfoCard(
                label: 'User Name',
                value: 'data',
                isDark: isDark,
                primaryAccent: primaryAccent,
                secondaryAccent: secondaryAccent,
              ),
              _buildInfoCard(
                label: 'Name Account',
                value: 'data',
                isDark: isDark,
                primaryAccent: primaryAccent,
                secondaryAccent: secondaryAccent,
              ),
              _buildInfoCard(
                label: 'Phone Number',
                value: _phoneNumber,
                isDark: isDark,
                primaryAccent: primaryAccent,
                secondaryAccent: secondaryAccent,
                onTap: () {
                  showDialog(
                    context: context,
                    builder: (context) => EditFieldDialog(
                      title: 'Change Phone Number',
                      fieldLabel: 'New Phone Number',
                      currentValue: _phoneNumber,
                      keyboardType: TextInputType.phone,
                      emptyErrorText: 'Please enter a phone number',
                      onSave: (newPhone) {
                        setState(() => _phoneNumber = newPhone);
                      },
                    ),
                  );
                },
              ),
              _buildInfoCard(
                label: 'Email',
                value: _email,
                isDark: isDark,
                primaryAccent: primaryAccent,
                secondaryAccent: secondaryAccent,
                onTap: () {
                  showDialog(
                    context: context,
                    builder: (context) => EditFieldDialog(
                      title: 'Change Email',
                      fieldLabel: 'New Email',
                      currentValue: _email,
                      keyboardType: TextInputType.emailAddress,
                      emptyErrorText: 'Please enter an email',
                      onSave: (newemail) {
                        setState(() => _email = newemail);
                      },
                    ),
                  );
                },
              ),
              SizedBox(height: 6.h),
              _buildSectionDivider('Security', isDark),
              SizedBox(height: 4.h),
              _buildActionCard(
                title: 'Change Password',
                icon: Icons.lock_outline,
                isDark: isDark,
                accentColor: primaryAccent,
                onTap: () {
                  showDialog(
                    context: context,
                    builder: (context) => ChangePasswordDialog(
                      onConfirm:
                          (currentPassword, newPassword, confirmPassword) {
                            return true;
                          },
                    ),
                  );
                },
              ),
              SizedBox(height: 6.h),
              _buildSectionDivider('Account Actions', isDark),
              SizedBox(height: 4.h),
              _buildActionCard(
                title: 'Log Out',
                icon: Icons.logout,
                isDark: isDark,
                accentColor: secondaryAccent,
                onTap: () {
                  showDialog(
                    context: context,
                    builder: (context) => ConfirmDialog(
                      title: 'Log Out',
                      message:
                          'Are you sure you want to log out of your account?',
                      confirmText: 'Log Out',
                      onConfirm: () {},
                    ),
                  );
                },
              ),
              _buildActionCard(
                title: 'Delete Account',
                icon: Icons.delete_outline,
                isDark: isDark,
                accentColor: Colors.red,
                isDanger: true,
                onTap: () {
                  showDialog(
                    context: context,
                    builder: (context) => ConfirmDialog(
                      title: 'Delete Account',
                      message: 'Your account will be deactivated and scheduled for permanent deletion after 30 days. Logging back in within 30 days will cancel the deletion.',
                      confirmText: 'Delete',
                      confirmColor: Colors.red,
                      onConfirm: () {
                      },
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
