import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PopUpPage extends StatefulWidget {
  final String? title;
  final String? message;
  final bool hasInput;
  final bool hasWordFields;
  final bool Function(String word, String meaning, String translation)?
  onConfirm;

  const PopUpPage({
    super.key,
    this.title,
    this.hasInput = false,
    this.message,
    this.onConfirm,
    this.hasWordFields = false,
  });

  @override
  State<PopUpPage> createState() => _PopUpPageState();
}

class _PopUpPageState extends State<PopUpPage> {
  String? _nameError;
  String? _wordError;
  final wordController = TextEditingController();
  final meaningController = TextEditingController();
  final translationController = TextEditingController();
  final nameController = TextEditingController();

  @override
  void dispose() {
    wordController.dispose();
    meaningController.dispose();
    translationController.dispose();
    nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return AlertDialog(
      backgroundColor: isDark ? const Color(0xFF1E2235) : Colors.indigo.shade50,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.r)),
      title: Text(widget.title ?? 'Edit Item'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (widget.message != null && widget.message!.isNotEmpty)
            Text(
              widget.message!,
              style: TextStyle(color: isDark ? Colors.white : Colors.black87),
            ),
          if (widget.hasInput == true)
            TextField(
              decoration: InputDecoration(labelText: 'Name'),
              controller: nameController,
              onChanged: (_) {
                if (_nameError != null) {
                  setState(() {
                    _nameError = null;
                  });
                }
              },
            ),
          if (_nameError != null) ...[
            SizedBox(height: 4.h),
            Text(
              _nameError!,
              style: TextStyle(color: Colors.redAccent, fontSize: 12.sp),
            ),
          ],
          if (widget.hasWordFields == true) ...[
            TextField(
              decoration: InputDecoration(labelText: 'Word'),
              controller: wordController,
              onChanged: (_) {
                if (_wordError != null) {
                  setState(() {
                    _wordError = null;
                  });
                }
              },
            ),
            if (_wordError != null) ...[
              SizedBox(height: 4.h),
              Text(
                _wordError!,
                style: TextStyle(color: Colors.redAccent, fontSize: 12.sp),
              ),
            ],
            SizedBox(height: 5.h),
            TextField(
              decoration: InputDecoration(labelText: 'Meaning'),
              controller: meaningController,
            ),
            SizedBox(height: 5.h),
            TextField(
              decoration: InputDecoration(labelText: 'Translation'),
              controller: translationController,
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
            final name = nameController.text.trim();
            if (widget.hasInput && name.isEmpty) {
              setState(() {
                _nameError = 'Please enter name first';
              });
              return;
            }
            if (_nameError != null) {
              setState(() {
                _nameError = null;
              });
            }
            final word = wordController.text.trim();
            if (widget.hasWordFields && word.isEmpty) {
              setState(() {
                _wordError = 'Please enter word first';
              });
              return;
            }
            if (_wordError != null) {
              setState(() {
                _wordError = null;
              });
            }
            final shouldClose =
                widget.onConfirm?.call(
                  widget.hasInput ? name : word,
                  meaningController.text.trim(),
                  translationController.text.trim(),
                ) ??
                true;
            if (shouldClose && context.mounted) {
              Navigator.pop(context);
            }
          },
          child: Text(
            (!widget.hasInput && !widget.hasWordFields) ? 'Confirm' : 'Save',
            style: const TextStyle(color: Colors.white),
          ),
        ),
      ],
    );
  }
}
