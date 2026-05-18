import 'package:flutter/material.dart';
import 'dart:async';
import 'dart:math';

void main() {
  runApp(const WikiGreenApp());
}

// ══════════════════════════════════════════════
//  DATA MODEL
// ══════════════════════════════════════════════

class Plant {
  final String id;
  final String name;
  final String scientificName;
  final String region;
  final String category;
  final String description;
  final List<String> uses;
  final List<String> properties;
  final String imageEmoji;
  final Color accentColor;
  final String preparation;
  final String caution;

  const Plant({
    required this.id,
    required this.name,
    required this.scientificName,
    required this.region,
    required this.category,
    required this.description,
    required this.uses,
    required this.properties,
    required this.imageEmoji,
    required this.accentColor,
    required this.preparation,
    required this.caution,
  });
}

final List<Plant> allPlants = [
  Plant(
    id: '1',
    name: 'Sábila',
    scientificName: 'Aloe vera',
    region: 'América Latina',
    category: 'Cicatrizante',
    description:
        'Planta suculenta de amplio uso medicinal. Su gel cristalino contiene más de 75 compuestos activos, incluyendo vitaminas, minerales, enzimas y aminoácidos que promueven la regeneración celular.',
    uses: ['Quemaduras', 'Cicatrización', 'Hidratación piel', 'Digestión'],
    properties: ['Antiinflamatoria', 'Antibacteriana', 'Regeneradora', 'Hidratante'],
    imageEmoji: '🌵',
    accentColor: Color(0xFF4CAF50),
    preparation: 'Cortar una hoja, extraer el gel y aplicar directamente sobre la zona afectada.',
    caution: 'No ingerir en grandes cantidades. Evitar en embarazo.',
  ),
  Plant(
    id: '2',
    name: 'Manzanilla',
    scientificName: 'Matricaria chamomilla',
    region: 'Andina y Tropical',
    category: 'Digestiva',
    description:
        'Hierba aromática de flores blancas y amarillas, ampliamente usada en medicina tradicional latinoamericana. Posee azulenos y flavonoides que le confieren propiedades calmantes.',
    uses: ['Cólicos', 'Insomnio', 'Gastritis', 'Ansiedad'],
    properties: ['Antiespasmódica', 'Sedante', 'Antiinflamatoria', 'Carminativa'],
    imageEmoji: '🌼',
    accentColor: Color(0xFFFFC107),
    preparation: 'Infusión: 1 cucharada de flores secas en 1 taza de agua hervida. Reposar 10 min.',
    caution: 'Puede causar alergia en personas sensibles a las asteráceas.',
  ),
  Plant(
    id: '3',
    name: 'Uña de Gato',
    scientificName: 'Uncaria tomentosa',
    region: 'Amazonía Peruana',
    category: 'Inmunológica',
    description:
        'Liana trepadora de la selva amazónica peruana y colombiana. Sus espinas curvas parecen garras de felino. Conocida por los pueblos indígenas como "planta sagrada" por sus poderes curativos.',
    uses: ['Sistema inmune', 'Artritis', 'Inflamación', 'Virus'],
    properties: ['Inmunoestimulante', 'Antiinflamatoria', 'Antiviral', 'Antioxidante'],
    imageEmoji: '🌿',
    accentColor: Color(0xFF8BC34A),
    preparation: 'Decocción: hervir 5g de corteza en 1L de agua por 15 min. Tomar 2-3 tazas/día.',
    caution: 'No usar en trasplantados ni con medicamentos inmunosupresores.',
  ),
  Plant(
    id: '4',
    name: 'Jengibre',
    scientificName: 'Zingiber officinale',
    region: 'Tropical Americana',
    category: 'Digestiva',
    description:
        'Rizoma aromático de sabor picante y cálido. El gingerol, su compuesto activo principal, actúa sobre el sistema digestivo y circulatorio. Base de la medicina tradicional en toda América Latina.',
    uses: ['Náuseas', 'Circulación', 'Gripe', 'Dolor muscular'],
    properties: ['Antiemético', 'Vasodilatador', 'Antinauseoso', 'Termogénico'],
    imageEmoji: '🫚',
    accentColor: Color(0xFFFF9800),
    preparation: 'Té: hervir rodajas de jengibre fresco 10 min. Agregar miel y limón al gusto.',
    caution: 'Precaución con anticoagulantes. Evitar en úlcera gástrica activa.',
  ),
  Plant(
    id: '5',
    name: 'Hierba Luisa',
    scientificName: 'Aloysia citrodora',
    region: 'Andina',
    category: 'Nervina',
    description:
        'Arbusto de hojas alargadas con intenso aroma a limón. Muy popular en los Andes colombianos y peruanos. Su aceite esencial contiene citral, responsable del efecto calmante del sistema nervioso.',
    uses: ['Estrés', 'Digestión', 'Insomnio', 'Fiebre'],
    properties: ['Ansiolítica', 'Espasmolítica', 'Febrífuga', 'Digestiva'],
    imageEmoji: '🌾',
    accentColor: Color(0xFF9CCC65),
    preparation: 'Infusión de hojas frescas o secas. 3-4 hojas por taza. Reposar 5 minutos.',
    caution: 'Uso prolongado puede irritar la mucosa gástrica.',
  ),
  Plant(
    id: '6',
    name: 'Coca',
    scientificName: 'Erythroxylum coca',
    region: 'Andina Colombiana',
    category: 'Tradicional',
    description:
        'Planta sagrada de los pueblos andinos con uso milenario. En su forma tradicional (hoja) es un adaptógeno natural usado para el mal de altura, el hambre y el cansancio en comunidades indígenas.',
    uses: ['Mal de altura', 'Energía', 'Ritual ancestral', 'Anestésico local'],
    properties: ['Adaptógena', 'Anestésica', 'Estimulante', 'Nutritiva'],
    imageEmoji: '🍃',
    accentColor: Color(0xFF66BB6A),
    preparation: 'Mambeo o masticado tradicional con cal. Infusión de hojas (mate de coca).',
    caution: 'Uso regulado por ley. Solo en contexto cultural y medicinal tradicional.',
  ),
  Plant(
    id: '7',
    name: 'Árnica',
    scientificName: 'Arnica montana',
    region: 'Zonas Templadas',
    category: 'Traumatológica',
    description:
        'Planta de flores doradas con potentes principios activos (helenalina) que reducen moretones, inflamación y dolor muscular. Ampliamente usada en medicina popular latinoamericana.',
    uses: ['Golpes', 'Moretones', 'Dolor muscular', 'Esguinces'],
    properties: ['Anticontusión', 'Antiinflamatoria', 'Analgésica', 'Revulsiva'],
    imageEmoji: '🌻',
    accentColor: Color(0xFFFFD54F),
    preparation: 'Uso externo: tintura al 20% en alcohol, compresas con infusión concentrada.',
    caution: 'Solo uso externo. Tóxica si se ingiere. No aplicar en piel abierta.',
  ),
  Plant(
    id: '8',
    name: 'Valeriana',
    scientificName: 'Valeriana officinalis',
    region: 'Zonas Frías Andinas',
    category: 'Nervina',
    description:
        'Planta de raíz con olor característico y flores rosadas. Sus ácidos valerénicos actúan sobre receptores GABA del cerebro, produciendo efecto sedante y ansiolítico sin generar dependencia.',
    uses: ['Insomnio', 'Ansiedad', 'Nerviosismo', 'Palpitaciones'],
    properties: ['Sedante', 'Ansiolítica', 'Hipnótica suave', 'Relajante muscular'],
    imageEmoji: '💜',
    accentColor: Color(0xFFBA68C8),
    preparation: 'Infusión de raíz seca: 1 cucharadita en agua. Tomar 30 min antes de dormir.',
    caution: 'No conducir tras su uso. Evitar con alcohol y benzodiacepinas.',
  ),
  Plant(
    id: '9',
    name: 'Paico',
    scientificName: 'Dysphania ambrosioides',
    region: 'América Tropical',
    category: 'Antiparasitaria',
    description:
        'Hierba aromática de uso medicinal precolombino. Conocida en toda América Latina como planta vermífuga. El ascaridol, su compuesto principal, es efectivo contra parásitos intestinales.',
    uses: ['Parásitos intestinales', 'Digestión', 'Gases', 'Menstruación'],
    properties: ['Vermífuga', 'Carminativa', 'Emenagoga', 'Antiséptica'],
    imageEmoji: '🌱',
    accentColor: Color(0xFF26A69A),
    preparation: 'Infusión de hojas frescas. Decocción de planta entera para antiparasitario.',
    caution: 'Tóxica en dosis altas. Prohibida en embarazo. No dar a niños menores de 5 años.',
  ),
  Plant(
    id: '10',
    name: 'Chanca Piedra',
    scientificName: 'Phyllanthus niruri',
    region: 'Amazonía',
    category: 'Renal',
    description:
        'Hierba amazónica conocida como "rompe piedras". Usada ancestralmente para disolver cálculos renales y biliares. Estudios científicos avalan su efecto sobre la litogénesis y función hepática.',
    uses: ['Cálculos renales', 'Hígado', 'Infección urinaria', 'Hepatitis'],
    properties: ['Litotripsica', 'Hepatoprotectora', 'Diurética', 'Antiinflamatoria'],
    imageEmoji: '🪨',
    accentColor: Color(0xFF78909C),
    preparation: 'Decocción: hervir 20g de planta en 1L de agua. Tomar 3 tazas al día por 30 días.',
    caution: 'No usar en insuficiencia renal severa. Consultar médico si hay cólico agudo.',
  ),
  Plant(
    id: '11',
    name: 'Toronjil',
    scientificName: 'Melissa officinalis',
    region: 'Andina y Templada',
    category: 'Cardíaca',
    description:
        'Hierba de aroma cítrico-meloso. Su nombre viene del griego "melissa" (abeja) por atraer abejas. Los flavonoides y aceites esenciales regulan el ritmo cardíaco y calman el sistema nervioso.',
    uses: ['Arritmias leves', 'Ansiedad', 'Insomnio', 'Herpes labial'],
    properties: ['Cardiorreguladora', 'Ansiolítica', 'Antiviral', 'Sedante'],
    imageEmoji: '🫶',
    accentColor: Color(0xFF80CBC4),
    preparation: 'Infusión de hojas frescas o secas. 2 cucharadas en agua caliente, 10 min.',
    caution: 'Puede interferir con medicación tiroidea. Consultar con especialista.',
  ),
  Plant(
    id: '12',
    name: 'Senna',
    scientificName: 'Senna alexandrina',
    region: 'Tropical',
    category: 'Digestiva',
    description:
        'Arbusto de flores amarillas brillantes. Las antraquinonas de sus hojas y vainas estimulan el peristaltismo intestinal. Usada en medicina popular de toda América como purgante natural.',
    uses: ['Estreñimiento', 'Limpieza intestinal', 'Parásitos', 'Digestión lenta'],
    properties: ['Laxante', 'Purgante', 'Vermífuga', 'Colagoga'],
    imageEmoji: '🌿',
    accentColor: Color(0xFFAED581),
    preparation: 'Infusión de hojas secas. No más de 1-2 tazas por día por máximo 7 días.',
    caution: 'Uso prolongado causa dependencia intestinal. Contraindicada en embarazo y colitis.',
  ),
];

