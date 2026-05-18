import 'package:flutter/material.dart';
import 'dart:async';

// ← CAMBIO: importar modelo y repositorio en lugar de datos estáticos
import 'models/plant_model.dart';
import 'repositories/plant_repository.dart';

void main() {
  runApp(const WikiGreenApp());
}

// ══════════════════════════════════════════════
//  REPOSITORIO GLOBAL (una sola instancia)
// ← CAMBIO: reemplaza la lista allPlants
// ══════════════════════════════════════════════

final PlantRepository plantRepo = PlantRepository();

// ══════════════════════════════════════════════
//  THEME (sin cambios)
// ══════════════════════════════════════════════

class WGTheme {
  static const Color primary = Color(0xFF1B4332);
  static const Color primaryLight = Color(0xFF2D6A4F);
  static const Color accent = Color(0xFF52B788);
  static const Color accentLight = Color(0xFF95D5B2);
  static const Color gold = Color(0xFFB7A65D);
  static const Color background = Color(0xFF0D1F17);
  static const Color surface = Color(0xFF122A1E);
  static const Color surfaceLight = Color(0xFF1A3828);
  static const Color textPrimary = Color(0xFFE8F5E9);
  static const Color textSecondary = Color(0xFF95D5B2);
  static const Color textMuted = Color(0xFF6BAF8C);

  static ThemeData get theme => ThemeData(
        brightness: Brightness.dark,
        primaryColor: primary,
        scaffoldBackgroundColor: background,
        fontFamily: 'Georgia',
        colorScheme: const ColorScheme.dark(
          primary: primary,
          secondary: accent,
          surface: surface,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.transparent,
          elevation: 0,
          titleTextStyle: TextStyle(
            color: textPrimary,
            fontSize: 20,
            fontWeight: FontWeight.bold,
            letterSpacing: 1.2,
          ),
        ),
      );
}

// ══════════════════════════════════════════════
//  MAIN APP (sin cambios)
// ══════════════════════════════════════════════

class WikiGreenApp extends StatelessWidget {
  const WikiGreenApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'WikiGreen',
      debugShowCheckedModeBanner: false,
      theme: WGTheme.theme,
      home: const SplashScreen(),
    );
  }
}

