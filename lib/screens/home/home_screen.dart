import 'package:flutter/material.dart';
import 'package:flutter_application_3/screens/word_list_screen.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_application_3/screens/quiz_words.dart';
import 'package:flutter_application_3/settings/setting_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;

  final List<Widget> _screens = [
    const HomeDashboardContent(),
    const WordsListScreen(),
    const SettingScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: _screens[_currentIndex],
      floatingActionButton: FloatingActionButton(
        heroTag: 'home_quick_actions_fab',
        backgroundColor: Colors.indigo,
        elevation: 6.h,
        onPressed: () {
          _showQuickActionSheet(context);
        },
        child: Icon(Icons.flash_on, color: Colors.white, size: 28.sp),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar: BottomAppBar(
        color: isDark ? const Color(0xFF1E1E1E) : Colors.white,
        shape: const CircularNotchedRectangle(),
        notchMargin: 9.r,
        child: SizedBox(
          height: 60.h,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              IconButton(
                icon: Icon(
                  Icons.home,
                  color: _currentIndex == 0 ? Colors.indigo : Colors.grey,
                ),
                onPressed: () => setState(() => _currentIndex = 0),
              ),
              IconButton(
                icon: Icon(
                  Icons.book,
                  color: _currentIndex == 1 ? Colors.indigo : Colors.grey,
                ),
                onPressed: () => setState(() => _currentIndex = 1),
              ),
              SizedBox(width: 40.w),
              IconButton(
                icon: Icon(Icons.quiz, color: Colors.grey),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => QuizWords(
                        source: QuizSource.demo,
                        onSaveWord: (word) {
                          final normalizedWord = word.word.trim().toLowerCase();
                          final exists = WordsListScreen.dictionaryWords.any(
                            (item) =>
                                item.word.trim().toLowerCase() ==
                                normalizedWord,
                          );
                          if (exists) {
                            return false;
                          }
                          WordsListScreen.dictionaryWords.add(word);
                          return true;
                        },
                      ),
                    ),
                  );
                },
              ),
              IconButton(
                icon: Icon(
                  Icons.person,
                  color: _currentIndex == 2 ? Colors.indigo : Colors.grey,
                ),
                onPressed: () => setState(() => _currentIndex = 2),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showQuickActionSheet(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final nav = Navigator.of(context);
    showModalBottomSheet(
      context: context,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
      ),
      builder: (sheetContext) {
        return Container(
          color: isDark ? const Color(0xFF1E1E1E) : Colors.white,
          padding: EdgeInsets.all(20.r),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Rapid procedures',
                style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 16.h),
              ListTile(
                leading: Icon(Icons.add_circle, color: Colors.indigo),
                title: Text('Add a new word quickly'),
                onTap: () {
                  Navigator.pop(sheetContext);
                  nav.push(
                    MaterialPageRoute(
                      builder: (context) => const WordsListScreen(),
                    ),
                  );
                },
              ),
              ListTile(
                leading: Icon(Icons.quiz, color: Colors.teal),
                title: Text('Start a quick test'),
                onTap: () {
                  Navigator.pop(sheetContext);
                  nav.push(
                    MaterialPageRoute(
                      builder: (context) => QuizWords(
                        source: QuizSource.dictionary,
                        dictionaryWords: WordsListScreen.dictionaryWords,
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        );
      },
    );
  }
}

class HomeDashboardContent extends StatelessWidget {
  const HomeDashboardContent({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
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
              'Refresh Your Mind',
              style: TextStyle(
                fontSize: 20.sp,
                color: Colors.indigo,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(width: 10.sp),
            Icon(
              Icons.home_rounded,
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
      ),
      body: Padding(
        padding: EdgeInsets.all(16.r),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              padding: EdgeInsets.all(20.r),
              decoration: BoxDecoration(
                color: isDark ? const Color(0xFF1E2235) : Colors.indigo.shade50,
                borderRadius: BorderRadius.circular(16.r),
                border: Border.all(
                  color: isDark
                      ? Colors.indigo.shade300.withValues(alpha: 0.3)
                      : Colors.indigo.shade100,
                ),
              ),
              child: Column(
                children: [
                  Text(
                    'Welcome',
                    style: TextStyle(
                      fontSize: 18.sp,
                      fontWeight: FontWeight.bold,
                      color: isDark
                          ? Colors.indigo.shade200
                          : Colors.indigo.shade900,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 8.h),
                  Text(
                    'Learn, Practice\nTake on challenges every day',
                    style: TextStyle(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.bold,
                      color: isDark
                          ? Colors.grey.shade300
                          : Colors.grey.shade700,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
