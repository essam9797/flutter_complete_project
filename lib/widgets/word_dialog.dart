import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class WordDialog extends StatefulWidget {
  final String title;
  final String? initialWord;
  final String? initialMeaning;
  final String? initialTranslation;
  final bool Function(String word, String meaning, String translation)
  onConfirm;

  const WordDialog({
    super.key,
    this.title = 'Add Word',
    this.initialWord,
    this.initialMeaning,
    this.initialTranslation,
    required this.onConfirm,
  });

  @override
  State<WordDialog> createState() => _WordDialogState();
}

class _WordDialogState extends State<WordDialog> {
  late final TextEditingController _wordController;
  late final TextEditingController _meaningController;
  late final TextEditingController _translationController;
  String? _errorText;

  @override
  void initState() {
    super.initState();
    _wordController = TextEditingController(text: widget.initialWord ?? '');
    _meaningController = TextEditingController(
      text: widget.initialMeaning ?? '',
    );
    _translationController = TextEditingController(
      text: widget.initialTranslation ?? '',
    );
  }

  @override
  void dispose() {
    _wordController.dispose();
    _meaningController.dispose();
    _translationController.dispose();
    super.dispose();
  }

  void _handleSubmit() {
    final word = _wordController.text.trim();
    final meaning = _meaningController.text.trim();
    final translation = _translationController.text.trim();

    if (word.isEmpty || meaning.isEmpty || translation.isEmpty) {
      setState(() => _errorText = 'Please fill in all word fields');
      return;
    }

    final shouldClose = widget.onConfirm(word, meaning, translation);
    if (shouldClose && mounted) {
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return AlertDialog(
      backgroundColor: isDark ? const Color(0xFF1E2235) : Colors.indigo.shade50,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.r)),
      title: Text(widget.title),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: _wordController,
              decoration: const InputDecoration(labelText: 'Word'),
              onChanged: (_) {
                if (_errorText != null) setState(() => _errorText = null);
              },
            ),
            SizedBox(height: 10.h),
            TextField(
              controller: _meaningController,
              decoration: const InputDecoration(labelText: 'Meaning'),
              onChanged: (_) {
                if (_errorText != null) setState(() => _errorText = null);
              },
            ),
            SizedBox(height: 10.h),
            TextField(
              controller: _translationController,
              decoration: const InputDecoration(labelText: 'Translation'),
              onChanged: (_) {
                if (_errorText != null) setState(() => _errorText = null);
              },
            ),
            if (_errorText != null) ...[
              SizedBox(height: 8.h),
              Text(
                _errorText!,
                style: TextStyle(color: Colors.redAccent, fontSize: 12.sp),
              ),
            ],
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel', style: TextStyle(color: Colors.grey)),
        ),
        ElevatedButton(
          style: ElevatedButton.styleFrom(backgroundColor: Colors.indigo),
          onPressed: _handleSubmit,
          child: const Text('Save', style: TextStyle(color: Colors.white)),
        ),
      ],
    );
  }
}