// ══════════════════════════════════════════════
//  SPLASH SCREEN
// ← CAMBIO: inicializa la DB durante el splash
// ══════════════════════════════════════════════

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  late AnimationController _logoController;
  late AnimationController _textController;
  late AnimationController _progressController;
  late Animation<double> _logoScale;
  late Animation<double> _logoOpacity;
  late Animation<double> _textOpacity;
  late Animation<Offset> _textSlide;
  late Animation<double> _progressValue;

  @override
  void initState() {
    super.initState();

    _logoController = AnimationController(
      duration: const Duration(milliseconds: 1200),
      vsync: this,
    );
    _textController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );
    _progressController = AnimationController(
      duration: const Duration(milliseconds: 3000),
      vsync: this,
    );

    _logoScale = Tween<double>(begin: 0.3, end: 1.0).animate(
      CurvedAnimation(parent: _logoController, curve: Curves.elasticOut),
    );
    _logoOpacity = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
          parent: _logoController,
          curve: const Interval(0.0, 0.5, curve: Curves.easeIn)),
    );
    _textOpacity = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _textController, curve: Curves.easeIn),
    );
    _textSlide =
        Tween<Offset>(begin: const Offset(0, 0.3), end: Offset.zero).animate(
      CurvedAnimation(parent: _textController, curve: Curves.easeOut),
    );
    _progressValue = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _progressController, curve: Curves.easeInOut),
    );

    _startAnimation();
  }

  Future<void> _startAnimation() async {
    await Future.delayed(const Duration(milliseconds: 300));
    _logoController.forward();
    await Future.delayed(const Duration(milliseconds: 600));
    _textController.forward();
    _progressController.forward();

    // ← CAMBIO: inicializar la base de datos durante el splash
    // Esto crea el archivo .db y siembra los datos la primera vez
    await plantRepo.getAll();

    await Future.delayed(const Duration(milliseconds: 3500));
    if (mounted) {
      Navigator.of(context).pushReplacement(
        PageRouteBuilder(
          pageBuilder: (_, __, ___) => const HomeScreen(),
          transitionsBuilder: (_, anim, __, child) =>
              FadeTransition(opacity: anim, child: child),
          transitionDuration: const Duration(milliseconds: 600),
        ),
      );
    }
  }

  @override
  void dispose() {
    _logoController.dispose();
    _textController.dispose();
    _progressController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: WGTheme.background,
      body: Container(
        decoration: const BoxDecoration(
          gradient: RadialGradient(
            center: Alignment.center,
            radius: 1.5,
            colors: [Color(0xFF1B4332), Color(0xFF0D1F17)],
          ),
        ),
        child: Stack(
          children: [
            ...List.generate(8, (i) => _buildLeaf(i)),
            Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  AnimatedBuilder(
                    animation: _logoController,
                    builder: (_, __) => Opacity(
                      opacity: _logoOpacity.value,
                      child: Transform.scale(
                        scale: _logoScale.value,
                        child: Container(
                          width: 140,
                          height: 140,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: WGTheme.primaryLight,
                            border: Border.all(
                                color: WGTheme.accentLight, width: 2.5),
                            boxShadow: [
                              BoxShadow(
                                color: WGTheme.accent.withOpacity(0.4),
                                blurRadius: 40,
                                spreadRadius: 10,
                              ),
                            ],
                          ),
                          child: Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const Text('🌿',
                                    style: TextStyle(fontSize: 48)),
                                const SizedBox(height: 4),
                                Text(
                                  'WG',
                                  style: TextStyle(
                                    color: WGTheme.accentLight,
                                    fontSize: 22,
                                    fontWeight: FontWeight.bold,
                                    letterSpacing: 4,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 32),
                  AnimatedBuilder(
                    animation: _textController,
                    builder: (_, __) => FadeTransition(
                      opacity: _textOpacity,
                      child: SlideTransition(
                        position: _textSlide,
                        child: Column(
                          children: [
                            Text('WIKI',
                                style: TextStyle(
                                    color: WGTheme.textPrimary,
                                    fontSize: 42,
                                    fontWeight: FontWeight.w300,
                                    letterSpacing: 12,
                                    height: 1.0)),
                            Text('GREEN',
                                style: TextStyle(
                                    color: WGTheme.accent,
                                    fontSize: 42,
                                    fontWeight: FontWeight.w900,
                                    letterSpacing: 12,
                                    height: 1.0)),
                            const SizedBox(height: 12),
                            Text('Enciclopedia de Plantas Medicinales',
                                style: TextStyle(
                                    color: WGTheme.textMuted,
                                    fontSize: 13,
                                    letterSpacing: 2)),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 64),
                  AnimatedBuilder(
                    animation: _progressController,
                    builder: (_, __) => Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 80),
                      child: Column(
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(4),
                            child: LinearProgressIndicator(
                              value: _progressValue.value,
                              backgroundColor: WGTheme.surfaceLight,
                              valueColor: AlwaysStoppedAnimation<Color>(
                                  WGTheme.accent),
                              minHeight: 3,
                            ),
                          ),
                          const SizedBox(height: 12),
                          Text(
                            _getLoadingText(_progressValue.value),
                            style: TextStyle(
                                color: WGTheme.textMuted,
                                fontSize: 11,
                                letterSpacing: 1.5),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _getLoadingText(double progress) {
    if (progress < 0.33) return 'CARGANDO PLANTAS...';
    if (progress < 0.66) return 'PREPARANDO ENCICLOPEDIA...';
    return 'LISTO PARA EXPLORAR';
  }

  Widget _buildLeaf(int index) {
    final positions = [
      [0.05, 0.08], [0.85, 0.12], [0.02, 0.55], [0.90, 0.45],
      [0.15, 0.88], [0.80, 0.82], [0.45, 0.03], [0.50, 0.95],
    ];
    final sizes = [60.0, 80.0, 50.0, 70.0, 65.0, 55.0, 75.0, 60.0];
    final opacities = [0.06, 0.04, 0.07, 0.05, 0.06, 0.04, 0.05, 0.07];
    final emojis = ['🍃', '🌿', '🌱', '🍀', '🌾', '🌿', '🍃', '🌱'];

    return Positioned(
      left: MediaQuery.of(context).size.width * positions[index][0],
      top: MediaQuery.of(context).size.height * positions[index][1],
      child: Opacity(
        opacity: opacities[index],
        child: Text(emojis[index], style: TextStyle(fontSize: sizes[index])),
      ),
    );
  }
}

// ══════════════════════════════════════════════
//  HOME SCREEN (sin cambios)
// ══════════════════════════════════════════════

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with TickerProviderStateMixin {
  int _currentIndex = 0;
  late AnimationController _navController;

  final List<Widget> _screens = [
    const DashboardScreen(),
    const PlantsScreen(),
    const SearchScreen(),
    const FavoritesScreen(),
    const AboutScreen(),
  ];

  @override
  void initState() {
    super.initState();
    _navController = AnimationController(
        duration: const Duration(milliseconds: 300), vsync: this);
  }

  @override
  void dispose() {
    _navController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: WGTheme.background,
      body: AnimatedSwitcher(
          duration: const Duration(milliseconds: 300),
          child: _screens[_currentIndex]),
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  Widget _buildBottomNav() {
    final items = [
      {'icon': Icons.dashboard_rounded, 'label': 'Inicio'},
      {'icon': Icons.eco_rounded, 'label': 'Plantas'},
      {'icon': Icons.search_rounded, 'label': 'Buscar'},
      {'icon': Icons.favorite_rounded, 'label': 'Favoritos'},
      {'icon': Icons.info_outline_rounded, 'label': 'Acerca'},
    ];

    return Container(
      decoration: BoxDecoration(
        color: WGTheme.surface,
        border:
            Border(top: BorderSide(color: WGTheme.accent.withOpacity(0.2))),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withOpacity(0.4),
              blurRadius: 20,
              offset: const Offset(0, -5))
        ],
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: List.generate(items.length, (i) {
              final isSelected = i == _currentIndex;
              return GestureDetector(
                onTap: () => setState(() => _currentIndex = i),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? WGTheme.accent.withOpacity(0.15)
                        : Colors.transparent,
                    borderRadius: BorderRadius.circular(12),
                    border: isSelected
                        ? Border.all(
                            color: WGTheme.accent.withOpacity(0.3), width: 1)
                        : null,
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(items[i]['icon'] as IconData,
                          color:
                              isSelected ? WGTheme.accent : WGTheme.textMuted,
                          size: 22),
                      const SizedBox(height: 4),
                      Text(items[i]['label'] as String,
                          style: TextStyle(
                              color: isSelected
                                  ? WGTheme.accent
                                  : WGTheme.textMuted,
                              fontSize: 10,
                              fontWeight: isSelected
                                  ? FontWeight.bold
                                  : FontWeight.normal,
                              letterSpacing: 0.5)),
                    ],
                  ),
                ),
              );
            }),
          ),
        ),
      ),
    );
  }
}

// ══════════════════════════════════════════════
//  DASHBOARD SCREEN
// ← CAMBIO: usa FutureBuilder + plantRepo
// ══════════════════════════════════════════════

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  // ← CAMBIO: futures que reemplazan acceso directo a allPlants
  late Future<List<Plant>> _allPlantsFuture;
  late Future<List<String>> _categoriesFuture;

  @override
  void initState() {
    super.initState();
    // ← CAMBIO: cargar datos desde la base de datos
    _allPlantsFuture = plantRepo.getAll();
    _categoriesFuture = plantRepo.getCategories();
  }

  @override
  Widget build(BuildContext context) {
    // ← CAMBIO: FutureBuilder envuelve todo el contenido
    return FutureBuilder<List<Plant>>(
      future: _allPlantsFuture,
      builder: (context, snapshot) {
        // Mientras carga
        if (!snapshot.hasData) {
          return const Center(
            child: CircularProgressIndicator(color: WGTheme.accent),
          );
        }

        final plants = snapshot.data!;
        final featured = plants.take(3).toList();

        return FutureBuilder<List<String>>(
          future: _categoriesFuture,
          builder: (context, catSnapshot) {
            final categories = catSnapshot.data ?? [];

            return CustomScrollView(
              slivers: [
                // App Bar (sin cambios)
                SliverAppBar(
                  expandedHeight: 200,
                  floating: false,
                  pinned: true,
                  backgroundColor: WGTheme.surface,
                  flexibleSpace: FlexibleSpaceBar(
                    background: Container(
                      decoration: const BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [Color(0xFF1B4332), Color(0xFF2D6A4F)],
                        ),
                      ),
                      child: Stack(
                        children: [
                          Positioned(
                            right: -20,
                            top: -20,
                            child: Opacity(
                                opacity: 0.1,
                                child: Text('🌿',
                                    style: TextStyle(fontSize: 160))),
                          ),
                          Padding(
                            padding:
                                const EdgeInsets.fromLTRB(20, 60, 20, 20),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 10, vertical: 4),
                                  decoration: BoxDecoration(
                                    color: WGTheme.accent.withOpacity(0.2),
                                    borderRadius: BorderRadius.circular(20),
                                    border: Border.all(
                                        color: WGTheme.accentLight
                                            .withOpacity(0.4)),
                                  ),
                                  child: Text('🌿 WG',
                                      style: TextStyle(
                                          color: WGTheme.accentLight,
                                          fontSize: 12,
                                          fontWeight: FontWeight.bold,
                                          letterSpacing: 2)),
                                ),
                                const SizedBox(height: 8),
                                Text('Bienvenido a',
                                    style: TextStyle(
                                        color: WGTheme.textSecondary,
                                        fontSize: 14,
                                        letterSpacing: 1)),
                                Text('WikiGreen',
                                    style: TextStyle(
                                        color: WGTheme.textPrimary,
                                        fontSize: 32,
                                        fontWeight: FontWeight.w900,
                                        letterSpacing: 1,
                                        height: 1.1)),
                                Text('Tu guía de plantas medicinales',
                                    style: TextStyle(
                                        color: WGTheme.textMuted,
                                        fontSize: 13)),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

                // ← CAMBIO: stats usan plants.length desde DB
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      children: [
                        _StatCard(
                            icon: '🌿',
                            value: '${plants.length}',
                            label: 'Plantas'),
                        const SizedBox(width: 12),
                        _StatCard(
                            icon: '📍',
                            value:
                                '${plants.map((p) => p.region).toSet().length}',
                            label: 'Regiones'),
                        const SizedBox(width: 12),
                        _StatCard(
                            icon: '💊',
                            value: '${categories.length}',
                            label: 'Categorías'),
                      ],
                    ),
                  ),
                ),

                // Plantas destacadas
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('Plantas Destacadas',
                            style: TextStyle(
                                color: WGTheme.textPrimary,
                                fontSize: 18,
                                fontWeight: FontWeight.bold)),
                        Text('Ver todas →',
                            style: TextStyle(
                                color: WGTheme.accent, fontSize: 13)),
                      ],
                    ),
                  ),
                ),

                SliverToBoxAdapter(
                  child: SizedBox(
                    height: 220,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      padding: const EdgeInsets.fromLTRB(16, 0, 16, 0),
                      itemCount: featured.length,
                      itemBuilder: (ctx, i) => Padding(
                        padding: const EdgeInsets.only(right: 12),
                        child: _FeaturedPlantCard(plant: featured[i]),
                      ),
                    ),
                  ),
                ),

                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(16, 20, 16, 8),
                    child: Text('Explorar por Categoría',
                        style: TextStyle(
                            color: WGTheme.textPrimary,
                            fontSize: 18,
                            fontWeight: FontWeight.bold)),
                  ),
                ),

                // ← CAMBIO: categories vienen de DB
                SliverPadding(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 100),
                  sliver: SliverGrid(
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 12,
                      childAspectRatio: 1.6,
                    ),
                    delegate: SliverChildBuilderDelegate(
                      (ctx, i) {
                        if (i >= categories.length) return null;
                        final cat = categories[i];
                        final count =
                            plants.where((p) => p.category == cat).length;
                        final plant =
                            plants.firstWhere((p) => p.category == cat);
                        return _CategoryCard(
                          category: cat,
                          count: count,
                          emoji: plant.imageEmoji,
                          // ← CAMBIO: Color.fromValue reconstruye el color desde int
                          color: Color(plant.accentColorValue),
                        );
                      },
                      childCount: categories.length,
                    ),
                  ),
                ),
              ],
            );
          },
        );
      },
    );
  }
}

