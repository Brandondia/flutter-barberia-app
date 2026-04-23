import 'package:flutter/material.dart';
import 'screens/home_screens.dart';
import 'screens/register_screens.dart';

void main() {
  runApp(const BarberShopApp());
}

class BarberShopApp extends StatelessWidget {
  const BarberShopApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'BarberShop',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: 'Georgia',
        scaffoldBackgroundColor: const Color(0xFF1A0F0A),
      ),
      home: const LoginScreen(),
    );
  }
}

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen>
    with SingleTickerProviderStateMixin {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _obscurePassword = true;
  bool _isLoading = false;
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;
  late Animation<double> _shimmerAnimation;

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
      duration: const Duration(milliseconds: 1400),
    );
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: const Interval(0.0, 0.55, curve: Curves.easeOut),
      ),
    );
    _slideAnimation =
        Tween<Offset>(begin: const Offset(0, 0.25), end: Offset.zero).animate(
          CurvedAnimation(
            parent: _animationController,
            curve: const Interval(0.15, 1.0, curve: Curves.easeOutCubic),
          ),
        );
    _shimmerAnimation = Tween<double>(begin: -1.5, end: 1.5).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: const Interval(0.6, 1.0, curve: Curves.easeInOut),
      ),
    );
    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _handleLogin() async {
    if (_formKey.currentState!.validate()) {
      setState(() => _isLoading = true);
      await Future.delayed(const Duration(seconds: 2));
      setState(() => _isLoading = false);
      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => HomeScreen()),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // ── Fondo con degradado radial profundo ──────────────────────────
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

          // ── Líneas decorativas top (barber pole) ─────────────────────
          Positioned(top: 0, left: 0, right: 0, child: _buildTopDecoration()),

          // ── Contenido principal ───────────────────────────────────────
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 28),
              child: FadeTransition(
                opacity: _fadeAnimation,
                child: SlideTransition(
                  position: _slideAnimation,
                  child: Column(
                    children: [
                      const SizedBox(height: 44),
                      _buildHeader(),
                      const SizedBox(height: 44),
                      _buildFormCard(),
                      const SizedBox(height: 28),
                      _buildRegisterLink(),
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
        // Anillo exterior decorativo
        Container(
          width: 110,
          height: 110,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: _gold.withOpacity(0.2), width: 1),
          ),
          child: Padding(
            padding: const EdgeInsets.all(8),
            child: Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: _gold.withOpacity(0.5), width: 1),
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
                        color: _gold.withOpacity(0.3),
                        blurRadius: 20,
                        spreadRadius: 2,
                      ),
                    ],
                  ),
                  child: const Center(
                    child: Text(
                      '✂',
                      style: TextStyle(fontSize: 36, color: _cream),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),

        const SizedBox(height: 24),

        // Línea superior decorativa del título
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _goldLine(24),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 8),
              child: Text('◆', style: TextStyle(color: _gold, fontSize: 6)),
            ),
            _goldLine(24),
          ],
        ),

        const SizedBox(height: 10),

        // Nombre barbería
        const Text(
          'BARBERSHOP',
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: _cream,
            letterSpacing: 10,
          ),
        ),

        const SizedBox(height: 4),

        // Subtítulo ornamental
        ShaderMask(
          shaderCallback: (rect) => const LinearGradient(
            colors: [_gold, _goldLight, _gold],
          ).createShader(rect),
          child: const Text(
            'FINE GROOMING & STYLE',
            style: TextStyle(
              fontSize: 9,
              color: Colors.white,
              letterSpacing: 5,
              fontWeight: FontWeight.w400,
            ),
          ),
        ),

        const SizedBox(height: 10),

        // Separador dorado más elaborado
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _goldLine(50),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 10),
              child: Text('◆', style: TextStyle(color: _gold, fontSize: 10)),
            ),
            _goldLine(50),
          ],
        ),

        const SizedBox(height: 8),

        const Text(
          'EST. 2024',
          style: TextStyle(fontSize: 10, color: _gold, letterSpacing: 6),
        ),
      ],
    );
  }

  Widget _goldLine(double width) =>
      Container(width: width, height: 1, color: _gold);

  Widget _buildFormCard() {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        // Sombra exterior sutil
        Positioned(
          top: 4,
          left: 4,
          right: -4,
          bottom: -4,
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(4),
              color: _gold.withOpacity(0.08),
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
              BoxShadow(
                color: _gold.withOpacity(0.05),
                blurRadius: 40,
                spreadRadius: 5,
              ),
            ],
          ),
          child: Column(
            children: [
              // ── Esquinas decorativas art deco ─────────────────────────
              Stack(
                children: [
                  // Header de tarjeta
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    decoration: BoxDecoration(
                      border: Border(
                        bottom: BorderSide(color: _gold.withOpacity(0.5), width: 1),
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
                        'INICIAR SESIÓN',
                        style: TextStyle(
                          color: _gold,
                          fontSize: 12,
                          letterSpacing: 6,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                  // Esquina superior izquierda
                  Positioned(
                    top: 8,
                    left: 10,
                    child: _cornerDecoration(),
                  ),
                  // Esquina superior derecha (espejada)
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

              // Formulario
              Padding(
                padding: const EdgeInsets.fromLTRB(28, 32, 28, 28),
                child: Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      _buildTextField(
                        controller: _emailController,
                        label: 'CORREO ELECTRÓNICO',
                        icon: Icons.mail_outline,
                        keyboardType: TextInputType.emailAddress,
                        validator: (v) {
                          if (v == null || v.isEmpty) return 'Ingresa tu correo';
                          if (!v.contains('@')) return 'Correo inválido';
                          return null;
                        },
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
                        validator: (v) {
                          if (v == null || v.isEmpty) return 'Ingresa tu contraseña';
                          if (v.length < 6) return 'Mínimo 6 caracteres';
                          return null;
                        },
                      ),

                      const SizedBox(height: 14),

                      Align(
                        alignment: Alignment.centerRight,
                        child: GestureDetector(
                          onTap: () {},
                          child: Text(
                            '¿Olvidaste tu contraseña?',
                            style: TextStyle(
                              color: _gold.withOpacity(0.75),
                              fontSize: 11,
                              decoration: TextDecoration.underline,
                              decorationColor: _gold.withOpacity(0.4),
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 36),

                      // ── Botón con shimmer ──────────────────────────────
                      SizedBox(
                        width: double.infinity,
                        height: 52,
                        child: AnimatedBuilder(
                          animation: _shimmerAnimation,
                          builder: (context, child) {
                            return ElevatedButton(
                              onPressed: _isLoading ? null : _handleLogin,
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.transparent,
                                disabledBackgroundColor: _gold.withOpacity(0.4),
                                foregroundColor: _darkBrown,
                                padding: EdgeInsets.zero,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(2),
                                ),
                                elevation: 0,
                              ).copyWith(
                                backgroundColor: WidgetStateProperty.all(
                                  Colors.transparent,
                                ),
                              ),
                              child: Ink(
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(2),
                                  gradient: _isLoading
                                      ? LinearGradient(
                                          colors: [
                                            _gold.withOpacity(0.5),
                                            _gold.withOpacity(0.5),
                                          ],
                                        )
                                      : LinearGradient(
                                          begin: Alignment(
                                            _shimmerAnimation.value - 0.5,
                                            0,
                                          ),
                                          end: Alignment(
                                            _shimmerAnimation.value + 0.5,
                                            0,
                                          ),
                                          colors: const [
                                            Color(0xFFB8860B),
                                            Color(0xFFD4A82A),
                                            Color(0xFFE8C255),
                                            Color(0xFFD4A82A),
                                            Color(0xFFB8860B),
                                          ],
                                          stops: const [0.0, 0.3, 0.5, 0.7, 1.0],
                                        ),
                                  boxShadow: [
                                    BoxShadow(
                                      color: _gold.withOpacity(0.35),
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
                                          'ENTRAR',
                                          style: TextStyle(
                                            fontSize: 13,
                                            fontWeight: FontWeight.bold,
                                            letterSpacing: 6,
                                            color: _darkBrown,
                                          ),
                                        ),
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // ── Pie decorativo de la tarjeta ─────────────────────────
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

        // ── Esquinas art deco exteriores ─────────────────────────────────
        Positioned(
          top: -1,
          left: -1,
          child: _outerCorner(),
        ),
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

  Widget _cornerDecoration() {
    return SizedBox(
      width: 16,
      height: 16,
      child: CustomPaint(painter: _CornerPainter(_gold.withOpacity(0.6))),
    );
  }

  Widget _outerCorner() {
    return SizedBox(
      width: 14,
      height: 14,
      child: CustomPaint(painter: _OuterCornerPainter(_gold)),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    TextInputType keyboardType = TextInputType.text,
    bool obscureText = false,
    Widget? suffixIcon,
    String? Function(String?)? validator,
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
          borderSide: BorderSide(color: _lightBrown.withOpacity(0.6), width: 1),
        ),
        focusedBorder: const UnderlineInputBorder(
          borderSide: BorderSide(color: _gold, width: 1.5),
        ),
        errorBorder: const UnderlineInputBorder(
          borderSide: BorderSide(color: _red, width: 1),
        ),
        focusedErrorBorder: const UnderlineInputBorder(
          borderSide: BorderSide(color: _red, width: 1.5),
        ),
        errorStyle: const TextStyle(color: Color(0xFFE57373), fontSize: 11),
        filled: true,
        fillColor: Colors.transparent,
      ),
      validator: validator,
    );
  }

  Widget _buildRegisterLink() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          '¿No tienes cuenta? ',
          style: TextStyle(color: _cream.withOpacity(0.45), fontSize: 13),
        ),
        GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const RegisterScreen()),
            );
          },
          child: ShaderMask(
            shaderCallback: (rect) => const LinearGradient(
              colors: [_gold, _goldLight],
            ).createShader(rect),
            child: const Text(
              'Regístrate',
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
    // Diagonal lines top-left to bottom-right
    for (double i = -size.height; i < size.width + size.height; i += spacing) {
      canvas.drawLine(Offset(i, 0), Offset(i + size.height, size.height), paint);
    }
    // Diagonal lines top-right to bottom-left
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