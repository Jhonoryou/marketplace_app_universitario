import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../widgets/custom_input.dart';
import '../widgets/custom_button.dart';
import 'main_wrapper.dart';
import 'registro_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  String rol = 'estudiante';

  void navegarDashboard() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const MainWrapper()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.slate950,
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.network(
              'https://images.unsplash.com/photo-1555939594-58d7cb561ad1?q=80&w=1000',
              fit: BoxFit.cover,
            ),
          ),
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    AppColors.slate950.withValues(alpha: 0.4),
                    AppColors.slate950.withValues(alpha: 0.95),
                    AppColors.slate950,
                  ],
                  stops: const [0.0, 0.5, 1.0],
                ),
              ),
            ),
          ),
          SafeArea(
            child: Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                  CircleAvatar(
                    radius: 48,
                    backgroundColor: AppColors.white,
                    child: Icon(
                      Icons.school_rounded, // Approximate icon for graduation cap
                      color: AppColors.primaryRed,
                      size: 56,
                    ),
                  ),
                  const SizedBox(height: 24),
                  const Text(
                    'MARKETPLACE',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: AppColors.white,
                      fontSize: 32,
                      fontWeight: FontWeight.w900,
                      letterSpacing: -1,
                    ),
                  ),
                  const Text(
                    'UNIVERSITARIO',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: AppColors.primaryRed,
                      fontSize: 32,
                      fontWeight: FontWeight.w900,
                      letterSpacing: -1,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'PUESTOS ACTIVOS A 2KM',
                    style: const TextStyle(
                      color: AppColors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 2.0,
                    ),
                  ),
                  const SizedBox(height: 48),
                  _buildRoleSelector(),
                  const SizedBox(height: 32),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      'CREDENCIALES',
                      style: TextStyle(
                        color: AppColors.primaryRed.withValues(alpha: 0.8),
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1.0,
                        fontSize: 12,
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  CustomInput(
                    label: '',
                    placeholder: 'Código UTP o Correo',
                  ),
                  const SizedBox(height: 16),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      'CONTRASEÑA',
                      style: TextStyle(
                        color: AppColors.primaryRed.withValues(alpha: 0.8),
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1.0,
                        fontSize: 12,
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  const CustomInput(
                    label: '',
                    placeholder: '••••••••',
                    isPassword: true,
                  ),
                  const SizedBox(height: 24),
                  SizedBox(
                    width: double.infinity,
                    child: CustomButton(
                      text: 'INGRESAR',
                      backgroundColor: AppColors.primaryRed,
                      textColor: AppColors.white,
                      onPressed: navegarDashboard,
                    ),
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    width: double.infinity,
                    child: CustomButton(
                      text: 'Continúa con Google',
                      backgroundColor: AppColors.white,
                      textColor: AppColors.black,
                      onPressed: () {},
                      icon: Icon(Icons.g_mobiledata_rounded, color: AppColors.black),
                    ),
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    width: double.infinity,
                    child: CustomButton(
                      text: 'Continúa con tu celular',
                      backgroundColor: AppColors.successGreen,
                      textColor: AppColors.white,
                      onPressed: () {},
                      icon: Icon(Icons.phone_android_rounded, color: AppColors.white),
                    ),
                  ),
                  const SizedBox(height: 32),
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const RegistroScreen(),
                        ),
                      );
                    },
                    child: RichText(
                      textAlign: TextAlign.center,
                      text: const TextSpan(
                        text: '¿No tienes cuenta?\n',
                        style: TextStyle(
                          color: AppColors.slate200,
                          fontSize: 13,
                        ),
                        children: [
                          TextSpan(
                            text: 'REGÍSTRATE COMO ESTUDIANTE',
                            style: TextStyle(
                              color: AppColors.primaryRed,
                              fontWeight: FontWeight.w900,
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
        ],
      ),
    );
  }

  Widget _buildRoleSelector() {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.slate900,
        borderRadius: BorderRadius.circular(30),
      ),
      child: Row(
        children: [
          _buildRoleButton('estudiante', 'SOY ESTUDIANTE'),
          _buildRoleButton('vendedor', 'SOY VENDEDOR'),
        ],
      ),
    );
  }

  Widget _buildRoleButton(String role, String label) {
    final isSelected = rol == role;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => rol = role),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          padding: const EdgeInsets.symmetric(vertical: 14),
          decoration: BoxDecoration(
            color: isSelected ? AppColors.primaryRed : Colors.transparent,
            borderRadius: BorderRadius.circular(30),
          ),
          alignment: Alignment.center,
          child: Text(
            label,
            style: TextStyle(
              color: isSelected ? AppColors.white : AppColors.slate400,
              fontSize: 12,
              fontWeight: FontWeight.w900,
            ),
          ),
        ),
      ),
    );
  }
}
