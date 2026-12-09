import 'package:flutter/material.dart';
import '../controllers/auth_controller.dart';
import '../core/theme/maison_theme.dart';
import 'forgot_password_screen.dart';
import 'owner_main_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _authController = AuthController();
  bool _rememberMe = true;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _authController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final ok = await _authController.login(
      email: _emailController.text,
      password: _passwordController.text,
      rememberMe: _rememberMe,
    );
    if (!mounted) return;
    if (ok) {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(
          builder: (_) => OwnerMainScreen(initialUser: _authController.currentUser),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: AnimatedBuilder(
          animation: _authController,
          builder: (context, _) {
            return SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'MAISON',
                        style: TextStyle(
                          fontSize: 22,
                          letterSpacing: 1.5,
                          fontFamily: 'Georgia',
                          color: MaisonColors.textPrimary,
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.lock_outline),
                        onPressed: () {},
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  const Text(
                    'Добро пожаловать в команду',
                    style: TextStyle(
                      fontSize: 13,
                      color: MaisonColors.textSecondary,
                    ),
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    'Вход в систему',
                    style: TextStyle(
                      fontSize: 32,
                      fontFamily: 'Georgia',
                      color: MaisonColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    'Войдите в рабочее пространство MAISON.',
                    style: TextStyle(
                      fontSize: 14,
                      color: MaisonColors.textSecondary,
                    ),
                  ),
                  const SizedBox(height: 24),
                  const Text(
                    'Рабочая почта',
                    style: TextStyle(fontSize: 13, fontWeight: FontWeight.w500),
                  ),
                  const SizedBox(height: 8),
                  TextField(
                    controller: _emailController,
                    keyboardType: TextInputType.emailAddress,
                    decoration: const InputDecoration(
                      hintText: 'name@maison.example',
                      filled: true,
                      fillColor: MaisonColors.fieldFill,
                      border: OutlineInputBorder(borderRadius: BorderRadius.zero),
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Пароль',
                    style: TextStyle(fontSize: 13, fontWeight: FontWeight.w500),
                  ),
                  const SizedBox(height: 8),
                  TextField(
                    controller: _passwordController,
                    obscureText: true,
                    decoration: const InputDecoration(
                      hintText: '••••••••••••',
                      filled: true,
                      fillColor: MaisonColors.fieldFill,
                      border: OutlineInputBorder(borderRadius: BorderRadius.zero),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Checkbox(
                            value: _rememberMe,
                            activeColor: MaisonColors.oliveGreen,
                            onChanged: (v) {
                              setState(() => _rememberMe = v ?? false);
                            },
                          ),
                          const Text(
                            'Запомнить меня',
                            style: TextStyle(
                              fontSize: 13,
                              color: MaisonColors.textSecondary,
                            ),
                          ),
                        ],
                      ),
                      TextButton(
                        onPressed: () {
                          Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (_) => const ForgotPasswordScreen(),
                            ),
                          );
                        },
                        child: const Text(
                          'Забыли пароль?',
                          style: TextStyle(
                            fontSize: 13,
                            color: MaisonColors.textSecondary,
                          ),
                        ),
                      ),
                    ],
                  ),
                  if (_authController.errorMessage != null) ...[
                    const SizedBox(height: 8),
                    Text(
                      _authController.errorMessage!,
                      style: const TextStyle(color: Colors.red, fontSize: 13),
                    ),
                  ],
                  const SizedBox(height: 16),
                  SizedBox(
                    height: 48,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: MaisonColors.goldAccent,
                        foregroundColor: MaisonColors.textPrimary,
                        shape: const RoundedRectangleBorder(
                          borderRadius: BorderRadius.zero,
                        ),
                      ),
                      onPressed: _authController.isLoading ? null : _submit,
                      child: _authController.isLoading
                          ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                          : const Text(
                        'Войти в систему',
                        style: TextStyle(fontWeight: FontWeight.w600),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: MaisonColors.infoBannerBg,
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: const Row(
                      children: [
                        Icon(
                          Icons.info_outline,
                          size: 18,
                          color: MaisonColors.textSecondary,
                        ),
                        SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            'Доступ выдаётся администратором. Ваши разделы определяются ролью сотрудника.',
                            style: TextStyle(
                              fontSize: 13,
                              color: MaisonColors.textSecondary,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}