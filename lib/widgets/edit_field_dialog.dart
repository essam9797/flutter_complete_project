import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class EditFieldDialog extends StatefulWidget {
  final String title;
  final String fieldLabel;
  final String? currentValue;
  final TextInputType keyboardType;
  final String emptyErrorText;
  final ValueChanged<String> onSave;

  const EditFieldDialog({
    super.key,
    required this.title,
    required this.fieldLabel,
    required this.onSave,
    this.currentValue,
    this.keyboardType = TextInputType.text,
    this.emptyErrorText = 'This field cannot be empty',
  });

  @override
  State<EditFieldDialog> createState() => _EditFieldDialogState();
}

class _EditFieldDialogState extends State<EditFieldDialog> {
  late final TextEditingController _controller;
  String? _errorText;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.currentValue ?? '');
    _controller.addListener(() {
      setState(() {});
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final hasCurrent =
        widget.currentValue != null && widget.currentValue!.trim().isNotEmpty;

    return AlertDialog(
      backgroundColor: isDark ? const Color(0xFF1E2235) : Colors.indigo.shade50,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.r)),
      title: Text(widget.title),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (hasCurrent) ...[
            Text(
              'Current: ${widget.currentValue}',
              style: TextStyle(
                fontSize: 12.sp,
                color: isDark ? Colors.grey.shade400 : Colors.grey.shade700,
              ),
            ),
            SizedBox(height: 8.h),
          ],
          TextField(
            controller: _controller,
            keyboardType: widget.keyboardType,
            decoration: InputDecoration(
              labelText: widget.fieldLabel,
              suffixIcon: _controller.text.isNotEmpty
                  ? IconButton(
                      onPressed: () => _controller.clear(),
                      icon: const Icon(Icons.clear),
                    )
                  : null,
            ),
            onChanged: (_) {
              if (_errorText != null) {
                setState(() => _errorText = null);
              }
            },
          ),
          if (_errorText != null) ...[
            SizedBox(height: 6.h),
            Text(
              _errorText!,
              style: TextStyle(color: Colors.redAccent, fontSize: 12.sp),
            ),
          ],
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel', style: TextStyle(color: Colors.grey)),
        ),
        ElevatedButton(
          style: ElevatedButton.styleFrom(backgroundColor: Colors.indigo),
          onPressed: () {
            final value = _controller.text.trim();
            if (value.isEmpty) {
              setState(() => _errorText = widget.emptyErrorText);
              return;
            }
            widget.onSave(value);
            Navigator.pop(context);
          },
          child: const Text('Save', style: TextStyle(color: Colors.white)),
        ),
      ],
    );
  }
}
