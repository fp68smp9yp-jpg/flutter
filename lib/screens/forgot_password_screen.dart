import 'package:flutter/material.dart';
import '../controllers/auth_controller.dart';
import '../core/theme/maison_theme.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final _emailController = TextEditingController();
  final _authController = AuthController();

  @override
  void dispose() {
    _emailController.dispose();
    _authController.dispose();
    super.dispose();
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
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.lock_outline),
                        onPressed: () {},
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: TextButton.icon(
                      onPressed: () => Navigator.of(context).pop(),
                      icon: const Icon(Icons.arrow_back, size: 16),
                      label: const Text('Вернуться ко входу'),
                    ),
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'Восстановление доступа',
                    style: TextStyle(
                      fontSize: 13,
                      color: MaisonColors.textSecondary,
                    ),
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    'Забыли пароль?',
                    style: TextStyle(
                      fontSize: 32,
                      fontFamily: 'Georgia',
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Укажите рабочую почту. Мы отправим ссылку для создания нового пароля.',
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
                  const SizedBox(height: 18),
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
                      onPressed: _authController.isLoading
                          ? null
                          : () => _authController.sendResetLink(
                        email: _emailController.text,
                      ),
                      child: _authController.isLoading
                          ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                          : const Text(
                        'Отправить ссылку',
                        style: TextStyle(fontWeight: FontWeight.w600),
                      ),
                    ),
                  ),
                  if (_authController.errorMessage != null) ...[
                    const SizedBox(height: 12),
                    Text(
                      _authController.errorMessage!,
                      style: const TextStyle(color: Colors.red, fontSize: 13),
                    ),
                  ],
                  if (_authController.resetInfoMessage != null) ...[
                    const SizedBox(height: 16),
                    Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: MaisonColors.infoBannerBg,
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        _authController.resetInfoMessage!,
                        style: const TextStyle(
                          fontSize: 13,
                          color: MaisonColors.textSecondary,
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}