// ══════════════════════════════════════════════
//  THEME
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
//  MAIN APP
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
            colors: [
              Color(0xFF1B4332),
              Color(0xFF0D1F17),
            ],
          ),
        ),
        child: Stack(
          children: [
            // Decorative leaves background
            ...List.generate(8, (i) => _buildLeaf(i)),
            // Main content
            Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Logo circle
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
                  // Brand text
                  AnimatedBuilder(
                    animation: _textController,
                    builder: (_, __) => FadeTransition(
                      opacity: _textOpacity,
                      child: SlideTransition(
                        position: _textSlide,
                        child: Column(
                          children: [
                            Text(
                              'WIKI',
                              style: TextStyle(
                                color: WGTheme.textPrimary,
                                fontSize: 42,
                                fontWeight: FontWeight.w300,
                                letterSpacing: 12,
                                height: 1.0,
                              ),
                            ),
                            Text(
                              'GREEN',
                              style: TextStyle(
                                color: WGTheme.accent,
                                fontSize: 42,
                                fontWeight: FontWeight.w900,
                                letterSpacing: 12,
                                height: 1.0,
                              ),
                            ),
                            const SizedBox(height: 12),
                            Text(
                              'Enciclopedia de Plantas Medicinales',
                              style: TextStyle(
                                color: WGTheme.textMuted,
                                fontSize: 13,
                                letterSpacing: 2,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 64),
                  // Progress bar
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
                              backgroundColor:
                                  WGTheme.surfaceLight,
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
                              letterSpacing: 1.5,
                            ),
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
        child: Text(emojis[index],
            style: TextStyle(fontSize: sizes[index])),
      ),
    );
  }
}

// ══════════════════════════════════════════════
//  HOME SCREEN (Dashboard + Navigation)
// ══════════════════════════════════════════════

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with TickerProviderStateMixin {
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
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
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
        child: _screens[_currentIndex],
      ),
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
        border: Border(
          top: BorderSide(color: WGTheme.accent.withOpacity(0.2), width: 1),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.4),
            blurRadius: 20,
            offset: const Offset(0, -5),
          ),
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
                  padding: const EdgeInsets.symmetric(
                      horizontal: 16, vertical: 8),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? WGTheme.accent.withOpacity(0.15)
                        : Colors.transparent,
                    borderRadius: BorderRadius.circular(12),
                    border: isSelected
                        ? Border.all(
                            color: WGTheme.accent.withOpacity(0.3),
                            width: 1)
                        : null,
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        items[i]['icon'] as IconData,
                        color: isSelected
                            ? WGTheme.accent
                            : WGTheme.textMuted,
                        size: 22,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        items[i]['label'] as String,
                        style: TextStyle(
                          color: isSelected
                              ? WGTheme.accent
                              : WGTheme.textMuted,
                          fontSize: 10,
                          fontWeight: isSelected
                              ? FontWeight.bold
                              : FontWeight.normal,
                          letterSpacing: 0.5,
                        ),
                      ),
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
// ══════════════════════════════════════════════

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final categories = allPlants.map((p) => p.category).toSet().toList();
    final featured = allPlants.take(3).toList();

    return CustomScrollView(
      slivers: [
        // App Bar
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
                  colors: [
                    Color(0xFF1B4332),
                    Color(0xFF2D6A4F),
                  ],
                ),
              ),
              child: Stack(
                children: [
                  // Decorative elements
                  Positioned(
                    right: -20,
                    top: -20,
                    child: Opacity(
                      opacity: 0.1,
                      child: Text('🌿',
                          style: TextStyle(fontSize: 160)),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 60, 20, 20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 10, vertical: 4),
                              decoration: BoxDecoration(
                                color: WGTheme.accent.withOpacity(0.2),
                                borderRadius: BorderRadius.circular(20),
                                border: Border.all(
                                    color: WGTheme.accentLight.withOpacity(0.4)),
                              ),
                              child: Text(
                                '🌿 WG',
                                style: TextStyle(
                                  color: WGTheme.accentLight,
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                  letterSpacing: 2,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Bienvenido a',
                          style: TextStyle(
                            color: WGTheme.textSecondary,
                            fontSize: 14,
                            letterSpacing: 1,
                          ),
                        ),
                        Text(
                          'WikiGreen',
                          style: TextStyle(
                            color: WGTheme.textPrimary,
                            fontSize: 32,
                            fontWeight: FontWeight.w900,
                            letterSpacing: 1,
                            height: 1.1,
                          ),
                        ),
                        Text(
                          'Tu guía de plantas medicinales',
                          style: TextStyle(
                            color: WGTheme.textMuted,
                            fontSize: 13,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),

        // Stats Row
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                _StatCard(
                    icon: '🌿',
                    value: '${allPlants.length}',
                    label: 'Plantas'),
                const SizedBox(width: 12),
                _StatCard(
                    icon: '📍',
                    value: '${allPlants.map((p) => p.region).toSet().length}',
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

        // Featured Plants
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Plantas Destacadas',
                  style: TextStyle(
                    color: WGTheme.textPrimary,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  'Ver todas →',
                  style: TextStyle(
                    color: WGTheme.accent,
                    fontSize: 13,
                  ),
                ),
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

        // Categories
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 20, 16, 8),
            child: Text(
              'Explorar por Categoría',
              style: TextStyle(
                color: WGTheme.textPrimary,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),

        SliverPadding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 100),
          sliver: SliverGrid(
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 1.6,
            ),
            delegate: SliverChildBuilderDelegate(
              (ctx, i) {
                final cat = categories[i];
                final count = allPlants
                    .where((p) => p.category == cat)
                    .length;
                final plant =
                    allPlants.firstWhere((p) => p.category == cat);
                return _CategoryCard(
                  category: cat,
                  count: count,
                  emoji: plant.imageEmoji,
                  color: plant.accentColor,
                );
              },
              childCount: categories.length,
            ),
          ),
        ),
      ],
    );
  }
}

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
          border: Border.all(
              color: WGTheme.accent.withOpacity(0.2), width: 1),
        ),
        child: Column(
          children: [
            Text(icon, style: const TextStyle(fontSize: 24)),
            const SizedBox(height: 6),
            Text(
              value,
              style: TextStyle(
                color: WGTheme.accent,
                fontSize: 22,
                fontWeight: FontWeight.w900,
              ),
            ),
            Text(
              label,
              style: TextStyle(
                color: WGTheme.textMuted,
                fontSize: 11,
              ),
            ),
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
    return GestureDetector(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => PlantDetailScreen(plant: plant)),
      ),
      child: Container(
        width: 160,
        decoration: BoxDecoration(
          color: WGTheme.surfaceLight,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
              color: plant.accentColor.withOpacity(0.3), width: 1.5),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image area
            Container(
              height: 110,
              decoration: BoxDecoration(
                borderRadius:
                    const BorderRadius.vertical(top: Radius.circular(18)),
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    plant.accentColor.withOpacity(0.3),
                    plant.accentColor.withOpacity(0.1),
                  ],
                ),
              ),
              child: Center(
                child: Text(plant.imageEmoji,
                    style: const TextStyle(fontSize: 56)),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    plant.name,
                    style: TextStyle(
                      color: WGTheme.textPrimary,
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    plant.category,
                    style: TextStyle(
                      color: plant.accentColor,
                      fontSize: 11,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      Icon(Icons.location_on,
                          size: 10, color: WGTheme.textMuted),
                      const SizedBox(width: 2),
                      Expanded(
                        child: Text(
                          plant.region,
                          style: TextStyle(
                              color: WGTheme.textMuted, fontSize: 10),
                          overflow: TextOverflow.ellipsis,
                        ),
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
                  Text(
                    category,
                    style: TextStyle(
                      color: WGTheme.textPrimary,
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                  Text(
                    '$count planta${count != 1 ? 's' : ''}',
                    style: TextStyle(color: color, fontSize: 11),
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

// ══════════════════════════════════════════════
//  PLANTS LIST SCREEN
// ══════════════════════════════════════════════

class PlantsScreen extends StatefulWidget {
  const PlantsScreen({super.key});

  @override
  State<PlantsScreen> createState() => _PlantsScreenState();
}

class _PlantsScreenState extends State<PlantsScreen> {
  String _selectedCategory = 'Todas';

  List<String> get _categories =>
      ['Todas', ...allPlants.map((p) => p.category).toSet().toList()];

  List<Plant> get _filtered => _selectedCategory == 'Todas'
      ? allPlants
      : allPlants.where((p) => p.category == _selectedCategory).toList();

  @override
  Widget build(BuildContext context) {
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
                itemCount: _categories.length,
                itemBuilder: (_, i) {
                  final cat = _categories[i];
                  final isSelected = cat == _selectedCategory;
                  return Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: GestureDetector(
                      onTap: () =>
                          setState(() => _selectedCategory = cat),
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
                                : WGTheme.accent.withOpacity(0.2),
                          ),
                        ),
                        child: Text(
                          cat,
                          style: TextStyle(
                            color: isSelected
                                ? WGTheme.background
                                : WGTheme.textSecondary,
                            fontSize: 12,
                            fontWeight: isSelected
                                ? FontWeight.bold
                                : FontWeight.normal,
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        ),
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 100),
          sliver: SliverList(
            delegate: SliverChildBuilderDelegate(
              (ctx, i) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: _PlantListTile(plant: _filtered[i]),
              ),
              childCount: _filtered.length,
            ),
          ),
        ),
      ],
    );
  }
}

class _PlantListTile extends StatelessWidget {
  final Plant plant;
  const _PlantListTile({required this.plant});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => PlantDetailScreen(plant: plant)),
      ),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: WGTheme.surfaceLight,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
              color: plant.accentColor.withOpacity(0.25), width: 1),
        ),
        child: Row(
          children: [
            // Emoji
            Container(
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                color: plant.accentColor.withOpacity(0.15),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Center(
                child: Text(plant.imageEmoji,
                    style: const TextStyle(fontSize: 30)),
              ),
            ),
            const SizedBox(width: 14),
            // Info
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        plant.name,
                        style: TextStyle(
                          color: WGTheme.textPrimary,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 3),
                        decoration: BoxDecoration(
                          color: plant.accentColor.withOpacity(0.15),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          plant.category,
                          style: TextStyle(
                              color: plant.accentColor, fontSize: 10),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 3),
                  Text(
                    plant.scientificName,
                    style: TextStyle(
                      color: WGTheme.textMuted,
                      fontSize: 12,
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    plant.description,
                    style: TextStyle(
                      color: WGTheme.textSecondary,
                      fontSize: 12,
                      height: 1.4,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Icon(Icons.location_on_outlined,
                          size: 12, color: WGTheme.textMuted),
                      const SizedBox(width: 3),
                      Text(
                        plant.region,
                        style: TextStyle(
                            color: WGTheme.textMuted, fontSize: 11),
                      ),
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
//  SEARCH SCREEN
// ══════════════════════════════════════════════

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _controller = TextEditingController();
  List<Plant> _results = [];
  bool _hasSearched = false;

  void _search(String query) {
    setState(() {
      _hasSearched = true;
      if (query.trim().isEmpty) {
        _results = [];
        _hasSearched = false;
        return;
      }
      final q = query.toLowerCase();
      _results = allPlants.where((p) {
        return p.name.toLowerCase().contains(q) ||
            p.scientificName.toLowerCase().contains(q) ||
            p.region.toLowerCase().contains(q) ||
            p.category.toLowerCase().contains(q) ||
            p.uses.any((u) => u.toLowerCase().contains(q)) ||
            p.properties.any((pr) => pr.toLowerCase().contains(q));
      }).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Buscar Plantas',
                  style: TextStyle(
                    color: WGTheme.textPrimary,
                    fontSize: 28,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                Text(
                  'Por nombre, uso, propiedad o región',
                  style: TextStyle(
                      color: WGTheme.textMuted, fontSize: 13),
                ),
              ],
            ),
          ),
          // Search bar
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Container(
              decoration: BoxDecoration(
                color: WGTheme.surfaceLight,
                borderRadius: BorderRadius.circular(16),
                border:
                    Border.all(color: WGTheme.accent.withOpacity(0.3)),
                boxShadow: [
                  BoxShadow(
                    color: WGTheme.accent.withOpacity(0.08),
                    blurRadius: 12,
                    spreadRadius: 0,
                  ),
                ],
              ),
              child: TextField(
                controller: _controller,
                onChanged: _search,
                style: TextStyle(color: WGTheme.textPrimary),
                decoration: InputDecoration(
                  hintText: 'Ej: manzanilla, digestiva, Amazonía...',
                  hintStyle: TextStyle(
                      color: WGTheme.textMuted, fontSize: 14),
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
          // Results
          Expanded(
            child: _hasSearched
                ? _results.isEmpty
                    ? Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text('🔍',
                                style: TextStyle(fontSize: 48)),
                            const SizedBox(height: 12),
                            Text(
                              'Sin resultados',
                              style: TextStyle(
                                  color: WGTheme.textPrimary,
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold),
                            ),
                            Text(
                              'Intenta con otro término',
                              style: TextStyle(
                                  color: WGTheme.textMuted,
                                  fontSize: 13),
                            ),
                          ],
                        ),
                      )
                    : ListView.builder(
                        padding: const EdgeInsets.fromLTRB(16, 0, 16, 100),
                        itemCount: _results.length,
                        itemBuilder: (_, i) => Padding(
                          padding: const EdgeInsets.only(bottom: 10),
                          child: _PlantListTile(plant: _results[i]),
                        ),
                      )
                : ListView(
                    padding:
                        const EdgeInsets.fromLTRB(16, 0, 16, 100),
                    children: [
                      Text(
                        'Búsquedas sugeridas',
                        style: TextStyle(
                          color: WGTheme.textSecondary,
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          'Digestiva',
                          'Amazónica',
                          'Insomnio',
                          'Antiinflamatoria',
                          'Andina',
                          'Cicatrizante',
                          'Ansiedad',
                          'Parásitos',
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
                                    color:
                                        WGTheme.accent.withOpacity(0.25),
                                  ),
                                ),
                                child: Text(
                                  tag,
                                  style: TextStyle(
                                    color: WGTheme.textSecondary,
                                    fontSize: 13,
                                  ),
                                ),
                              ),
                            )).toList(),
                      ),
                      const SizedBox(height: 24),
                      Text(
                        'Todas las plantas',
                        style: TextStyle(
                          color: WGTheme.textSecondary,
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 12),
                      ...allPlants.map((p) => Padding(
                            padding: const EdgeInsets.only(bottom: 10),
                            child: _PlantListTile(plant: p),
                          )),
                    ],
                  ),
          ),
        ],
      ),
    );
  }
}

