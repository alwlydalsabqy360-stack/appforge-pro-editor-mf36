import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const FitnessApp());
}

class FitnessAppState extends StatefulWidget {
  final Widget child;
  const FitnessAppState({super.key, required this.child});

  static FitnessAppStateData of(BuildContext context) {
    final _FitnessScope? scope = context.dependOnInheritedWidgetOfExactType<_FitnessScope>();
    return scope!.data;
  }

  @override
  State<FitnessAppState> createState() => FitnessAppStateData();
}

class FitnessAppStateData extends State<FitnessAppState> {
  // User Profile Data
  String userName = 'كابتن أحمد';
  
  // Steps Tracker State
  int stepCount = 6420;
  int stepTarget = 10000;

  // Water State
  double waterTargetLiters = 3.0;
  double waterConsumedLiters = 1.75;
  List<Map<String, dynamic>> waterLogs = [
    {'id': 'w1', 'time': '08:00 ص', 'amount': 250},
    {'id': 'w2', 'time': '10:30 ص', 'amount': 500},
    {'id': 'w3', 'time': '01:15 م', 'amount': 250},
    {'id': 'w4', 'time': '04:00 م', 'amount': 750},
  ];

  // Calories State
  int calorieTarget = 2200;
  int proteinTarget = 150;
  int carbsTarget = 220;
  int fatTarget = 65;

  List<Map<String, dynamic>> meals = [
    {
      'id': 'm1',
      'name': 'شوفان بالموز والعسل',
      'calories': 420,
      'type': 'الإفطار',
      'time': '08:30 ص',
      'protein': 18,
      'carbs': 65,
      'fat': 8
    },
    {
      'id': 'm2',
      'name': 'صدور دجاج مشوية مع أرز بني',
      'calories': 650,
      'type': 'الغداء',
      'time': '02:00 م',
      'protein': 55,
      'carbs': 60,
      'fat': 12
    },
    {
      'id': 'm3',
      'name': 'زبادي يوناني مع مكسرات',
      'calories': 240,
      'type': 'وجبة خفيفة',
      'time': '05:30 م',
      'protein': 20,
      'carbs': 15,
      'fat': 14
    },
    {
      'id': 'm4',
      'name': 'سلطة تونة بالليمون والزيتون',
      'calories': 270,
      'type': 'العشاء',
      'time': '08:00 م',
      'protein': 30,
      'carbs': 10,
      'fat': 11
    },
  ];

  // Workouts State
  String selectedCategory = 'الكل';
  
  String get selectedDay => selectedCategory;
  set selectedDay(String val) {
    setState(() {
      selectedCategory = val;
    });
  }

  void setSelectedCategory(String cat) {
    setState(() {
      selectedCategory = cat;
    });
  }

  List<Map<String, dynamic>> exercises = [
    {
      'id': 'e1',
      'name': 'تمارين الضغط (Push-ups)',
      'sets': '3 مجموعات × 15 تكرار',
      'duration': '10 دقائق',
      'category': 'قوة',
      'completed': true,
      'calories': 90
    },
    {
      'id': 'e2',
      'name': 'سكوات برفع الأثقال (Squats)',
      'sets': '4 مجموعات × 12 تكرار',
      'duration': '12 دقيقة',
      'category': 'قوة',
      'completed': true,
      'calories': 120
    },
    {
      'id': 'e3',
      'name': 'الجري السريع على السير',
      'sets': 'مستمر',
      'duration': '20 دقيقة',
      'category': 'كارديو',
      'completed': false,
      'calories': 210
    },
    {
      'id': 'e4',
      'name': 'تمرين البلانك الثابت (Plank)',
      'sets': '3 مجموعات × 60 ثانية',
      'duration': '5 دقائق',
      'category': 'مرونة',
      'completed': false,
      'calories': 45
    },
    {
      'id': 'e5',
      'name': 'تمارين الأكتاف بالدامبلز',
      'sets': '3 مجموعات × 12 تكرار',
      'duration': '15 دقيقة',
      'category': 'قوة',
      'completed': false,
      'calories': 110
    },
  ];

  // Reminders & Alarms State
  List<Map<String, dynamic>> reminders = [
    {'id': 'r1', 'title': 'تذكير شرب الماء 💧', 'time': '10:00 ص', 'enabled': true},
    {'id': 'r2', 'title': 'موعد التمرين اليومي 🏋️‍♂️', 'time': '05:00 م', 'enabled': true},
    {'id': 'r3', 'title': 'وجبة العشاء الصحية 🥗', 'time': '08:30 م', 'enabled': false},
  ];

  // Calculated total macros
  int get caloriesConsumed => meals.fold(0, (sum, item) => sum + (item['calories'] as int? ?? 0));
  int get proteinGrams => meals.fold(0, (sum, item) => sum + (item['protein'] as int? ?? 0));
  int get carbsGrams => meals.fold(0, (sum, item) => sum + (item['carbs'] as int? ?? 0));
  int get fatGrams => meals.fold(0, (sum, item) => sum + (item['fat'] as int? ?? 0));

  // Steps Actions
  void addSteps(int count) {
    setState(() {
      stepCount += count;
    });
  }

