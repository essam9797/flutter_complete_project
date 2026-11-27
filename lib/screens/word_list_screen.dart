import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_application_3/models/task_model.dart';
import 'package:flutter_application_3/widgets/pop_up_page.dart';

class WordsListScreen extends StatefulWidget {
  const WordsListScreen({super.key});

  static final List<TaskModel> dictionaryWords = [
    TaskModel(
      word: 'Short',
      meaning: 'small in length, height, or duration (time), or not having enough of something',
      translation: 'قصير',
    ),
  ];

  @override
  State<WordsListScreen> createState() => _WordsListScreenState();
}

class _WordsListScreenState extends State<WordsListScreen> {
  List<TaskModel> get wordList => WordsListScreen.dictionaryWords;

  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';

  bool _canUndo = false;
  TaskModel? _lastBackupWord;
  int? _lastBackupIndex;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _saveBackup({required int index, required TaskModel word}) {
    _lastBackupIndex = index;
    _lastBackupWord = TaskModel(
      word: word.word,
      meaning: word.meaning,
      translation: word.translation,
    );
    _canUndo = true;
  }

  void _handleUndo() {
    if (!_canUndo || _lastBackupWord == null || _lastBackupIndex == null) {
      return;
    }

    final restoredWord = TaskModel(
      word: _lastBackupWord!.word,
      meaning: _lastBackupWord!.meaning,
      translation: _lastBackupWord!.translation,
    );
    final targetIndex = _lastBackupIndex!.clamp(0, wordList.length);

    setState(() {
      if (targetIndex < wordList.length &&
          wordList[targetIndex].word.trim().toLowerCase() ==
              restoredWord.word.trim().toLowerCase()) {
        wordList[targetIndex] = restoredWord;
      } else {
        wordList.insert(targetIndex, restoredWord);
      }
      _canUndo = false;
      _lastBackupWord = null;
      _lastBackupIndex = null;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Restored "${restoredWord.word}"'),
        duration: const Duration(milliseconds: 800),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final filteredWords = _searchQuery.isEmpty
        ? wordList
        : wordList.where((item) {
            return item.word.toLowerCase().contains(_searchQuery) ||
                item.meaning.toLowerCase().contains(_searchQuery) ||
                item.translation.toLowerCase().contains(_searchQuery);
          }).toList();

    return Scaffold(
      resizeToAvoidBottomInset: false,
      appBar: AppBar(
        backgroundColor: isDark
            ? const Color(0xFF1E242B)
            : const Color.fromARGB(255, 191, 205, 212),
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'My Dictionary',
              style: TextStyle(
                fontSize: 20.sp,
                fontWeight: FontWeight.bold,
                color: isDark ? Colors.indigo.shade200 : Colors.indigo,
              ),
            ),
            SizedBox(width: 10.w),
            Icon(
              Icons.menu_book_rounded,
              size: 25.sp,
              color: isDark ? Colors.indigo.shade200 : Colors.indigo,
            ),
          ],
        ),
        centerTitle: true,
        elevation: 4.h,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(bottom: Radius.circular(16.r)),
        ),
        actions: [
          if (_canUndo)
            IconButton(
              tooltip: 'Undo',
              icon: Icon(Icons.undo, color: Colors.indigo, size: 24.sp),
              onPressed: _handleUndo,
            ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: EdgeInsets.all(12.w),
            child: TextField(
              controller: _searchController,
              onChanged: (value) =>
                  setState(() => _searchQuery = value.trim().toLowerCase()),
              decoration: InputDecoration(
                hintText: 'Search word, meaning, or translation...',
                hintStyle: TextStyle(
                  color: isDark
                      ? Colors.grey.shade400
                      : const Color.fromARGB(255, 117, 117, 117),
                  fontSize: 13.sp,
                ),
                prefixIcon: Icon(Icons.search, color: Colors.indigo),
                suffixIcon: _searchQuery.isNotEmpty
                    ? IconButton(
                        icon: Icon(Icons.clear, color: Colors.indigo),
                        onPressed: () {
                          _searchController.clear();
                          setState(() => _searchQuery = '');
                        },
                      )
                    : null,
                filled: true,
                fillColor: isDark
                    ? const Color(0xFF1E2235)
                    : Colors.indigo.shade50,
                contentPadding: EdgeInsets.symmetric(
                  vertical: 12.h,
                  horizontal: 14.w,
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14.r),
                  borderSide: BorderSide(
                    color: isDark
                        ? const Color(0xFF1E2235)
                        : Colors.indigo.shade50,
                    width: 1.2,
                  ),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14.r),
                  borderSide: BorderSide(color: Colors.indigo, width: 1.8),
                ),
              ),
            ),
          ),
          Expanded(
            child: filteredWords.isEmpty
                ? const Center(child: Text('No matching words found'))
                : ListView.builder(
                    itemCount: filteredWords.length,
                    itemBuilder: (context, index) {
                      final item = filteredWords[index];
                      final realIndex = wordList.indexOf(item);

                      return ListTile(
                        leading: CircleAvatar(
                          backgroundColor: Colors.indigo.shade100,
                          child: Text(
                            '${index + 1}',
                            style: TextStyle(
                              color: Colors.indigo.shade900,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        title: Text(
                          item.word,
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                        subtitle: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(item.meaning),
                            const SizedBox(height: 2),
                            Text(item.translation),
                          ],
                        ),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                              icon: const Icon(Icons.edit, color: Colors.blue),
                              onPressed: () =>
                                  _showWordDialog(index: realIndex),
                            ),
                            IconButton(
                              icon: const Icon(Icons.delete, color: Colors.red),
                              onPressed: () => _showDeleteDialog(realIndex),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        heroTag: 'words_list_add_fab',
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
        onPressed: () => _showWordDialog(),
        child: const Icon(Icons.add),
      ),
    );
  }

  void _showWordDialog({int? index}) {
    final isEditing = index != null;

    showDialog(
      context: context,
      builder: (context) {
        return PopUpPage(
          title: isEditing ? 'Edit Item' : 'Add Item',
          hasWordFields: true,
          onConfirm: (word, meaning, translation) {
            if (word.isEmpty) return false;
            setState(() {
              wordList.add(
                TaskModel(
                  word: word,
                  meaning: meaning,
                  translation: translation,
                ),
              );
            });
            return true;
          },
        );
      },
    );
  }

  void _showDeleteDialog(int index) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: isDark
              ? const Color(0xFF1E2235)
              : Colors.indigo.shade50,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16.r),
          ),
          title: const Text('Delete Confirmation'),
          content: const Text('Are you sure you want to delete this item?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel', style: TextStyle(color: Colors.grey)),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
              onPressed: () {
                setState(() {
                  _saveBackup(index: index, word: wordList[index]);
                  wordList.removeAt(index);
                });
                Navigator.pop(context);
              },
              child: const Text(
                'Delete',
                style: TextStyle(color: Colors.white),
              ),
            ),
          ],
        );
      },
    );
  }
}