// ══════════════════════════════════════════════
//  FAVORITES SCREEN (placeholder with state)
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
            Text(
              'Favoritos',
              style: TextStyle(
                color: WGTheme.textPrimary,
                fontSize: 28,
                fontWeight: FontWeight.w900,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Tus plantas guardadas',
              style: TextStyle(color: WGTheme.textMuted, fontSize: 13),
            ),
            const Expanded(
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text('🌱', style: TextStyle(fontSize: 64)),
                    SizedBox(height: 16),
                    Text(
                      'Aún no tienes favoritos',
                      style: TextStyle(
                        color: Color(0xFFE8F5E9),
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      'Toca el corazón en el detalle\nde una planta para guardarla',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Color(0xFF6BAF8C), fontSize: 14),
                    ),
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
                    spreadRadius: 5,
                  ),
                ],
              ),
              child: const Center(
                child: Text('🌿', style: TextStyle(fontSize: 44)),
              ),
            ),
            const SizedBox(height: 20),
            Text(
              'WikiGreen',
              style: TextStyle(
                color: WGTheme.textPrimary,
                fontSize: 32,
                fontWeight: FontWeight.w900,
                letterSpacing: 2,
              ),
            ),
            Text(
              'WG · Versión 1.0',
              style: TextStyle(color: WGTheme.accent, fontSize: 14),
            ),
            const SizedBox(height: 24),
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: WGTheme.surfaceLight,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                    color: WGTheme.accent.withOpacity(0.2)),
              ),
              child: Text(
                'WikiGreen es una enciclopedia digital de plantas medicinales y regionales de América Latina. '
                'Nuestro objetivo es preservar y difundir el conocimiento ancestral sobre el uso terapéutico de las plantas, '
                'conectando la sabiduría de los pueblos originarios con el mundo moderno.',
                style: TextStyle(
                  color: WGTheme.textSecondary,
                  fontSize: 14,
                  height: 1.7,
                ),
                textAlign: TextAlign.center,
              ),
            ),
            const SizedBox(height: 20),
            ...[
              ['🌿', 'Plantas Registradas', '${allPlants.length} especies'],
              ['🌎', 'Cobertura', 'América Latina y Andina'],
              ['📚', 'Fuentes', 'Medicina tradicional + científica'],
              ['⚠️', 'Aviso', 'Consultar médico antes de usar'],
            ].map(
              (item) => Padding(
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
                        crossAxisAlignment: CrossAxisAlignment.start,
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
              ),
            ),
            const SizedBox(height: 32),
            Text(
              '© 2025 WikiGreen · Todos los derechos reservados',
              style:
                  TextStyle(color: WGTheme.textMuted, fontSize: 12),
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}