// ──────────────────────────────────────────────
//  Widgets del Dashboard (cambio menor en color)
// ──────────────────────────────────────────────

class _StatCard extends StatelessWidget {
  final String icon;
  final String value;
  final String label;
  const _StatCard(
      {required this.icon, required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
        decoration: BoxDecoration(
          color: WGTheme.surfaceLight,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: WGTheme.accent.withOpacity(0.2), width: 1),
        ),
        child: Column(
          children: [
            Text(icon, style: const TextStyle(fontSize: 24)),
            const SizedBox(height: 6),
            Text(value,
                style: TextStyle(
                    color: WGTheme.accent,
                    fontSize: 22,
                    fontWeight: FontWeight.w900)),
            Text(label,
                style: TextStyle(color: WGTheme.textMuted, fontSize: 11)),
          ],
        ),
      ),
    );
  }
}

class _FeaturedPlantCard extends StatelessWidget {
  final Plant plant;
  const _FeaturedPlantCard({required this.plant});

  @override
  Widget build(BuildContext context) {
    // ← CAMBIO: reconstruir Color desde int guardado en DB
    final color = Color(plant.accentColorValue);

    return GestureDetector(
      onTap: () => Navigator.push(context,
          MaterialPageRoute(builder: (_) => PlantDetailScreen(plant: plant))),
      child: Container(
        width: 160,
        decoration: BoxDecoration(
          color: WGTheme.surfaceLight,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: color.withOpacity(0.3), width: 1.5),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 110,
              decoration: BoxDecoration(
                borderRadius:
                    const BorderRadius.vertical(top: Radius.circular(18)),
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    color.withOpacity(0.3),
                    color.withOpacity(0.1),
                  ],
                ),
              ),
              child: Center(
                  child:
                      Text(plant.imageEmoji, style: TextStyle(fontSize: 56))),
            ),
            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(plant.name,
                      style: TextStyle(
                          color: WGTheme.textPrimary,
                          fontSize: 14,
                          fontWeight: FontWeight.bold)),
                  const SizedBox(height: 2),
                  Text(plant.category,
                      style: TextStyle(color: color, fontSize: 11)),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      Icon(Icons.location_on,
                          size: 10, color: WGTheme.textMuted),
                      const SizedBox(width: 2),
                      Expanded(
                        child: Text(plant.region,
                            style: TextStyle(
                                color: WGTheme.textMuted, fontSize: 10),
                            overflow: TextOverflow.ellipsis),
                      ),
                    ],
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

