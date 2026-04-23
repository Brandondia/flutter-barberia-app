import 'package:flutter/material.dart';

class AppointmentScreen extends StatefulWidget {
  final String serviceName;
  final String servicePrice;

  const AppointmentScreen({
    super.key,
    required this.serviceName,
    required this.servicePrice,
  });

  @override
  State<AppointmentScreen> createState() => _AppointmentScreenState();
}

class _AppointmentScreenState extends State<AppointmentScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _fadeAnim;
  late Animation<Offset> _slideAnim;
  late Animation<double> _scaleAnim;

  bool _confirmed = false;
  bool _isLoading = false;

  // ── Paleta vintage barbería ──────────────────────────────────────────────
  static const Color _cream = Color(0xFFF5E6C8);
  static const Color _gold = Color(0xFFB8860B);
  static const Color _goldLight = Color(0xFFD4A82A);
  static const Color _darkBrown = Color(0xFF1A0F0A);
  static const Color _medBrown = Color(0xFF3D2314);
  static const Color _lightBrown = Color(0xFF6B3A2A);
  static const Color _red = Color(0xFF8B1A1A);
  static const Color _deepBrown = Color(0xFF2A1208);
  static const Color _green = Color(0xFF2E7D4F);

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    );
    _fadeAnim = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _ctrl, curve: const Interval(0.0, 0.6)),
    );
    _slideAnim =
        Tween<Offset>(begin: const Offset(0, 0.2), end: Offset.zero).animate(
          CurvedAnimation(
            parent: _ctrl,
            curve: const Interval(0.1, 1.0, curve: Curves.easeOutCubic),
          ),
        );
    _scaleAnim = Tween<double>(begin: 0.85, end: 1.0).animate(
      CurvedAnimation(
        parent: _ctrl,
        curve: const Interval(0.1, 1.0, curve: Curves.easeOutBack),
      ),
    );
    _ctrl.forward();
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  void _handleConfirm() async {
    setState(() => _isLoading = true);
    await Future.delayed(const Duration(milliseconds: 1200));
    if (mounted) {
      setState(() {
        _isLoading = false;
        _confirmed = true;
      });
      // Reinicia animación para la pantalla de éxito
      _ctrl.reset();
      _ctrl.forward();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _darkBrown,
      body: Stack(
        children: [
          // ── Fondo ───────────────────────────────────────────────────────
          Container(
            decoration: const BoxDecoration(
              gradient: RadialGradient(
                center: Alignment(0, -0.3),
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
          Positioned.fill(child: CustomPaint(painter: _VintageBgPainter())),

          // ── Contenido ────────────────────────────────────────────────────
          SafeArea(
            child: Column(
              children: [
                _buildTopBar(),
                _buildAppBar(context),
                Expanded(
                  child: _confirmed
                      ? _buildSuccess()
                      : _buildConfirmation(),
                ),
                _buildFooter(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ── Barra superior barber pole ────────────────────────────────────────────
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

  // ── AppBar personalizado ──────────────────────────────────────────────────
  Widget _buildAppBar(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(8, 12, 16, 0),
      child: Row(
        children: [
          IconButton(
            icon: const Icon(Icons.arrow_back_ios, color: _gold, size: 18),
            onPressed: () => Navigator.pop(context),
          ),
          const Expanded(
            child: Text(
              'AGENDAR CITA',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: _gold,
                fontSize: 12,
                letterSpacing: 6,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(width: 48),
        ],
      ),
    );
  }

  // ── Vista de confirmación ─────────────────────────────────────────────────
  Widget _buildConfirmation() {
    return FadeTransition(
      opacity: _fadeAnim,
      child: SlideTransition(
        position: _slideAnim,
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(28, 32, 28, 0),
          child: Column(
            children: [
              // Ícono de tijera en círculo
              ScaleTransition(
                scale: _scaleAnim,
                child: Container(
                  width: 100,
                  height: 100,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: _gold.withOpacity(0.2), width: 1),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(8),
                    child: Container(
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: _gold, width: 1.5),
                        gradient: const RadialGradient(
                          colors: [Color(0xFF4A2818), Color(0xFF1A0F0A)],
                          center: Alignment(-0.3, -0.3),
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: _gold.withOpacity(0.25),
                            blurRadius: 20,
                            spreadRadius: 2,
                          ),
                        ],
                      ),
                      child: const Center(
                        child: Text('✂', style: TextStyle(fontSize: 36, color: _cream)),
                      ),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 28),

              ShaderMask(
                shaderCallback: (rect) => const LinearGradient(
                  colors: [_gold, _goldLight, _gold],
                ).createShader(rect),
                child: const Text(
                  'RESUMEN DE CITA',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    letterSpacing: 6,
                  ),
                ),
              ),

              const SizedBox(height: 10),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(width: 40, height: 1, color: _gold),
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 10),
                    child: Text('◆', style: TextStyle(color: _gold, fontSize: 8)),
                  ),
                  Container(width: 40, height: 1, color: _gold),
                ],
              ),

              const SizedBox(height: 32),

              // ── Tarjeta de resumen ───────────────────────────────────────
              Stack(
                clipBehavior: Clip.none,
                children: [
                  Positioned(
                    top: 3, left: 3, right: -3, bottom: -3,
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(3),
                        color: _gold.withOpacity(0.07),
                      ),
                    ),
                  ),
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(3),
                      color: _medBrown,
                      border: Border.all(color: _gold.withOpacity(0.45), width: 1),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.5),
                          blurRadius: 20,
                          offset: const Offset(0, 8),
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        // Header
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          decoration: BoxDecoration(
                            border: Border(
                              bottom: BorderSide(color: _gold.withOpacity(0.4), width: 1),
                            ),
                            gradient: LinearGradient(
                              colors: [
                                _deepBrown.withOpacity(0.6),
                                _medBrown,
                                _deepBrown.withOpacity(0.6),
                              ],
                            ),
                          ),
                          child: const Center(
                            child: Text(
                              'DETALLE DEL SERVICIO',
                              style: TextStyle(
                                color: _gold,
                                fontSize: 10,
                                letterSpacing: 5,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),

                        // Contenido
                        Padding(
                          padding: const EdgeInsets.all(24),
                          child: Column(
                            children: [
                              _summaryRow(
                                icon: Icons.content_cut,
                                label: 'SERVICIO',
                                value: widget.serviceName.toUpperCase(),
                              ),
                              const SizedBox(height: 16),
                              Divider(color: _lightBrown.withOpacity(0.3), height: 1),
                              const SizedBox(height: 16),
                              _summaryRow(
                                icon: Icons.attach_money,
                                label: 'PRECIO',
                                value: '\$${widget.servicePrice}',
                                valueColor: _goldLight,
                              ),
                              const SizedBox(height: 16),
                              Divider(color: _lightBrown.withOpacity(0.3), height: 1),
                              const SizedBox(height: 16),
                              _summaryRow(
                                icon: Icons.info_outline,
                                label: 'ESTADO',
                                value: 'Pendiente de confirmación',
                                valueColor: _cream.withOpacity(0.5),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  Positioned(top: -1, left: -1, child: _outerCorner()),
                  Positioned(top: -1, right: -1, child: Transform.scale(scaleX: -1, child: _outerCorner())),
                  Positioned(bottom: -1, left: -1, child: Transform.scale(scaleY: -1, child: _outerCorner())),
                  Positioned(bottom: -1, right: -1, child: Transform.scale(scaleX: -1, scaleY: -1, child: _outerCorner())),
                ],
              ),

              const SizedBox(height: 36),

              // ── Botón confirmar ──────────────────────────────────────────
              SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton(
                  onPressed: _isLoading ? null : _handleConfirm,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.transparent,
                    disabledBackgroundColor: _gold.withOpacity(0.4),
                    padding: EdgeInsets.zero,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(2),
                    ),
                    elevation: 0,
                  ),
                  child: Ink(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(2),
                      gradient: _isLoading
                          ? LinearGradient(colors: [_gold.withOpacity(0.5), _gold.withOpacity(0.5)])
                          : const LinearGradient(
                              colors: [Color(0xFFB8860B), Color(0xFFD4A82A), Color(0xFFB8860B)],
                            ),
                      boxShadow: [
                        BoxShadow(
                          color: _gold.withOpacity(0.3),
                          blurRadius: 12,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Container(
                      alignment: Alignment.center,
                      child: _isLoading
                          ? const SizedBox(
                              width: 22,
                              height: 22,
                              child: CircularProgressIndicator(
                                strokeWidth: 2.5,
                                color: _darkBrown,
                              ),
                            )
                          : const Text(
                              'APARTAR CITA',
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.bold,
                                letterSpacing: 5,
                                color: _darkBrown,
                              ),
                            ),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }

  // ── Vista de éxito ────────────────────────────────────────────────────────
  Widget _buildSuccess() {
    return FadeTransition(
      opacity: _fadeAnim,
      child: SlideTransition(
        position: _slideAnim,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 28),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Ícono de check animado
              ScaleTransition(
                scale: _scaleAnim,
                child: Container(
                  width: 110,
                  height: 110,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: _green.withOpacity(0.3), width: 1),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(8),
                    child: Container(
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: _green, width: 1.5),
                        gradient: RadialGradient(
                          colors: [
                            _green.withOpacity(0.2),
                            _darkBrown,
                          ],
                          center: Alignment(-0.3, -0.3),
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: _green.withOpacity(0.2),
                            blurRadius: 24,
                            spreadRadius: 3,
                          ),
                        ],
                      ),
                      child: const Center(
                        child: Icon(
                          Icons.check,
                          color: Color(0xFF4CAF82),
                          size: 42,
                        ),
                      ),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 32),

              ShaderMask(
                shaderCallback: (rect) => const LinearGradient(
                  colors: [_gold, _goldLight, _gold],
                ).createShader(rect),
                child: const Text(
                  '¡CITA APARTADA!',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    letterSpacing: 6,
                  ),
                ),
              ),

              const SizedBox(height: 12),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(width: 40, height: 1, color: _gold),
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 10),
                    child: Text('◆', style: TextStyle(color: _gold, fontSize: 8)),
                  ),
                  Container(width: 40, height: 1, color: _gold),
                ],
              ),

              const SizedBox(height: 20),

              Text(
                'Tu cita para ${widget.serviceName} ha sido\napartada exitosamente.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: _cream.withOpacity(0.55),
                  fontSize: 13,
                  height: 1.7,
                  letterSpacing: 0.5,
                ),
              ),

              const SizedBox(height: 48),

              // Botón volver
              SizedBox(
                width: double.infinity,
                height: 52,
                child: OutlinedButton(
                  onPressed: () => Navigator.popUntil(context, (r) => r.isFirst),
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: _gold, width: 1),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(2),
                    ),
                    foregroundColor: _gold,
                  ),
                  child: const Text(
                    'VOLVER AL INICIO',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 5,
                      color: _gold,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ── Helpers ───────────────────────────────────────────────────────────────

  Widget _summaryRow({
    required IconData icon,
    required String label,
    required String value,
    Color? valueColor,
  }) {
    return Row(
      children: [
        Icon(icon, color: _gold.withOpacity(0.5), size: 16),
        const SizedBox(width: 12),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: TextStyle(
                color: _cream.withOpacity(0.35),
                fontSize: 9,
                letterSpacing: 2.5,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              value,
              style: TextStyle(
                color: valueColor ?? _cream,
                fontSize: 13,
                fontWeight: FontWeight.bold,
                letterSpacing: 1,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _outerCorner() {
    return SizedBox(
      width: 12,
      height: 12,
      child: CustomPaint(painter: _OuterCornerPainter(_gold)),
    );
  }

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
              style: TextStyle(color: Color(0xFF4A2818), fontSize: 9, letterSpacing: 4),
            ),
          ),
          Container(width: 50, height: 1, color: _lightBrown.withOpacity(0.4)),
        ],
      ),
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