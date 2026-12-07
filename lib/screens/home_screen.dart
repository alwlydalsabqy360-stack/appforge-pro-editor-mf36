import 'package:flutter/material.dart';
import '../main.dart';
import '../widgets/app_components.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    final appState = FitnessAppState.of(context);

    final List<Widget> pages = [
      _buildDashboardTab(context, appState),
      _buildWorkoutsTab(context, appState),
      _buildWaterTab(context, appState),
      _buildCaloriesTab(context, appState),
    ];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF0F172A),
        elevation: 0,
        centerTitle: false,
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: const Color(0xFF10B981).withOpacity(0.2),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(Icons.bolt, color: Color(0xFF10B981), size: 24),
            ),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'لياقة وصحة',
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 20, color: Colors.white),
                ),
                Text(
                  'مرحباً بك، ${appState.userName} 👋',
                  style: const TextStyle(fontSize: 12, color: Color(0xFF94A3B8)),
                ),
              ],
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_outlined, color: Colors.white),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('لا توجد إشعارات جديدة الآن'),
                  duration: Duration(seconds: 2),
                ),
              );
            },
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SafeArea(
        child: IndexedStack(
          index: _currentIndex,
          children: pages,
        ),
      ),
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          border: Border(top: BorderSide(color: Color(0xFF334155), width: 0.5)),
        ),
        child: BottomNavigationBar(
          currentIndex: _currentIndex,
          onTap: (index) => setState(() => _currentIndex = index),
          backgroundColor: const Color(0xFF0F172A),
          selectedItemColor: const Color(0xFF10B981),
          unselectedItemColor: const Color(0xFF64748B),
          type: BottomNavigationBarType.fixed,
          selectedFontSize: 12,
          unselectedFontSize: 12,
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.dashboard_rounded), label: 'الرئيسية'),
            BottomNavigationBarItem(icon: Icon(Icons.fitness_center_rounded), label: 'التمارين'),
            BottomNavigationBarItem(icon: Icon(Icons.water_drop_rounded), label: 'الماء'),
            BottomNavigationBarItem(icon: Icon(Icons.restaurant_rounded), label: 'السعرات'),
          ],
        ),
      ),
    );
  }

  // --- TAB 1: DASHBOARD ---
  Widget _buildDashboardTab(BuildContext context, FitnessAppStateData state) {
    int completedWorkoutsCount = state.exercises.where((e) => e['completed'] == true).length;
    double waterProgress = (state.waterConsumedLiters / state.waterTargetLiters).clamp(0.0, 1.0);
    double caloriesProgress = (state.caloriesConsumed / state.calorieTarget).clamp(0.0, 1.0);

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        // Dynamic Daily Banner
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFF059669), Color(0xFF10B981)],
              begin: Alignment.topRight,
              end: Alignment.bottomLeft,
            ),
            borderRadius: BorderRadius.circular(24),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFF10B981).withOpacity(0.3),
                blurRadius: 15,
                offset: const Offset(0, 5),
              )
            ],
          ),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'هدف اليوم الإجمالي',
                      style: TextStyle(color: Colors.white70, fontSize: 13, fontWeight: FontWeight.w500),
                    ),
                    const SizedBox(height: 6),
                    const Text(
                      'أداء ممتاز! واصل التقدم 🔥',
                      style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 12),
                    ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: const Color(0xFF059669),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                      onPressed: () => setState(() => _currentIndex = 1),
                      icon: const Icon(Icons.play_arrow_rounded),
                      label: const Text('بدء تمرين الآن', style: TextStyle(fontWeight: FontWeight.bold)),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              CircularProgressIndicatorWidget(
                progress: ((waterProgress + caloriesProgress + (completedWorkoutsCount / (state.exercises.isEmpty ? 1 : state.exercises.length))) / 3),
                size: 80,
                color: Colors.white,
                backgroundColor: Colors.white.withOpacity(0.3),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),

        const SectionHeader(title: 'ملخص النشاط اليومي'),
        const SizedBox(height: 12),

        Row(
          children: [
            Expanded(
              child: MetricCard(
                title: 'شرب الماء',
                value: '${state.waterConsumedLiters.toStringAsFixed(2)} لتر',
                subtitle: 'من ${state.waterTargetLiters.toStringAsFixed(1)} لتر',
                icon: Icons.water_drop_rounded,
                iconColor: const Color(0xFF06B6D4),
                progress: waterProgress,
                onTap: () => setState(() => _currentIndex = 2),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: MetricCard(
                title: 'السعرات',
                value: '${state.caloriesConsumed} ك.س',
                subtitle: 'هدف ${state.calorieTarget}',
                icon: Icons.local_fire_department_rounded,
                iconColor: const Color(0xFFF59E0B),
                progress: caloriesProgress,
                onTap: () => setState(() => _currentIndex = 3),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),

        MetricCard(
          title: 'التمارين المكتملة',
          value: '$completedWorkoutsCount من أصل ${state.exercises.length} تمارين',
          subtitle: completedWorkoutsCount == state.exercises.length ? 'أكملت جميع التمارين! 🎉' : 'باقي ${state.exercises.length - completedWorkoutsCount} تمارين لإنهاء اليوم',
          icon: Icons.fitness_center_rounded,
          iconColor: const Color(0xFF10B981),
          progress: state.exercises.isEmpty ? 0 : completedWorkoutsCount / state.exercises.length,
          onTap: () => setState(() => _currentIndex = 1),
        ),

        const SizedBox(height: 24),
        SectionHeader(
          title: 'جدول تمارين اليوم',
          actionText: 'عرض الكل',
          onActionTap: () => setState(() => _currentIndex = 1),
        ),
        const SizedBox(height: 12),

        ...state.exercises.take(3).map((ex) => ExerciseCard(
          exercise: ex,
          onToggle: () => state.toggleExercise(ex['id']),
        )),
      ],
    );
  }

  // --- TAB 2: WORKOUTS ---
  Widget _buildWorkoutsTab(BuildContext context, FitnessAppStateData state) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const SectionHeader(title: 'تمارين اليوم'),
            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF10B981),
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              onPressed: () => _showAddExerciseDialog(context, state),
              icon: const Icon(Icons.add, size: 18),
              label: const Text('إضافة تمرين'),
            ),
          ],
        ),
        const SizedBox(height: 12),
        // Filter Chips
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: ['الكل', 'قوة', 'كارديو', 'مرونة'].map((cat) {
              final isSelected = state.selectedCategory == cat;
              return Padding(
                padding: const EdgeInsets.only(left: 8),
                child: ChoiceChip(
                  label: Text(cat),
                  selected: isSelected,
                  selectedColor: const Color(0xFF10B981),
                  backgroundColor: const Color(0xFF1E293B),
                  labelStyle: TextStyle(color: isSelected ? Colors.white : const Color(0xFF94A3B8)),
                  onSelected: (_) {
                    state.setSelectedCategory(cat);
                  },
                ),
              );
            }).toList(),
          ),
        ),
        const SizedBox(height: 16),
        ...state.exercises
            .where((ex) => state.selectedCategory == 'الكل' || ex['category'] == state.selectedCategory)
            .map((ex) => ExerciseCard(
                  exercise: ex,
                  onToggle: () => state.toggleExercise(ex['id']),
                  showTimer: true,
                )),
      ],
    );
  }

  // --- TAB 3: WATER TRACKER ---
  Widget _buildWaterTab(BuildContext context, FitnessAppStateData state) {
    final progress = (state.waterConsumedLiters / state.waterTargetLiters).clamp(0.0, 1.0);
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: const Color(0xFF1E293B),
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: const Color(0xFF334155)),
          ),
          child: Column(
            children: [
              const Text('مستوى الترطيب اليومي', style: TextStyle(color: Color(0xFF94A3B8), fontSize: 14)),
              const SizedBox(height: 12),
              Stack(
                alignment: Alignment.center,
                children: [
                  SizedBox(
                    width: 160,
                    height: 160,
                    child: CircularProgressIndicator(
                      value: progress,
                      strokeWidth: 14,
                      backgroundColor: const Color(0xFF334155),
                      color: const Color(0xFF06B6D4),
                    ),
                  ),
                  Column(
                    children: [
                      const Icon(Icons.water_drop_rounded, size: 36, color: Color(0xFF06B6D4)),
                      const SizedBox(height: 4),
                      Text(
                        '${state.waterConsumedLiters.toStringAsFixed(2)}L',
                        style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white),
                      ),
                      Text(
                        'من ${state.waterTargetLiters.toStringAsFixed(1)}L',
                        style: const TextStyle(color: Color(0xFF94A3B8), fontSize: 12),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _buildQuickWaterBtn(context, state, 250, '+250 مل'),
                  _buildQuickWaterBtn(context, state, 500, '+500 مل'),
                  _buildQuickWaterBtn(context, state, 750, '+750 مل'),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const SectionHeader(title: 'سجل الشرب اليومي'),
            TextButton.icon(
              onPressed: () => state.resetWater(),
              icon: const Icon(Icons.refresh, size: 16, color: Color(0xFFEF4444)),
              label: const Text('إعادة ضبط', style: TextStyle(color: Color(0xFFEF4444))),
            ),
          ],
        ),
        const SizedBox(height: 12),
        if (state.waterLogs.isEmpty)
          const Center(
            child: Padding(
              padding: EdgeInsets.all(24.0),
              child: Text('لم تسجل شرب الماء بعد اليوم', style: TextStyle(color: Color(0xFF64748B))),
            ),
          )
        else
          ...state.waterLogs.map((log) => Card(
                margin: const EdgeInsets.only(bottom: 8),
                child: ListTile(
                  leading: const CircleAvatar(
                    backgroundColor: Color(0xFF0891B2),
                    child: Icon(Icons.local_drink_rounded, color: Colors.white, size: 20),
                  ),
                  title: Text('${log['amount']} مل', style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
                  trailing: Text(log['time'], style: const TextStyle(color: Color(0xFF94A3B8), fontSize: 13)),
                ),
              )),
      ],
    );
  }

  Widget _buildQuickWaterBtn(BuildContext context, FitnessAppStateData state, int amount, String label) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xFF0891B2),
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
      onPressed: () => state.addWater(amount),
      child: Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
    );
  }

  // --- TAB 4: CALORIES ---
  Widget _buildCaloriesTab(BuildContext context, FitnessAppStateData state) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: const Color(0xFF1E293B),
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: const Color(0xFF334155)),
          ),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('السعرات المتبقية', style: TextStyle(color: Color(0xFF94A3B8), fontSize: 13)),
                      const SizedBox(height: 4),
                      Text(
                        '${(state.calorieTarget - state.caloriesConsumed).clamp(0, 9999)} ك.س',
                        style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: Color(0xFFF59E0B)),
                      ),
                    ],
                  ),
                  ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFF59E0B),
                      foregroundColor: Colors.black,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                    onPressed: () => _showAddMealDialog(context, state),
                    icon: const Icon(Icons.add, size: 18),
                    label: const Text('إضافة وجبة', style: TextStyle(fontWeight: FontWeight.bold)),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              const Divider(color: Color(0xFF334155)),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: MacroProgressTile(
                      label: 'بروتين',
                      current: state.proteinGrams,
                      target: state.proteinTarget,
                      unit: 'ج',
                      color: const Color(0xFFEF4444),
                    ),
                  ),
                  Expanded(
                    child: MacroProgressTile(
                      label: 'كارب',
                      current: state.carbsGrams,
                      target: state.carbsTarget,
                      unit: 'ج',
                      color: const Color(0xFF3B82F6),
                    ),
                  ),
                  Expanded(
                    child: MacroProgressTile(
                      label: 'دهون',
                      current: state.fatGrams,
                      target: state.fatTarget,
                      unit: 'ج',
                      color: const Color(0xFF10B981),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),
        const SectionHeader(title: 'وجبات اليوم'),
        const SizedBox(height: 12),
        ...state.meals.map((meal) => Card(
              margin: const EdgeInsets.only(bottom: 10),
              child: ListTile(
                leading: Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF59E0B).withOpacity(0.15),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(Icons.restaurant_rounded, color: Color(0xFFF59E0B), size: 20),
                ),
                title: Text(meal['name'], style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
                subtitle: Text('${meal['type']} • ${meal['time']}', style: const TextStyle(color: Color(0xFF94A3B8), fontSize: 12)),
                trailing: Text('${meal['calories']} ك.س', style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFFF59E0B), fontSize: 15)),
              ),
            )),
      ],
    );
  }

  void _showAddMealDialog(BuildContext context, FitnessAppStateData state) {
    final nameCtrl = TextEditingController();
    final calCtrl = TextEditingController();
    final pCtrl = TextEditingController(text: '20');
    final cCtrl = TextEditingController(text: '30');
    final fCtrl = TextEditingController(text: '10');
    String mealType = 'الغداء';

    showDialog(
      context: context,
      builder: (ctx) => Directionality(
        textDirection: TextDirection.rtl,
        child: AlertDialog(
          title: const Text('إضافة وجبة جديدة'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: nameCtrl,
                  decoration: const InputDecoration(labelText: 'اسم الوجبة (مثلاً: سلطة دجاج)'),
                ),
                const SizedBox(height: 8),
                TextField(
                  controller: calCtrl,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(labelText: 'السعرات (ك.س)'),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Expanded(child: TextField(controller: pCtrl, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'بروتين (ج)'))),
                    const SizedBox(width: 8),
                    Expanded(child: TextField(controller: cCtrl, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'كارب (ج)'))),
                    const SizedBox(width: 8),
                    Expanded(child: TextField(controller: fCtrl, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'دهون (ج)'))),
                  ],
                ),
              ],
            ),
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('إلغاء')),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF10B981), foregroundColor: Colors.white),
              onPressed: () {
                if (nameCtrl.text.isNotEmpty && calCtrl.text.isNotEmpty) {
                  state.addMeal(
                    nameCtrl.text,
                    int.tryParse(calCtrl.text) ?? 0,
                    mealType,
                    int.tryParse(pCtrl.text) ?? 0,
                    int.tryParse(cCtrl.text) ?? 0,
                    int.tryParse(fCtrl.text) ?? 0,
                  );
                  Navigator.pop(ctx);
                }
              },
              child: const Text('إضافة'),
            ),
          ],
        ),
      ),
    );
  }

  void _showAddExerciseDialog(BuildContext context, FitnessAppStateData state) {
    final nameCtrl = TextEditingController();
    final setsCtrl = TextEditingController(text: '3 مجموعات × 12 تكرار');
    final durCtrl = TextEditingController(text: '15 دقيقة');
    final calCtrl = TextEditingController(text: '100');
    String cat = 'قوة';

    showDialog(
      context: context,
      builder: (ctx) => Directionality(
        textDirection: TextDirection.rtl,
        child: AlertDialog(
          title: const Text('إضافة تمرين جديد'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(controller: nameCtrl, decoration: const InputDecoration(labelText: 'اسم التمرين')),
                const SizedBox(height: 8),
                TextField(controller: setsCtrl, decoration: const InputDecoration(labelText: 'التكرارات والمجموعات')),
                const SizedBox(height: 8),
                TextField(controller: durCtrl, decoration: const InputDecoration(labelText: 'المدة التقديرية')),
                const SizedBox(height: 8),
                TextField(controller: calCtrl, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'السعرات المحروقة التقديرية')),
              ],
            ),
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('إلغاء')),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF10B981), foregroundColor: Colors.white),
              onPressed: () {
                if (nameCtrl.text.isNotEmpty) {
                  state.addExercise(
                    nameCtrl.text,
                    setsCtrl.text,
                    durCtrl.text,
                    cat,
                    int.tryParse(calCtrl.text) ?? 100,
                  );
                  Navigator.pop(ctx);
                }
              },
              child: const Text('حفظ التمرين'),
            ),
          ],
        ),
      ),
    );
  }
}