class _CategoryCard extends StatelessWidget {
  final String category;
  final int count;
  final String emoji;
  final Color color;
  const _CategoryCard(
      {required this.category,
      required this.count,
      required this.emoji,
      required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: WGTheme.surfaceLight,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: color.withOpacity(0.25), width: 1),
      ),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Row(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: color.withOpacity(0.15),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Center(
                  child: Text(emoji, style: const TextStyle(fontSize: 22))),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(category,
                      style: TextStyle(
                          color: WGTheme.textPrimary,
                          fontSize: 13,
                          fontWeight: FontWeight.bold),
                      overflow: TextOverflow.ellipsis),
                  Text('$count planta${count != 1 ? 's' : ''}',
                      style: TextStyle(color: color, fontSize: 11)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ══════════════════════════════════════════════
//  PLANTS SCREEN
// ← CAMBIO: usa FutureBuilder + plantRepo
// ══════════════════════════════════════════════

class PlantsScreen extends StatefulWidget {
  const PlantsScreen({super.key});

  @override
  State<PlantsScreen> createState() => _PlantsScreenState();
}

class _PlantsScreenState extends State<PlantsScreen> {
  String _selectedCategory = 'Todas';
  // ← CAMBIO: futures desde DB
  late Future<List<String>> _categoriesFuture;
  late Future<List<Plant>> _plantsFuture;

  @override
  void initState() {
    super.initState();
    _categoriesFuture = plantRepo.getCategories();
    _plantsFuture = plantRepo.getAll();
  }

  // ← CAMBIO: recarga plantas filtradas desde DB al cambiar categoría
  void _selectCategory(String cat) {
    setState(() {
      _selectedCategory = cat;
      _plantsFuture = cat == 'Todas'
          ? plantRepo.getAll()
          : plantRepo.byCategory(cat);
    });
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<String>>(
      future: _categoriesFuture,
      builder: (context, catSnap) {
        final categories = ['Todas', ...?catSnap.data];

        return CustomScrollView(
          slivers: [
            SliverAppBar(
              backgroundColor: WGTheme.surface,
              pinned: true,
              title: const Text('Directorio de Plantas'),
              bottom: PreferredSize(
                preferredSize: const Size.fromHeight(60),
                child: Container(
                  height: 52,
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemCount: categories.length,
                    itemBuilder: (_, i) {
                      final cat = categories[i];
                      final isSelected = cat == _selectedCategory;
                      return Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: GestureDetector(
                          // ← CAMBIO: llama _selectCategory que consulta DB
                          onTap: () => _selectCategory(cat),
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 200),
                            padding: const EdgeInsets.symmetric(
                                horizontal: 16, vertical: 6),
                            decoration: BoxDecoration(
                              color: isSelected
                                  ? WGTheme.accent
                                  : WGTheme.surfaceLight,
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(
                                  color: isSelected
                                      ? WGTheme.accent
                                      : WGTheme.accent.withOpacity(0.2)),
                            ),
                            child: Text(cat,
                                style: TextStyle(
                                    color: isSelected
                                        ? WGTheme.background
                                        : WGTheme.textSecondary,
                                    fontSize: 12,
                                    fontWeight: isSelected
                                        ? FontWeight.bold
                                        : FontWeight.normal)),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),
            ),

            // ← CAMBIO: SliverFutureBuilder con los resultados de DB
            FutureBuilderSliver(future: _plantsFuture),
          ],
        );
      },
    );
  }
}

// ← CAMBIO: widget auxiliar para Sliver con FutureBuilder
class FutureBuilderSliver extends StatelessWidget {
  final Future<List<Plant>> future;
  const FutureBuilderSliver({super.key, required this.future});

  @override
  Widget build(BuildContext context) {
    return SliverFillRemaining(
      child: FutureBuilder<List<Plant>>(
        future: future,
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(
                child: CircularProgressIndicator(color: WGTheme.accent));
          }
          final plants = snapshot.data!;
          return ListView.builder(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 100),
            itemCount: plants.length,
            itemBuilder: (ctx, i) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: _PlantListTile(plant: plants[i]),
            ),
          );
        },
      ),
    );
  }
}

// ══════════════════════════════════════════════
//  SEARCH SCREEN
// ← CAMBIO: búsqueda consulta la DB con plantRepo.search()
// ══════════════════════════════════════════════

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _controller = TextEditingController();
  // ← CAMBIO: resultados son Future desde DB
  Future<List<Plant>>? _resultsFuture;
  bool _hasSearched = false;

