import 'package:flutter/material.dart';
import 'package:project4/auth/login_page.dart';
import 'package:project4/auth/register_page.dart';

class AuthPage extends StatefulWidget {
  const AuthPage({super.key});

  @override
  State<AuthPage> createState() => _AuthpageState();
}

class _AuthpageState extends State<AuthPage> {
  bool isLogin = true;

  // Warna tema diecast biru & silver metalik
  static const Color darkBg      = Color(0xFF0A0E1A);
  static const Color bluePrimary = Color(0xFF1565C0);
  static const Color blueLight   = Color(0xFF42A5F5);
  static const Color silver      = Color(0xFFB0BEC5);
  static const Color silverLight = Color(0xFFECEFF1);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: darkBg,
      body: Stack(
        children: [
          // Background metalik dengan pattern
          Positioned.fill(
            child: CustomPaint(
              painter: _MetallicBgPainter(),
            ),
          ),

          SafeArea(
            child: Column(
              children: [
                // Header logo diecast
                Padding(
                  padding: const EdgeInsets.only(top: 30, bottom: 10),
                  child: Column(
                    children: [
                      // Ikon mobil diecast
                      Container(
                        width: 80,
                        height: 80,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: RadialGradient(
                            colors: [blueLight, bluePrimary, darkBg],
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: blueLight.withOpacity(0.5),
                              blurRadius: 20,
                              spreadRadius: 2,
                            ),
                          ],
                        ),
                        child: const Icon(
                          Icons.directions_car,
                          size: 44,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 12),
                      // Judul
                      ShaderMask(
                        shaderCallback: (bounds) => const LinearGradient(
                          colors: [silverLight, silver, blueLight],
                        ).createShader(bounds),
                        child: const Text(
                          'DIECAST COLLECTION',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w900,
                            color: Colors.white,
                            letterSpacing: 4,
                          ),
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Premium Scale Models',
                        style: TextStyle(
                          fontSize: 12,
                          color: silver.withOpacity(0.7),
                          letterSpacing: 2,
                        ),
                      ),
                    ],
                  ),
                ),

                // Card form login/register
                Expanded(
                  child: Container(
                    margin: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(24),
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          const Color(0xFF0D1B2E),
                          const Color(0xFF0A1628),
                        ],
                      ),
                      border: Border.all(
                        color: blueLight.withOpacity(0.3),
                        width: 1,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: bluePrimary.withOpacity(0.3),
                          blurRadius: 20,
                          spreadRadius: -5,
                        ),
                      ],
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(24),
                      child: isLogin ? LoginPage() : RegisterPage(),
                    ),
                  ),
                ),

                // Toggle login/register
                Padding(
                  padding: const EdgeInsets.only(bottom: 24),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        isLogin
                            ? "Belum punya akun? "
                            : "Sudah punya akun? ",
                        style: TextStyle(
                          color: silver.withOpacity(0.7),
                          fontSize: 13,
                        ),
                      ),
                      GestureDetector(
                        onTap: () => setState(() => isLogin = !isLogin),
                        child: Text(
                          isLogin ? "Daftar" : "Masuk",
                          style: const TextStyle(
                            color: blueLight,
                            fontSize: 13,
                            fontWeight: FontWeight.bold,
                            decoration: TextDecoration.underline,
                            decorationColor: blueLight,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// Custom painter untuk background metalik
class _MetallicBgPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    // Gradient background
    final bgPaint = Paint()
      ..shader = const LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          Color(0xFF0A0E1A),
          Color(0xFF0D1628),
          Color(0xFF0A0E1A),
        ],
      ).createShader(Rect.fromLTWH(0, 0, size.width, size.height));
    canvas.drawRect(Rect.fromLTWH(0, 0, size.width, size.height), bgPaint);

    // Garis-garis metalik diagonal
    final linePaint = Paint()
      ..color = const Color(0xFF1565C0).withOpacity(0.08)
      ..strokeWidth = 1;
    for (double i = -size.height; i < size.width + size.height; i += 30) {
      canvas.drawLine(Offset(i, 0), Offset(i + size.height, size.height), linePaint);
    }

    // Lingkaran cahaya biru di pojok kiri atas
    final glowPaint = Paint()
      ..shader = RadialGradient(
        colors: [
          const Color(0xFF1565C0).withOpacity(0.15),
          Colors.transparent,
        ],
      ).createShader(Rect.fromCircle(
        center: Offset(0, 0),
        radius: size.width * 0.7,
      ));
    canvas.drawCircle(Offset(0, 0), size.width * 0.7, glowPaint);

    // Lingkaran cahaya biru di pojok kanan bawah
    final glowPaint2 = Paint()
      ..shader = RadialGradient(
        colors: [
          const Color(0xFF42A5F5).withOpacity(0.1),
          Colors.transparent,
        ],
      ).createShader(Rect.fromCircle(
        center: Offset(size.width, size.height),
        radius: size.width * 0.6,
      ));
    canvas.drawCircle(Offset(size.width, size.height), size.width * 0.6, glowPaint2);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}