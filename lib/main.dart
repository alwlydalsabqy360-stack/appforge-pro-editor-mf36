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
  // Water State
  double waterTargetLiters = 3.0;
  double waterConsumedLiters = 1.75;
  List<Map<String, dynamic>> waterLogs = [
    {'time': '08:00 ص', 'amount': 250},
    {'time': '10:30 ص', 'amount': 500},
    {'time': '01:15 م', 'amount': 250},
    {'time': '04:00 م', 'amount': 750},
  ];

  // Calories State
  int calorieTarget = 2200;
  int caloriesConsumed = 1480;
  int proteinGrams = 110; // Target 150
  int proteinTarget = 150;
  int carbsGrams = 160;   // Target 220
  int carbsTarget = 220;
  int fatGrams = 45;      // Target 65
  int fatTarget = 65;

  List<Map<String, dynamic>> meals = [
    {'name': 'شوفان بالموز والحرير', 'calories': 420, 'type': 'الإفطار', 'time': '08:30 ص'},
    {'name': 'صدور دجاج مشوية مع أرز بني', 'calories': 650, 'type': 'الغداء', 'time': '02:00 م'},
    {'name': 'زبادي يوناني مع مكسرات', 'calories': 240, 'type': 'وجبة خفيفة', 'time': '05:30 م'},
    {'name': 'سلطة تونة بالليمون', 'calories': 170, 'type': 'العشاء', 'time': '08:00 م'},
  ];

  // Workouts State
  String selectedDay = 'اليوم';
  List<Map<String, dynamic>> exercises = [
    {'id': '1', 'name': 'تمارين الضغط (Push-ups)', 'sets': '3 مجموعات × 15 تكرار', 'duration': '10 دقائق', 'category': 'قوة', 'completed': true, 'calories': 90},
    {'id': '2', 'name': 'سكوات (Squats)', 'sets': '4 مجموعات × 12 تكرار', 'duration': '12 دقيقة', 'category': 'قوة', 'completed': true, 'calories': 120},
    {'id': '3', 'name': 'الجري السريع على السير', 'sets': 'مستمر', 'duration': '20 دقيقة', 'category': 'كارديو', 'completed': false, 'calories': 210},
    {'id': '4', 'name': 'تمرين البلانك (Plank)', 'sets': '3 مجموعات × 60 ثانية', 'duration': '5 دقائق', 'category': 'مرونة', 'completed': false, 'calories': 45},
    {'id': '5', 'name': 'تمارين الأكتاف بالدامبلز', 'sets': '3 مجموعات × 12 تكرار', 'duration': '15 دقيقة', 'category': 'قوة', 'completed': false, 'calories': 110},
  ];

  void addWater(int amountMl) {
    setState(() {
      waterConsumedLiters = (waterConsumedLiters + (amountMl / 1000.0)).clamp(0.0, 10.0);
      final now = TimeOfDay.now();
      final formattedTime = '${now.hourOfPeriod == 0 ? 12 : now.hourOfPeriod}:${now.minute.toString().padLeft(2, '0')} ${now.period == DayPeriod.am ? 'ص' : 'م'}';
      waterLogs.insert(0, {'time': formattedTime, 'amount': amountMl});
    });
  }

  void resetWater() {
    setState(() {
      waterConsumedLiters = 0.0;
      waterLogs.clear();
    });
  }

  void toggleExercise(String id) {
    setState(() {
      final index = exercises.indexWhere((e) => e['id'] == id);
      if (index != -1) {
        exercises[index]['completed'] = !exercises[index]['completed'];
      }
    });
  }

  void addMeal(String name, int calories, String type, int p, int c, int f) {
    setState(() {
      meals.insert(0, {
        'name': name,
        'calories': calories,
        'type': type,
        'time': 'الآن'
      });
      caloriesConsumed += calories;
      proteinGrams += p;
      carbsGrams += c;
      fatGrams += f;
    });
  }

  void addExercise(String name, String sets, String duration, String category, int calories) {
    setState(() {
      exercises.add({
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
          cardTheme: const CardThemeData(
            color: Color(0xFF1E293B),
            elevation: 0,
            margin: EdgeInsets.zero,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.all(Radius.circular(20)),
            ),
          ),
          dialogTheme: const DialogThemeData(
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