  // ← CAMBIO: llama a plantRepo.search() en lugar de filtrar lista
  void _search(String query) {
    setState(() {
      if (query.trim().isEmpty) {
        _hasSearched = false;
        _resultsFuture = null;
        return;
      }
      _hasSearched = true;
      _resultsFuture = plantRepo.search(query);
    });
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Buscar Plantas',
                    style: TextStyle(
                        color: WGTheme.textPrimary,
                        fontSize: 28,
                        fontWeight: FontWeight.w900)),
                Text('Por nombre, uso, propiedad o región',
                    style:
                        TextStyle(color: WGTheme.textMuted, fontSize: 13)),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Container(
              decoration: BoxDecoration(
                color: WGTheme.surfaceLight,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: WGTheme.accent.withOpacity(0.3)),
                boxShadow: [
                  BoxShadow(
                      color: WGTheme.accent.withOpacity(0.08),
                      blurRadius: 12)
                ],
              ),
              child: TextField(
                controller: _controller,
                onChanged: _search,
                style: TextStyle(color: WGTheme.textPrimary),
                decoration: InputDecoration(
                  hintText: 'Ej: manzanilla, digestiva, Amazonía...',
                  hintStyle:
                      TextStyle(color: WGTheme.textMuted, fontSize: 14),
                  prefixIcon:
                      Icon(Icons.search_rounded, color: WGTheme.accent),
                  suffixIcon: _controller.text.isNotEmpty
                      ? IconButton(
                          icon: Icon(Icons.clear_rounded,
                              color: WGTheme.textMuted),
                          onPressed: () {
                            _controller.clear();
                            _search('');
                          },
                        )
                      : null,
                  border: InputBorder.none,
                  contentPadding: const EdgeInsets.symmetric(
                      vertical: 16, horizontal: 16),
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          Expanded(
            // ← CAMBIO: FutureBuilder para mostrar resultados de DB
            child: _hasSearched
                ? FutureBuilder<List<Plant>>(
                    future: _resultsFuture,
                    builder: (context, snapshot) {
                      if (!snapshot.hasData) {
                        return const Center(
                            child: CircularProgressIndicator(
                                color: WGTheme.accent));
                      }
                      final results = snapshot.data!;
                      if (results.isEmpty) {
                        return Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text('🔍', style: TextStyle(fontSize: 48)),
                              const SizedBox(height: 12),
                              Text('Sin resultados',
                                  style: TextStyle(
                                      color: WGTheme.textPrimary,
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold)),
                              Text('Intenta con otro término',
                                  style: TextStyle(
                                      color: WGTheme.textMuted,
                                      fontSize: 13)),
                            ],
                          ),
                        );
                      }
                      return ListView.builder(
                        padding:
                            const EdgeInsets.fromLTRB(16, 0, 16, 100),
                        itemCount: results.length,
                        itemBuilder: (_, i) => Padding(
                          padding: const EdgeInsets.only(bottom: 10),
                          child: _PlantListTile(plant: results[i]),
                        ),
                      );
                    },
                  )
                : _buildSuggestions(),
          ),
        ],
      ),
    );
  }

  Widget _buildSuggestions() {
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 100),
      children: [
        Text('Búsquedas sugeridas',
            style: TextStyle(
                color: WGTheme.textSecondary,
                fontSize: 14,
                fontWeight: FontWeight.bold)),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            'Digestiva', 'Amazónica', 'Insomnio', 'Antiinflamatoria',
            'Andina', 'Cicatrizante', 'Ansiedad', 'Parásitos',
          ].map((tag) => GestureDetector(
                onTap: () {
                  _controller.text = tag;
                  _search(tag);
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 14, vertical: 8),
                  decoration: BoxDecoration(
                    color: WGTheme.surfaceLight,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                        color: WGTheme.accent.withOpacity(0.25)),
                  ),
                  child: Text(tag,
                      style: TextStyle(
                          color: WGTheme.textSecondary, fontSize: 13)),
                ),
              )).toList(),
        ),
        const SizedBox(height: 24),
        Text('Todas las plantas',
            style: TextStyle(
                color: WGTheme.textSecondary,
                fontSize: 14,
                fontWeight: FontWeight.bold)),
        const SizedBox(height: 12),
        // ← CAMBIO: carga todas desde DB
        FutureBuilder<List<Plant>>(
          future: plantRepo.getAll(),
          builder: (context, snapshot) {
            if (!snapshot.hasData) return const SizedBox();
            return Column(
              children: snapshot.data!
                  .map((p) => Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: _PlantListTile(plant: p),
                      ))
                  .toList(),
            );
          },
        ),
      ],
    );
  }
}