  void resetSteps() {
    setState(() {
      stepCount = 0;
    });
  }

  // Profile Action
  void updateProfile(String name, double water, int cal, int steps) {
    setState(() {
      userName = name;
      waterTargetLiters = water;
      calorieTarget = cal;
      stepTarget = steps;
    });
  }

  // Water Actions
  void addWater(int amountMl) {
    setState(() {
      waterConsumedLiters = (waterConsumedLiters + (amountMl / 1000.0)).clamp(0.0, 15.0);
      final now = TimeOfDay.now();
      final formattedTime = '${now.hourOfPeriod == 0 ? 12 : now.hourOfPeriod}:${now.minute.toString().padLeft(2, '0')} ${now.period == DayPeriod.am ? 'ص' : 'م'}';
      waterLogs.insert(0, {
        'id': DateTime.now().millisecondsSinceEpoch.toString(),
        'time': formattedTime,
        'amount': amountMl
      });
    });
  }

  void deleteWaterLog(String id) {
    setState(() {
      final index = waterLogs.indexWhere((l) => l['id'] == id);
      if (index != -1) {
        final amount = waterLogs[index]['amount'] as int;
        waterConsumedLiters = (waterConsumedLiters - (amount / 1000.0)).clamp(0.0, 15.0);
        waterLogs.removeAt(index);
      }
    });
  }

  void resetWater() {
    setState(() {
      waterConsumedLiters = 0.0;
      waterLogs.clear();
    });
  }

  // Exercise Actions
  void toggleExercise(String id) {
    setState(() {
      final index = exercises.indexWhere((e) => e['id'] == id);
      if (index != -1) {
        exercises[index]['completed'] = !exercises[index]['completed'];
      }
    });
  }

  void deleteExercise(String id) {
    setState(() {
      exercises.removeWhere((e) => e['id'] == id);
    });
  }

  void addExercise(String name, String sets, String duration, String category, int calories) {
    setState(() {
      exercises.insert(0, {
        'id': DateTime.now().millisecondsSinceEpoch.toString(),
        'name': name,
        'sets': sets,
        'duration': duration,
        'category': category,
        'completed': false,
        'calories': calories,
      });
    });
  }

  // Meal Actions
  void addMeal(String name, int calories, String type, int p, int c, int f) {
    final now = TimeOfDay.now();
    final formattedTime = '${now.hourOfPeriod == 0 ? 12 : now.hourOfPeriod}:${now.minute.toString().padLeft(2, '0')} ${now.period == DayPeriod.am ? 'ص' : 'م'}';
    setState(() {
      meals.insert(0, {
        'id': DateTime.now().millisecondsSinceEpoch.toString(),
        'name': name,
        'calories': calories,
        'type': type,
        'time': formattedTime,
        'protein': p,
        'carbs': c,
        'fat': f
      });
    });
  }

  void deleteMeal(String id) {
    setState(() {
      meals.removeWhere((m) => m['id'] == id);
    });
  }

  // Reminders Actions
  void toggleReminder(String id) {
    setState(() {
      final idx = reminders.indexWhere((r) => r['id'] == id);
      if (idx != -1) {
        reminders[idx]['enabled'] = !reminders[idx]['enabled'];
      }
    });
  }

  void addReminder(String title, String time) {
    setState(() {
      reminders.add({
        'id': DateTime.now().millisecondsSinceEpoch.toString(),
        'title': title,
        'time': time,
        'enabled': true,
      });
    });
  }

  void deleteReminder(String id) {
    setState(() {
      reminders.removeWhere((r) => r['id'] == id);
    });
  }

  @override
  Widget build(BuildContext context) {
    return _FitnessScope(
      data: this,
      child: widget.child,
    );
  }
}

class _FitnessScope extends InheritedWidget {
  final FitnessAppStateData data;
  const _FitnessScope({required this.data, required super.child});

  @override
  bool updateShouldNotify(_FitnessScope oldWidget) => true;
}

class FitnessApp extends StatelessWidget {
  const FitnessApp({super.key});

  @override
  Widget build(BuildContext context) {
    return FitnessAppState(
      child: MaterialApp(
        title: 'لياقة وصحة',
        debugShowCheckedModeBanner: false,
        themeMode: ThemeMode.dark,
        darkTheme: ThemeData(
          useMaterial3: true,
          brightness: Brightness.dark,
          scaffoldBackgroundColor: const Color(0xFF0F172A),
          colorScheme: const ColorScheme.dark(
            primary: Color(0xFF10B981),
            secondary: Color(0xFF06B6D4),
            surface: Color(0xFF1E293B),
            onPrimary: Colors.white,
            onSurface: Color(0xFFF8FAFC),
          ),
          fontFamily: 'Roboto',
          cardTheme: const CardTheme(
            color: Color(0xFF1E293B),
            elevation: 0,
            margin: EdgeInsets.zero,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.all(Radius.circular(20)),
            ),
          ),
          dialogTheme: const DialogTheme(
            backgroundColor: Color(0xFF1E293B),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.all(Radius.circular(24)),
            ),
          ),
        ),
        home: const Directionality(
          textDirection: TextDirection.rtl,
          child: HomeScreen(),
        ),
      ),
    );
  }
}
