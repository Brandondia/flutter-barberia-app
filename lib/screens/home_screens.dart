import 'package:flutter/material.dart';
import '../service/api_service.dart';
import 'appointmentscreen.dart';

class HomeScreen extends StatelessWidget {
  final ApiService apiService = ApiService();

  HomeScreen({super.key});

  // ── Paleta vintage barbería ──────────────────────────────────────────────
  static const Color _cream = Color(0xFFF5E6C8);
  static const Color _gold = Color(0xFFB8860B);
  static const Color _goldLight = Color(0xFFD4A82A);
  static const Color _darkBrown = Color(0xFF1A0F0A);
  static const Color _medBrown = Color(0xFF3D2314);
  static const Color _lightBrown = Color(0xFF6B3A2A);
  static const Color _red = Color(0xFF8B1A1A);
  static const Color _deepBrown = Color(0xFF2A1208);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _darkBrown,
      body: Stack(
        children: [
          // ── Fondo con degradado radial ──────────────────────────────────
          Container(
            decoration: const BoxDecoration(
              gradient: RadialGradient(
                center: Alignment(0, -0.5),
                radius: 1.4,
                colors: [
                  Color(0xFF2E1810),
                  Color(0xFF1A0F0A),
                  Color(0xFF0D0705),
                ],
                stops: [0.0, 0.55, 1.0],
              ),
            ),
          ),

          // ── Patrón de fondo ─────────────────────────────────────────────
          Positioned.fill(child: CustomPaint(painter: _VintageBgPainter())),

          // ── Contenido ───────────────────────────────────────────────────
          SafeArea(
            child: Column(
              children: [
                // ── Barra decorativa superior ─────────────────────────────
                _buildTopBar(),

                // ── Header ───────────────────────────────────────────────
                _buildHeader(),

                // ── Lista de servicios ────────────────────────────────────
                Expanded(
                  child: FutureBuilder<List<dynamic>>(
                    future: apiService.fetchServices(),
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return _buildLoading();
                      }
                      if (snapshot.hasError) {
                        return _buildError(snapshot.error);
                      }
                      final services = snapshot.data ?? [];
                      if (services.isEmpty) {
                        return _buildEmpty();
                      }
                      return _buildServiceList(services);
                    },
                  ),
                ),

                // ── Footer decorativo ─────────────────────────────────────
                _buildFooter(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ── Top bar (barber pole stripes) ────────────────────────────────────────
  Widget _buildTopBar() {
    return Column(
      children: [
        SizedBox(
          height: 5,
          child: Row(
            children: List.generate(
              36,
              (i) => Expanded(
                child: Container(
                  color: i % 3 == 0
                      ? _red
                      : i % 3 == 1
                      ? _cream
                      : _gold,
                ),
              ),
            ),
          ),
        ),
        Container(height: 1, color: _gold.withOpacity(0.25)),
      ],
    );
  }

  // ── Header con título ────────────────────────────────────────────────────
  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.fromLTRB(24, 28, 24, 24),
      child: Column(
        children: [
          // Título principal
          ShaderMask(
            shaderCallback: (rect) => const LinearGradient(
              colors: [_gold, _goldLight, _gold],
            ).createShader(rect),
            child: const Text(
              'NUESTROS SERVICIOS',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.white,
                letterSpacing: 7,
              ),
            ),
          ),

          const SizedBox(height: 10),

          // Separador ornamental
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(width: 50, height: 1, color: _gold),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 12),
                child: Text(
                  '✦',
                  style: TextStyle(color: _gold, fontSize: 10),
                ),
              ),
              Container(width: 50, height: 1, color: _gold),
            ],
          ),

          const SizedBox(height: 8),

          Text(
            'Elige el servicio que mejor se adapte a ti',
            style: TextStyle(
              fontSize: 11,
              color: _cream.withOpacity(0.4),
              letterSpacing: 1,
            ),
          ),
        ],
      ),
    );
  }

  // ── Lista de servicios ───────────────────────────────────────────────────
  Widget _buildServiceList(List<dynamic> services) {
    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
      itemCount: services.length,
      itemBuilder: (context, index) {
        final service = services[index];
        return _ServiceCard(
          service: service,
          index: index,
          gold: _gold,
          goldLight: _goldLight,
          cream: _cream,
          medBrown: _medBrown,
          lightBrown: _lightBrown,
          deepBrown: _deepBrown,
          red: _red,
        );
      },
    );
  }

  // ── Estado de carga ──────────────────────────────────────────────────────
  Widget _buildLoading() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(
            width: 36,
            height: 36,
            child: CircularProgressIndicator(
              strokeWidth: 2,
              color: _gold,
              backgroundColor: _lightBrown.withOpacity(0.3),
            ),
          ),
          const SizedBox(height: 20),
          Text(
            'CARGANDO SERVICIOS',
            style: TextStyle(
              color: _gold.withOpacity(0.6),
              fontSize: 10,
              letterSpacing: 4,
            ),
          ),
        ],
      ),
    );
  }

  // ── Estado de error ──────────────────────────────────────────────────────
  Widget _buildError(Object? error) {
    final msg = error is ApiException ? error.message : 'Error al cargar datos';
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 40),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 64,
              height: 64,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: _red.withOpacity(0.5), width: 1.5),
                color: _red.withOpacity(0.08),
              ),
              child: const Center(
                child: Text('✂', style: TextStyle(fontSize: 28, color: Color(0xFF8B1A1A))),
              ),
            ),
            const SizedBox(height: 20),
            Text(
              msg,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: _cream.withOpacity(0.55),
                fontSize: 13,
                letterSpacing: 1,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              'Verifica tu conexión e intenta de nuevo',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: _cream.withOpacity(0.3),
                fontSize: 11,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ── Estado vacío ─────────────────────────────────────────────────────────
  Widget _buildEmpty() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text('✦', style: TextStyle(color: _gold, fontSize: 32)),
          const SizedBox(height: 16),
          Text(
            'Sin servicios disponibles',
            style: TextStyle(
              color: _cream.withOpacity(0.5),
              fontSize: 13,
              letterSpacing: 1,
            ),
          ),
        ],
      ),
    );
  }

  // ── Footer ───────────────────────────────────────────────────────────────
  Widget _buildFooter() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(width: 50, height: 1, color: _lightBrown.withOpacity(0.4)),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 14),
            child: Text(
              '✂   BARBERSHOP   ✂',
              style: TextStyle(
                color: Color(0xFF4A2818),
                fontSize: 9,
                letterSpacing: 4,
              ),
            ),
          ),
          Container(width: 50, height: 1, color: _lightBrown.withOpacity(0.4)),
        ],
      ),
    );
  }
}