// ══════════════════════════════════════════════
//  PLANT LIST TILE
// ← CAMBIO: usa Color(plant.accentColorValue) en lugar de plant.accentColor
// ══════════════════════════════════════════════

class _PlantListTile extends StatelessWidget {
  final Plant plant;
  const _PlantListTile({required this.plant});

  @override
  Widget build(BuildContext context) {
    // ← CAMBIO: reconstruir Color desde el int guardado en SQLite
    final color = Color(plant.accentColorValue);

    return GestureDetector(
      onTap: () => Navigator.push(context,
          MaterialPageRoute(builder: (_) => PlantDetailScreen(plant: plant))),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: WGTheme.surfaceLight,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: color.withOpacity(0.25), width: 1),
        ),
        child: Row(
          children: [
            Container(
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                color: color.withOpacity(0.15),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Center(
                  child:
                      Text(plant.imageEmoji, style: TextStyle(fontSize: 30))),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(plant.name,
                          style: TextStyle(
                              color: WGTheme.textPrimary,
                              fontSize: 16,
                              fontWeight: FontWeight.bold)),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 3),
                        decoration: BoxDecoration(
                          color: color.withOpacity(0.15),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(plant.category,
                            style: TextStyle(color: color, fontSize: 10)),
                      ),
                    ],
                  ),
                  const SizedBox(height: 3),
                  Text(plant.scientificName,
                      style: TextStyle(
                          color: WGTheme.textMuted,
                          fontSize: 12,
                          fontStyle: FontStyle.italic)),
                  const SizedBox(height: 6),
                  Text(plant.description,
                      style: TextStyle(
                          color: WGTheme.textSecondary,
                          fontSize: 12,
                          height: 1.4),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Icon(Icons.location_on_outlined,
                          size: 12, color: WGTheme.textMuted),
                      const SizedBox(width: 3),
                      Text(plant.region,
                          style: TextStyle(
                              color: WGTheme.textMuted, fontSize: 11)),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            Icon(Icons.chevron_right_rounded,
                color: WGTheme.textMuted, size: 20),
          ],
        ),
      ),
    );
  }
}