// ══════════════════════════════════════════════
//  PLANT DETAIL SCREEN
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
    return Scaffold(
      backgroundColor: WGTheme.background,
      body: CustomScrollView(
        slivers: [
          // Hero header
          SliverAppBar(
            expandedHeight: 280,
            pinned: true,
            backgroundColor: WGTheme.surface,
            leading: IconButton(
              icon: Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: Colors.black38,
                  borderRadius: BorderRadius.circular(10),
                ),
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
                    borderRadius: BorderRadius.circular(10),
                  ),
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
                    colors: [
                      plant.accentColor.withOpacity(0.6),
                      WGTheme.primary,
                    ],
                  ),
                ),
                child: Stack(
                  children: [
                    // Large background emoji
                    Positioned(
                      right: -20,
                      top: 20,
                      child: Opacity(
                        opacity: 0.2,
                        child: Text(plant.imageEmoji,
                            style: const TextStyle(fontSize: 200)),
                      ),
                    ),
                    // Info overlay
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
                              WGTheme.background.withOpacity(0.9),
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
                                color: plant.accentColor.withOpacity(0.25),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Text(
                                plant.category,
                                style: TextStyle(
                                    color: plant.accentColor,
                                    fontSize: 12,
                                    fontWeight: FontWeight.bold),
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              plant.name,
                              style: TextStyle(
                                color: WGTheme.textPrimary,
                                fontSize: 30,
                                fontWeight: FontWeight.w900,
                              ),
                            ),
                            Text(
                              plant.scientificName,
                              style: TextStyle(
                                color: WGTheme.textSecondary,
                                fontSize: 14,
                                fontStyle: FontStyle.italic,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // Body content
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(16, 20, 16, 100),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                // Region chip
                Row(
                  children: [
                    Icon(Icons.location_on_rounded,
                        color: plant.accentColor, size: 16),
                    const SizedBox(width: 4),
                    Text(
                      plant.region,
                      style: TextStyle(
                          color: plant.accentColor, fontSize: 13),
                    ),
                  ],
                ),
                const SizedBox(height: 16),

                // Description
                _DetailSection(
                  title: '📖 Descripción',
                  child: Text(
                    plant.description,
                    style: TextStyle(
                      color: WGTheme.textSecondary,
                      fontSize: 14,
                      height: 1.7,
                    ),
                  ),
                ),

                const SizedBox(height: 16),

                // Uses
                _DetailSection(
                  title: '💊 Usos Medicinales',
                  child: Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: plant.uses
                        .map((u) => Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 12, vertical: 6),
                              decoration: BoxDecoration(
                                color: plant.accentColor.withOpacity(0.15),
                                borderRadius: BorderRadius.circular(20),
                                border: Border.all(
                                    color:
                                        plant.accentColor.withOpacity(0.3)),
                              ),
                              child: Text(
                                u,
                                style: TextStyle(
                                    color: plant.accentColor,
                                    fontSize: 13),
                              ),
                            ))
                        .toList(),
                  ),
                ),

                const SizedBox(height: 16),

                // Properties
                _DetailSection(
                  title: '⚗️ Propiedades',
                  child: Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: plant.properties
                        .map((pr) => Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 12, vertical: 6),
                              decoration: BoxDecoration(
                                color: WGTheme.surfaceLight,
                                borderRadius: BorderRadius.circular(20),
                                border: Border.all(
                                    color: WGTheme.accent.withOpacity(0.25)),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Container(
                                    width: 6,
                                    height: 6,
                                    decoration: BoxDecoration(
                                      color: WGTheme.accent,
                                      shape: BoxShape.circle,
                                    ),
                                  ),
                                  const SizedBox(width: 6),
                                  Text(
                                    pr,
                                    style: TextStyle(
                                        color: WGTheme.textSecondary,
                                        fontSize: 13),
                                  ),
                                ],
                              ),
                            ))
                        .toList(),
                  ),
                ),

                const SizedBox(height: 16),

                // Preparation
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
                    child: Text(
                      plant.preparation,
                      style: TextStyle(
                        color: WGTheme.textSecondary,
                        fontSize: 14,
                        height: 1.6,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 16),

                // Caution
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
                        const Text('⚠️',
                            style: TextStyle(fontSize: 16)),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            plant.caution,
                            style: const TextStyle(
                              color: Color(0xFFFFCC80),
                              fontSize: 13,
                              height: 1.5,
                            ),
                          ),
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
        Text(
          title,
          style: TextStyle(
            color: WGTheme.textPrimary,
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 10),
        child,
      ],
    );
  }
}
