import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:project4/pages/home_page.dart';
import 'package:fluttertoast/fluttertoast.dart';

class RegisterPage extends StatefulWidget {
  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController = TextEditingController();
  bool _isLoading = false;
  bool _obscureText = true;
  bool _obscureConfirmText = true;

  // Warna tema diecast
  static const Color bluePrimary = Color(0xFF1565C0);
  static const Color blueLight   = Color(0xFF42A5F5);
  static const Color silver      = Color(0xFFB0BEC5);
  static const Color silverLight = Color(0xFFECEFF1);
  static const Color darkCard    = Color(0xFF0D1B2E);

  InputDecoration _inputDecoration(String label, IconData icon, {Widget? suffix}) {
    return InputDecoration(
      labelText: label,
      labelStyle: TextStyle(color: silver.withOpacity(0.8), fontSize: 13),
      prefixIcon: Icon(icon, color: blueLight, size: 20),
      suffixIcon: suffix,
      filled: true,
      fillColor: const Color(0xFF0A1628),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: bluePrimary.withOpacity(0.4), width: 1),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: blueLight, width: 1.5),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Colors.redAccent, width: 1),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Colors.redAccent, width: 1.5),
      ),
      errorStyle: const TextStyle(color: Colors.redAccent, fontSize: 11),
    );
  }

  Future<void> _register() async {
    if (_formKey.currentState!.validate()) {
      setState(() => _isLoading = true);
      try {
        UserCredential userCredential =
            await _auth.createUserWithEmailAndPassword(
          email: _emailController.text.trim(),
          password: _passwordController.text.trim(),
        );
        if (userCredential.user != null) {
          await userCredential.user!.updateDisplayName(_nameController.text.trim());
          await userCredential.user!.reload();
          Fluttertoast.showToast(
            msg: '🚗 Akun berhasil dibuat!',
            backgroundColor: bluePrimary,
            textColor: Colors.white,
          );
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => HomePage()),
          );
        }
      } on FirebaseAuthException catch (e) {
        String message = '';
        if (e.code == 'email-already-in-use') {
          message = 'Email sudah terdaftar';
        } else if (e.code == 'weak-password') {
          message = 'Password terlalu lemah';
        } else if (e.code == 'invalid-email') {
          message = 'Format email tidak valid';
        } else {
          message = 'Registrasi gagal';
        }
        Fluttertoast.showToast(
          msg: message,
          backgroundColor: Colors.redAccent,
          textColor: Colors.white,
          toastLength: Toast.LENGTH_LONG,
        );
      } finally {
        if (mounted) setState(() => _isLoading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: darkCard,
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Center(
                child: Column(
                  children: [
                    Container(
                      width: 50,
                      height: 3,
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [blueLight, bluePrimary],
                        ),
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                    const SizedBox(height: 16),
                    ShaderMask(
                      shaderCallback: (bounds) => const LinearGradient(
                        colors: [silverLight, blueLight],
                      ).createShader(bounds),
                      child: const Text(
                        'DAFTAR KOLEKSI',
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.w900,
                          color: Colors.white,
                          letterSpacing: 3,
                        ),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Buat akun koleksi diecast kamu',
                      style: TextStyle(
                        fontSize: 12,
                        color: silver.withOpacity(0.6),
                        letterSpacing: 1,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              // Field Nama
              Text('NAMA LENGKAP', style: TextStyle(color: silver.withOpacity(0.5), fontSize: 10, letterSpacing: 2)),
              const SizedBox(height: 6),
              TextFormField(
                controller: _nameController,
                style: const TextStyle(color: silverLight, fontSize: 14),
                decoration: _inputDecoration('Masukkan nama lengkap', Icons.person_outline),
                validator: (value) {
                  if (value == null || value.isEmpty) return 'Nama wajib diisi';
                  if (value.length < 3) return 'Nama minimal 3 karakter';
                  return null;
                },
              ),

              const SizedBox(height: 14),

              // Field Email
              Text('EMAIL', style: TextStyle(color: silver.withOpacity(0.5), fontSize: 10, letterSpacing: 2)),
              const SizedBox(height: 6),
              TextFormField(
                controller: _emailController,
                style: const TextStyle(color: silverLight, fontSize: 14),
                decoration: _inputDecoration('Masukkan email', Icons.email_outlined),
                keyboardType: TextInputType.emailAddress,
                validator: (value) {
                  if (value == null || value.isEmpty) return 'Email wajib diisi';
                  if (!value.contains('@') || !value.contains('.')) return 'Format email tidak valid';
                  return null;
                },
              ),

              const SizedBox(height: 14),

              // Field Password
              Text('PASSWORD', style: TextStyle(color: silver.withOpacity(0.5), fontSize: 10, letterSpacing: 2)),
              const SizedBox(height: 6),
              TextFormField(
                controller: _passwordController,
                obscureText: _obscureText,
                style: const TextStyle(color: silverLight, fontSize: 14),
                decoration: _inputDecoration(
                  'Masukkan password',
                  Icons.lock_outline,
                  suffix: IconButton(
                    icon: Icon(
                      _obscureText ? Icons.visibility_outlined : Icons.visibility_off_outlined,
                      color: silver.withOpacity(0.6),
                      size: 20,
                    ),
                    onPressed: () => setState(() => _obscureText = !_obscureText),
                  ),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) return 'Password wajib diisi';
                  if (value.length < 6) return 'Password minimal 6 karakter';
                  return null;
                },
              ),

              const SizedBox(height: 14),

              // Field Konfirmasi Password
              Text('KONFIRMASI PASSWORD', style: TextStyle(color: silver.withOpacity(0.5), fontSize: 10, letterSpacing: 2)),
              const SizedBox(height: 6),
              TextFormField(
                controller: _confirmPasswordController,
                obscureText: _obscureConfirmText,
                style: const TextStyle(color: silverLight, fontSize: 14),
                decoration: _inputDecoration(
                  'Ulangi password',
                  Icons.lock_outline,
                  suffix: IconButton(
                    icon: Icon(
                      _obscureConfirmText ? Icons.visibility_outlined : Icons.visibility_off_outlined,
                      color: silver.withOpacity(0.6),
                      size: 20,
                    ),
                    onPressed: () => setState(() => _obscureConfirmText = !_obscureConfirmText),
                  ),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) return 'Konfirmasi password wajib diisi';
                  if (value != _passwordController.text) return 'Password tidak cocok';
                  return null;
                },
              ),

              const SizedBox(height: 26),

              // Tombol Register
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: _isLoading ? null : _register,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.transparent,
                    shadowColor: Colors.transparent,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    padding: EdgeInsets.zero,
                  ),
                  child: Ink(
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [blueLight, bluePrimary],
                      ),
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(
                          color: blueLight.withOpacity(0.4),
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
                                color: Colors.white,
                                strokeWidth: 2,
                              ),
                            )
                          : Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: const [
                                Icon(Icons.app_registration, color: Colors.white, size: 18),
                                SizedBox(width: 8),
                                Text(
                                  'DAFTAR SEKARANG',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 14,
                                    fontWeight: FontWeight.w800,
                                    letterSpacing: 2,
                                  ),
                                ),
                              ],
                            ),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }
}