// ══════════════════════════════════════════════
//  FAVORITES SCREEN (sin cambios estructurales)
// ══════════════════════════════════════════════

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Favoritos',
                style: TextStyle(
                    color: WGTheme.textPrimary,
                    fontSize: 28,
                    fontWeight: FontWeight.w900)),
            const SizedBox(height: 8),
            Text('Tus plantas guardadas',
                style: TextStyle(color: WGTheme.textMuted, fontSize: 13)),
            const Expanded(
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text('🌱', style: TextStyle(fontSize: 64)),
                    SizedBox(height: 16),
                    Text('Aún no tienes favoritos',
                        style: TextStyle(
                            color: Color(0xFFE8F5E9),
                            fontSize: 18,
                            fontWeight: FontWeight.bold)),
                    SizedBox(height: 8),
                    Text('Toca el corazón en el detalle\nde una planta para guardarla',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                            color: Color(0xFF6BAF8C), fontSize: 14)),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ══════════════════════════════════════════════
//  ABOUT SCREEN
// ← CAMBIO: stats se cargan desde DB
// ══════════════════════════════════════════════

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 20),
            Container(
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: WGTheme.primaryLight,
                border: Border.all(color: WGTheme.accent, width: 2),
                boxShadow: [
                  BoxShadow(
                      color: WGTheme.accent.withOpacity(0.3),
                      blurRadius: 30,
                      spreadRadius: 5)
                ],
              ),
              child: const Center(
                  child: Text('🌿', style: TextStyle(fontSize: 44))),
            ),
            const SizedBox(height: 20),
            Text('WikiGreen',
                style: TextStyle(
                    color: WGTheme.textPrimary,
                    fontSize: 32,
                    fontWeight: FontWeight.w900,
                    letterSpacing: 2)),
            Text('WG · Versión 1.0',
                style: TextStyle(color: WGTheme.accent, fontSize: 14)),
            const SizedBox(height: 24),
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: WGTheme.surfaceLight,
                borderRadius: BorderRadius.circular(16),
                border:
                    Border.all(color: WGTheme.accent.withOpacity(0.2)),
              ),
              child: Text(
                'WikiGreen es una enciclopedia digital de plantas medicinales y regionales de América Latina. '
                'Nuestro objetivo es preservar y difundir el conocimiento ancestral sobre el uso terapéutico de las plantas, '
                'conectando la sabiduría de los pueblos originarios con el mundo moderno.',
                style: TextStyle(
                    color: WGTheme.textSecondary, fontSize: 14, height: 1.7),
                textAlign: TextAlign.center,
              ),
            ),
            const SizedBox(height: 20),
            // ← CAMBIO: contador de plantas desde DB
            FutureBuilder<List<Plant>>(
              future: plantRepo.getAll(),
              builder: (context, snapshot) {
                final count = snapshot.data?.length ?? 0;
                final items = [
                  ['🌿', 'Plantas Registradas', '$count especies'],
                  ['🌎', 'Cobertura', 'América Latina y Andina'],
                  ['📚', 'Fuentes', 'Medicina tradicional + científica'],
                  ['⚠️', 'Aviso', 'Consultar médico antes de usar'],
                ];
                return Column(
                  children: items
                      .map((item) => Padding(
                            padding: const EdgeInsets.only(bottom: 10),
                            child: Container(
                              padding: const EdgeInsets.all(16),
                              decoration: BoxDecoration(
                                color: WGTheme.surfaceLight,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Row(
                                children: [
                                  Text(item[0],
                                      style: const TextStyle(fontSize: 22)),
                                  const SizedBox(width: 14),
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(item[1],
                                          style: TextStyle(
                                              color: WGTheme.textMuted,
                                              fontSize: 11)),
                                      Text(item[2],
                                          style: TextStyle(
                                              color: WGTheme.textPrimary,
                                              fontSize: 14,
                                              fontWeight: FontWeight.w600)),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ))
                      .toList(),
                );
              },
            ),
            const SizedBox(height: 32),
            Text('© 2025 WikiGreen · Todos los derechos reservados',
                style: TextStyle(color: WGTheme.textMuted, fontSize: 12)),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}

// ══════════════════════════════════════════════
//  PLANT DETAIL SCREEN
// ← CAMBIO: usa usesList y propertiesList del modelo
// ══════════════════════════════════════════════

class PlantDetailScreen extends StatefulWidget {
  final Plant plant;
  const PlantDetailScreen({super.key, required this.plant});

  @override
  State<PlantDetailScreen> createState() => _PlantDetailScreenState();
}

class _PlantDetailScreenState extends State<PlantDetailScreen> {
  bool _isFavorite = false;

  @override
  Widget build(BuildContext context) {
    final plant = widget.plant;
    // ← CAMBIO: reconstruir Color desde int de la DB
    final color = Color(plant.accentColorValue);

    return Scaffold(
      backgroundColor: WGTheme.background,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 280,
            pinned: true,
            backgroundColor: WGTheme.surface,
            leading: IconButton(
              icon: Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                    color: Colors.black38,
                    borderRadius: BorderRadius.circular(10)),
                child: const Icon(Icons.arrow_back_ios_new_rounded,
                    size: 18, color: Colors.white),
              ),
              onPressed: () => Navigator.pop(context),
            ),
            actions: [
              IconButton(
                icon: Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                      color: Colors.black38,
                      borderRadius: BorderRadius.circular(10)),
                  child: Icon(
                    _isFavorite
                        ? Icons.favorite_rounded
                        : Icons.favorite_border_rounded,
                    size: 18,
                    color: _isFavorite ? Colors.red : Colors.white,
                  ),
                ),
                onPressed: () =>
                    setState(() => _isFavorite = !_isFavorite),
              ),
            ],
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [color.withOpacity(0.6), WGTheme.primary],
                  ),
                ),
                child: Stack(
                  children: [
                    Positioned(
                      right: -20,
                      top: 20,
                      child: Opacity(
                          opacity: 0.2,
                          child: Text(plant.imageEmoji,
                              style: const TextStyle(fontSize: 200))),
                    ),
                    Positioned(
                      bottom: 0,
                      left: 0,
                      right: 0,
                      child: Container(
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              Colors.transparent,
                              WGTheme.background.withOpacity(0.9)
                            ],
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 10, vertical: 4),
                              decoration: BoxDecoration(
                                  color: color.withOpacity(0.25),
                                  borderRadius: BorderRadius.circular(8)),
                              child: Text(plant.category,
                                  style: TextStyle(
                                      color: color,
                                      fontSize: 12,
                                      fontWeight: FontWeight.bold)),
                            ),
                            const SizedBox(height: 6),
                            Text(plant.name,
                                style: TextStyle(
                                    color: WGTheme.textPrimary,
                                    fontSize: 30,
                                    fontWeight: FontWeight.w900)),
                            Text(plant.scientificName,
                                style: TextStyle(
                                    color: WGTheme.textSecondary,
                                    fontSize: 14,
                                    fontStyle: FontStyle.italic)),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(16, 20, 16, 100),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                Row(
                  children: [
                    Icon(Icons.location_on_rounded, color: color, size: 16),
                    const SizedBox(width: 4),
                    Text(plant.region,
                        style: TextStyle(color: color, fontSize: 13)),
                  ],
                ),
                const SizedBox(height: 16),
                _DetailSection(
                  title: '📖 Descripción',
                  child: Text(plant.description,
                      style: TextStyle(
                          color: WGTheme.textSecondary,
                          fontSize: 14,
                          height: 1.7)),
                ),
                const SizedBox(height: 16),
                _DetailSection(
                  title: '💊 Usos Medicinales',
                  // ← CAMBIO: usar usesList (getter que convierte "a|b|c" a lista)
                  child: Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: plant.usesList
                        .map((u) => Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 12, vertical: 6),
                              decoration: BoxDecoration(
                                color: color.withOpacity(0.15),
                                borderRadius: BorderRadius.circular(20),
                                border: Border.all(
                                    color: color.withOpacity(0.3)),
                              ),
                              child: Text(u,
                                  style: TextStyle(
                                      color: color, fontSize: 13)),
                            ))
                        .toList(),
                  ),
                ),
                const SizedBox(height: 16),
                _DetailSection(
                  title: '⚗️ Propiedades',
                  // ← CAMBIO: usar propertiesList (getter que convierte "a|b|c" a lista)
                  child: Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: plant.propertiesList
                        .map((pr) => Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 12, vertical: 6),
                              decoration: BoxDecoration(
                                color: WGTheme.surfaceLight,
                                borderRadius: BorderRadius.circular(20),
                                border: Border.all(
                                    color:
                                        WGTheme.accent.withOpacity(0.25)),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Container(
                                      width: 6,
                                      height: 6,
                                      decoration: BoxDecoration(
                                          color: WGTheme.accent,
                                          shape: BoxShape.circle)),
                                  const SizedBox(width: 6),
                                  Text(pr,
                                      style: TextStyle(
                                          color: WGTheme.textSecondary,
                                          fontSize: 13)),
                                ],
                              ),
                            ))
                        .toList(),
                  ),
                ),
                const SizedBox(height: 16),
                _DetailSection(
                  title: '🫖 Preparación',
                  child: Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: WGTheme.accent.withOpacity(0.08),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                          color: WGTheme.accent.withOpacity(0.2)),
                    ),
                    child: Text(plant.preparation,
                        style: TextStyle(
                            color: WGTheme.textSecondary,
                            fontSize: 14,
                            height: 1.6)),
                  ),
                ),
                const SizedBox(height: 16),
                _DetailSection(
                  title: '⚠️ Precauciones',
                  child: Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: Colors.orange.withOpacity(0.08),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                          color: Colors.orange.withOpacity(0.25)),
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('⚠️', style: TextStyle(fontSize: 16)),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(plant.caution,
                              style: const TextStyle(
                                  color: Color(0xFFFFCC80),
                                  fontSize: 13,
                                  height: 1.5)),
                        ),
                      ],
                    ),
                  ),
                ),
              ]),
            ),
          ),
        ],
      ),
    );
  }
}

class _DetailSection extends StatelessWidget {
  final String title;
  final Widget child;
  const _DetailSection({required this.title, required this.child});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title,
            style: TextStyle(
                color: WGTheme.textPrimary,
                fontSize: 16,
                fontWeight: FontWeight.bold)),
        const SizedBox(height: 10),
        child,
      ],
    );
  }
}