import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/auth_repository.dart'; // RepositoryProvider için
import 'auth_controller.dart'; // ControllerProvider için
import '../domain/auth_state.dart';

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  // Controller'lar
  final _userController = TextEditingController();
  final _passController = TextEditingController();
  final _captchaController = TextEditingController();

  // State
  String? _captchaBase64;
  bool _isLoadingCaptcha = false;

  @override
  void initState() {
    super.initState();
    // Ekran açılırken Captcha yükle
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _loadCaptcha();
    });
  }

  Future<void> _loadCaptcha() async {
    setState(() => _isLoadingCaptcha = true);

    // Repository'i direkt çağırabiliriz (Sadece veri çekmek için)
    final repo = ref.read(authRepositoryProvider);
    final image = await repo.initLogin();

    if (mounted) {
      setState(() {
        _captchaBase64 = image;
        _isLoadingCaptcha = false;
      });
    }
  }

  Future<void> _handleLogin() async {
    // AuthController üzerinden login işlemini başlat
    await ref.read(authControllerProvider.notifier).login(
          _userController.text,
          _passController.text,
          _captchaController.text,
        );

    // Not: Yönlendirme yapmıyoruz, çünkü main.dart'taki Router
    // authState değiştiği an otomatik olarak bizi Home'a atacak.
  }

  @override
  Widget build(BuildContext context) {
    // Controller'ın durumunu dinle (Hata var mı? Loading mi?)
    final authState = ref.watch(authControllerProvider);
    final isSubmitting = authState.status == AuthStatus.loading;

    // Hata mesajı varsa göster
    ref.listen(authControllerProvider, (previous, next) {
      if (next.errorMessage != null) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(next.errorMessage!)),
        );
        // Hata varsa captcha yenilemek gerekir
        _loadCaptcha();
        _captchaController.clear();
      }
    });

    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              const Icon(Icons.school, size: 80, color: Colors.blue),
              const SizedBox(height: 20),

              TextField(
                controller: _userController,
                decoration: const InputDecoration(
                    labelText: "Öğrenci No", border: OutlineInputBorder()),
              ),
              const SizedBox(height: 16),

              TextField(
                controller: _passController,
                obscureText: true,
                decoration: const InputDecoration(
                    labelText: "Şifre", border: OutlineInputBorder()),
              ),
              const SizedBox(height: 16),

              // Captcha Alanı
              Row(
                children: [
                  IntrinsicWidth(
                    child: Container(
                      height: 50,
                      decoration:
                          BoxDecoration(border: Border.all(color: Colors.grey)),
                      child: _isLoadingCaptcha
                          ? const Center(child: CircularProgressIndicator())
                          : _captchaBase64 != null
                              ? Image.memory(base64Decode(_captchaBase64!),
                                  fit: BoxFit.contain)
                              : const Icon(Icons.error),
                    ),
                  ),
                  IconButton(
                      onPressed: _loadCaptcha, icon: const Icon(Icons.refresh)),
                  Expanded(
                    child: TextField(
                      controller: _captchaController,
                      decoration: const InputDecoration(
                          labelText: "Kod", border: OutlineInputBorder()),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),

              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: isSubmitting ? null : _handleLogin,
                  child: isSubmitting
                      ? const CircularProgressIndicator(color: Colors.white)
                      : const Text("GİRİŞ YAP"),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