// ── Tarjeta de servicio animada ──────────────────────────────────────────────
class _ServiceCard extends StatefulWidget {
  final dynamic service;
  final int index;
  final Color gold, goldLight, cream, medBrown, lightBrown, deepBrown, red;

  const _ServiceCard({
    required this.service,
    required this.index,
    required this.gold,
    required this.goldLight,
    required this.cream,
    required this.medBrown,
    required this.lightBrown,
    required this.deepBrown,
    required this.red,
  });

  @override
  State<_ServiceCard> createState() => _ServiceCardState();
}

class _ServiceCardState extends State<_ServiceCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _fade;
  late Animation<Offset> _slide;
  bool _pressed = false;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );
    _fade = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _ctrl, curve: Curves.easeOut),
    );
    _slide = Tween<Offset>(
      begin: const Offset(0, 0.15),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeOutCubic));

    // Entrada escalonada por índice
    Future.delayed(Duration(milliseconds: 80 * widget.index), () {
      if (mounted) _ctrl.forward();
    });
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final service = widget.service;
    final name = service['name']?.toString() ?? 'Servicio';
    final price = service['price']?.toString() ?? '—';
    final duration = service['duration']?.toString();
    final description = service['description']?.toString();

    return FadeTransition(
      opacity: _fade,
      child: SlideTransition(
        position: _slide,
        child: GestureDetector(
          onTapDown: (_) => setState(() => _pressed = true),
          onTapUp: (_) {
            setState(() => _pressed = false);
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => AppointmentScreen(
                  serviceName: name,
                  servicePrice: price,
                ),
              ),
            );
          },
          onTapCancel: () => setState(() => _pressed = false),
          child: AnimatedScale(
            scale: _pressed ? 0.97 : 1.0,
            duration: const Duration(milliseconds: 120),
            child: Container(
              margin: const EdgeInsets.only(bottom: 14),
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  // Sombra desplazada
                  Positioned(
                    top: 3,
                    left: 3,
                    right: -3,
                    bottom: -3,
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(3),
                        color: widget.gold.withOpacity(0.06),
                      ),
                    ),
                  ),

                  // Tarjeta principal
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(3),
                      color: widget.medBrown,
                      border: Border.all(
                        color: widget.gold.withOpacity(0.35),
                        width: 1,
                      ),
                    ),
                    child: Row(
                      children: [
                        // ── Franja izquierda con número ──────────────────
                        Container(
                          width: 52,
                          padding: const EdgeInsets.symmetric(vertical: 20),
                          decoration: BoxDecoration(
                            borderRadius: const BorderRadius.only(
                              topLeft: Radius.circular(3),
                              bottomLeft: Radius.circular(3),
                            ),
                            color: widget.deepBrown,
                            border: Border(
                              right: BorderSide(
                                color: widget.gold.withOpacity(0.35),
                                width: 1,
                              ),
                            ),
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                '${(widget.index + 1).toString().padLeft(2, '0')}',
                                style: TextStyle(
                                  color: widget.gold.withOpacity(0.5),
                                  fontSize: 11,
                                  letterSpacing: 1,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 6),
                              Container(
                                width: 1,
                                height: 16,
                                color: widget.gold.withOpacity(0.2),
                              ),
                              const SizedBox(height: 6),
                              const Text(
                                '✦',
                                style: TextStyle(
                                  color: Color(0xFFB8860B),
                                  fontSize: 10,
                                ),
                              ),
                            ],
                          ),
                        ),

                        // ── Contenido principal ──────────────────────────
                        Expanded(
                          child: Padding(
                            padding: const EdgeInsets.fromLTRB(16, 16, 16, 16),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                // Nombre del servicio
                                Text(
                                  name.toUpperCase(),
                                  style: TextStyle(
                                    color: widget.cream,
                                    fontSize: 13,
                                    fontWeight: FontWeight.bold,
                                    letterSpacing: 2,
                                  ),
                                ),

                                // Descripción (si viene de n8n)
                                if (description != null &&
                                    description.isNotEmpty) ...[
                                  const SizedBox(height: 5),
                                  Text(
                                    description,
                                    style: TextStyle(
                                      color: widget.cream.withOpacity(0.4),
                                      fontSize: 11,
                                      height: 1.4,
                                    ),
                                  ),
                                ],

                                const SizedBox(height: 10),

                                // Duración + precio
                                Row(
                                  children: [
                                    if (duration != null &&
                                        duration.isNotEmpty) ...[
                                      Icon(
                                        Icons.schedule,
                                        size: 12,
                                        color: widget.gold.withOpacity(0.5),
                                      ),
                                      const SizedBox(width: 4),
                                      Text(
                                        '$duration min',
                                        style: TextStyle(
                                          color: widget.cream.withOpacity(0.4),
                                          fontSize: 11,
                                          letterSpacing: 1,
                                        ),
                                      ),
                                      const SizedBox(width: 12),
                                    ],
                                    Container(
                                      width: 1,
                                      height: 10,
                                      color: duration != null
                                          ? widget.lightBrown.withOpacity(0.5)
                                          : Colors.transparent,
                                    ),
                                    if (duration != null)
                                      const SizedBox(width: 12),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),

                        // ── Precio ────────────────────────────────────────
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 20,
                          ),
                          decoration: BoxDecoration(
                            border: Border(
                              left: BorderSide(
                                color: widget.gold.withOpacity(0.2),
                                width: 1,
                              ),
                            ),
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                '\$',
                                style: TextStyle(
                                  color: widget.gold.withOpacity(0.6),
                                  fontSize: 10,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              ShaderMask(
                                shaderCallback: (rect) => LinearGradient(
                                  colors: [widget.gold, widget.goldLight],
                                  begin: Alignment.topCenter,
                                  end: Alignment.bottomCenter,
                                ).createShader(rect),
                                child: Text(
                                  price,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                    letterSpacing: 1,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Esquinas art deco
                  Positioned(top: -1, left: -1, child: _corner(widget.gold)),
                  Positioned(
                    top: -1,
                    right: -1,
                    child: Transform.scale(scaleX: -1, child: _corner(widget.gold)),
                  ),
                  Positioned(
                    bottom: -1,
                    left: -1,
                    child: Transform.scale(scaleY: -1, child: _corner(widget.gold)),
                  ),
                  Positioned(
                    bottom: -1,
                    right: -1,
                    child: Transform.scale(
                      scaleX: -1,
                      scaleY: -1,
                      child: _corner(widget.gold),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _corner(Color color) {
    return SizedBox(
      width: 10,
      height: 10,
      child: CustomPaint(painter: _OuterCornerPainter(color)),
    );
  }
}

// ── Custom Painters ──────────────────────────────────────────────────────────

class _VintageBgPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFFB8860B).withOpacity(0.035)
      ..strokeWidth = 0.5
      ..style = PaintingStyle.stroke;

    const spacing = 40.0;
    for (double i = -size.height; i < size.width + size.height; i += spacing) {
      canvas.drawLine(Offset(i, 0), Offset(i + size.height, size.height), paint);
    }
    for (double i = 0; i < size.width + size.height + size.height; i += spacing) {
      canvas.drawLine(Offset(i, 0), Offset(i - size.height, size.height), paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _OuterCornerPainter extends CustomPainter {
  final Color color;
  _OuterCornerPainter(this.color);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color.withOpacity(0.5)
      ..strokeWidth = 1.5
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.square;

    canvas.drawLine(Offset.zero, Offset(size.width, 0), paint);
    canvas.drawLine(Offset.zero, Offset(0, size.height), paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}