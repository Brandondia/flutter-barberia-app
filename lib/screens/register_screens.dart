import 'package:flutter/material.dart';
import '../service/api_service.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen>
    with SingleTickerProviderStateMixin {
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _obscurePassword = true;

  final ApiService apiService = ApiService();
  bool isLoading = false;

  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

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
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1100),
    );
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: const Interval(0.0, 0.6, curve: Curves.easeOut),
      ),
    );
    _slideAnimation =
        Tween<Offset>(begin: const Offset(0, 0.2), end: Offset.zero).animate(
          CurvedAnimation(
            parent: _animationController,
            curve: const Interval(0.2, 1.0, curve: Curves.easeOutCubic),
          ),
        );
    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void register() async {
    setState(() => isLoading = true);

    try {
      await apiService.registerUser(
        _nameController.text,
        _emailController.text,
        _passwordController.text,
      );

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: const Text(
              'Registro exitoso',
              style: TextStyle(color: _cream, letterSpacing: 1),
            ),
            backgroundColor: _medBrown,
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(2),
              side: const BorderSide(color: _gold, width: 1),
            ),
          ),
        );
        Navigator.pop(context);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: const Text(
              'Error al registrar',
              style: TextStyle(color: Color(0xFFE57373), letterSpacing: 1),
            ),
            backgroundColor: _medBrown,
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(2),
              side: const BorderSide(color: _red, width: 1),
            ),
          ),
        );
      }
    }

    if (mounted) setState(() => isLoading = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // ── Fondo con degradado radial ────────────────────────────────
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

          // ── Patrón de fondo decorativo ────────────────────────────────
          Positioned.fill(child: CustomPaint(painter: _VintageBgPainter())),

          // ── Líneas decorativas top ────────────────────────────────────
          Positioned(top: 0, left: 0, right: 0, child: _buildTopDecoration()),

          // ── Contenido ─────────────────────────────────────────────────
          SafeArea(
            child: Column(
              children: [
                // ── AppBar personalizado ──────────────────────────────
                Padding(
                  padding: const EdgeInsets.fromLTRB(8, 8, 16, 0),
                  child: Row(
                    children: [
                      IconButton(
                        icon: const Icon(
                          Icons.arrow_back_ios,
                          color: _gold,
                          size: 18,
                        ),
                        onPressed: () => Navigator.pop(context),
                      ),
                      const Expanded(
                        child: Text(
                          'NUEVA CUENTA',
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
                ),

                // ── Cuerpo scrollable ─────────────────────────────────
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(horizontal: 28),
                    child: FadeTransition(
                      opacity: _fadeAnimation,
                      child: SlideTransition(
                        position: _slideAnimation,
                        child: Column(
                          children: [
                            const SizedBox(height: 28),
                            _buildHeader(),
                            const SizedBox(height: 36),
                            _buildFormCard(),
                            const SizedBox(height: 28),
                            _buildLoginLink(),
                            const SizedBox(height: 32),
                            _buildBottomDecoration(),
                            const SizedBox(height: 24),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ── Widgets auxiliares ───────────────────────────────────────────────────

  Widget _buildTopDecoration() {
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

  Widget _buildHeader() {
    return Column(
      children: [
        // Ícono de peine/navaja
        Container(
          width: 80,
          height: 80,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: _gold.withOpacity(0.2), width: 1),
          ),
          child: Padding(
            padding: const EdgeInsets.all(6),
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
                    blurRadius: 16,
                    spreadRadius: 2,
                  ),
                ],
              ),
              child: const Center(
                child: Text('✦', style: TextStyle(fontSize: 28, color: _gold)),
              ),
            ),
          ),
        ),

        const SizedBox(height: 18),

        ShaderMask(
          shaderCallback: (rect) => const LinearGradient(
            colors: [_gold, _goldLight, _gold],
          ).createShader(rect),
          child: const Text(
            'ÚNETE AL CLUB',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.white,
              letterSpacing: 6,
            ),
          ),
        ),

        const SizedBox(height: 6),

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

        const SizedBox(height: 8),

        Text(
          'Crea tu cuenta y agenda tu próxima visita',
          style: TextStyle(
            fontSize: 11,
            color: _cream.withOpacity(0.45),
            letterSpacing: 1,
          ),
        ),
      ],
    );
  }

  Widget _buildFormCard() {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        // Sombra exterior
        Positioned(
          top: 4,
          left: 4,
          right: -4,
          bottom: -4,
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(4),
              color: _gold.withOpacity(0.07),
            ),
          ),
        ),

        // Tarjeta principal
        Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(4),
            color: _medBrown,
            border: Border.all(color: _gold.withOpacity(0.5), width: 1),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.6),
                blurRadius: 28,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: Column(
            children: [
              // Header de la tarjeta
              Stack(
                children: [
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    decoration: BoxDecoration(
                      border: Border(
                        bottom: BorderSide(
                          color: _gold.withOpacity(0.5),
                          width: 1,
                        ),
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
                        'DATOS DE REGISTRO',
                        style: TextStyle(
                          color: _gold,
                          fontSize: 11,
                          letterSpacing: 5,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    top: 8,
                    left: 10,
                    child: _cornerDecoration(),
                  ),
                  Positioned(
                    top: 8,
                    right: 10,
                    child: Transform.scale(
                      scaleX: -1,
                      child: _cornerDecoration(),
                    ),
                  ),
                ],
              ),

              // Campos del formulario
              Padding(
                padding: const EdgeInsets.fromLTRB(28, 32, 28, 28),
                child: Column(
                  children: [
                    _buildTextField(
                      controller: _nameController,
                      label: 'NOMBRE COMPLETO',
                      icon: Icons.person_outline,
                      keyboardType: TextInputType.name,
                    ),

                    const SizedBox(height: 24),

                    _buildTextField(
                      controller: _emailController,
                      label: 'CORREO ELECTRÓNICO',
                      icon: Icons.mail_outline,
                      keyboardType: TextInputType.emailAddress,
                    ),

                    const SizedBox(height: 24),

                    _buildTextField(
                      controller: _passwordController,
                      label: 'CONTRASEÑA',
                      icon: Icons.lock_outline,
                      obscureText: _obscurePassword,
                      suffixIcon: IconButton(
                        icon: Icon(
                          _obscurePassword
                              ? Icons.visibility_outlined
                              : Icons.visibility_off_outlined,
                          color: _cream.withOpacity(0.4),
                          size: 19,
                        ),
                        onPressed: () =>
                            setState(() => _obscurePassword = !_obscurePassword),
                      ),
                    ),

                    const SizedBox(height: 36),

                    // ── Botón de registro ──────────────────────────────
                    SizedBox(
                      width: double.infinity,
                      height: 52,
                      child: ElevatedButton(
                        onPressed: isLoading ? null : register,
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
                            gradient: isLoading
                                ? LinearGradient(
                                    colors: [
                                      _gold.withOpacity(0.5),
                                      _gold.withOpacity(0.5),
                                    ],
                                  )
                                : const LinearGradient(
                                    colors: [
                                      Color(0xFFB8860B),
                                      Color(0xFFD4A82A),
                                      Color(0xFFB8860B),
                                    ],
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
                            child: isLoading
                                ? const SizedBox(
                                    width: 22,
                                    height: 22,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2.5,
                                      color: _darkBrown,
                                    ),
                                  )
                                : const Text(
                                    'CREAR CUENTA',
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
                  ],
                ),
              ),

              // Pie decorativo
              Container(
                padding: const EdgeInsets.symmetric(vertical: 12),
                decoration: BoxDecoration(
                  border: Border(
                    top: BorderSide(color: _gold.withOpacity(0.3), width: 1),
                  ),
                  color: _deepBrown.withOpacity(0.5),
                  borderRadius: const BorderRadius.only(
                    bottomLeft: Radius.circular(4),
                    bottomRight: Radius.circular(4),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(width: 20, height: 1, color: _lightBrown),
                    const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 8),
                      child: Text(
                        '◆',
                        style: TextStyle(color: _lightBrown, fontSize: 6),
                      ),
                    ),
                    Container(width: 20, height: 1, color: _lightBrown),
                  ],
                ),
              ),
            ],
          ),
        ),

        // Esquinas art deco exteriores
        Positioned(top: -1, left: -1, child: _outerCorner()),
        Positioned(
          top: -1,
          right: -1,
          child: Transform.scale(scaleX: -1, child: _outerCorner()),
        ),
        Positioned(
          bottom: -1,
          left: -1,
          child: Transform.scale(scaleY: -1, child: _outerCorner()),
        ),
        Positioned(
          bottom: -1,
          right: -1,
          child: Transform.scale(scaleX: -1, scaleY: -1, child: _outerCorner()),
        ),
      ],
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    TextInputType keyboardType = TextInputType.text,
    bool obscureText = false,
    Widget? suffixIcon,
  }) {
    return TextFormField(
      controller: controller,
      obscureText: obscureText,
      keyboardType: keyboardType,
      style: const TextStyle(color: _cream, fontSize: 14),
      cursorColor: _gold,
      decoration: InputDecoration(
        labelText: label,
        labelStyle: TextStyle(
          color: _cream.withOpacity(0.38),
          fontSize: 10,
          letterSpacing: 2.5,
        ),
        prefixIcon: Icon(icon, color: _gold.withOpacity(0.65), size: 19),
        suffixIcon: suffixIcon,
        enabledBorder: UnderlineInputBorder(
          borderSide: BorderSide(
            color: _lightBrown.withOpacity(0.6),
            width: 1,
          ),
        ),
        focusedBorder: const UnderlineInputBorder(
          borderSide: BorderSide(color: _gold, width: 1.5),
        ),
        filled: true,
        fillColor: Colors.transparent,
      ),
    );
  }

  Widget _buildLoginLink() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          '¿Ya tienes cuenta? ',
          style: TextStyle(color: _cream.withOpacity(0.45), fontSize: 13),
        ),
        GestureDetector(
          onTap: () => Navigator.pop(context),
          child: ShaderMask(
            shaderCallback: (rect) => const LinearGradient(
              colors: [_gold, _goldLight],
            ).createShader(rect),
            child: const Text(
              'Inicia sesión',
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.bold,
                color: Colors.white,
                decoration: TextDecoration.underline,
                decorationColor: _gold,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildBottomDecoration() {
    return Row(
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
    );
  }

  Widget _cornerDecoration() {
    return SizedBox(
      width: 16,
      height: 16,
      child: CustomPaint(
        painter: _CornerPainter(_gold.withOpacity(0.6)),
      ),
    );
  }

  Widget _outerCorner() {
    return SizedBox(
      width: 14,
      height: 14,
      child: CustomPaint(painter: _OuterCornerPainter(_gold)),
    );
  }
}

// ── Custom Painters ──────────────────────────────────────────────────────────

class _VintageBgPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFFB8860B).withOpacity(0.04)
      ..strokeWidth = 0.5
      ..style = PaintingStyle.stroke;

    const spacing = 40.0;
    for (double i = -size.height; i < size.width + size.height; i += spacing) {
      canvas.drawLine(Offset(i, 0), Offset(i + size.height, size.height), paint);
    }
    for (double i = 0; i < size.width + size.height + size.height; i += spacing) {
      canvas.drawLine(
        Offset(i, 0),
        Offset(i - size.height, size.height),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _CornerPainter extends CustomPainter {
  final Color color;
  _CornerPainter(this.color);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 1.0
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.square;

    canvas.drawLine(Offset.zero, Offset(size.width, 0), paint);
    canvas.drawLine(Offset.zero, Offset(0, size.height), paint);
    canvas.drawLine(const Offset(4, 4), const Offset(8, 4), paint);
    canvas.drawLine(const Offset(4, 4), const Offset(4, 8), paint);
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
      ..color = color
      ..strokeWidth = 1.5
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.square;

    canvas.drawLine(Offset.zero, Offset(size.width, 0), paint);
    canvas.drawLine(Offset.zero, Offset(0, size.height), paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}