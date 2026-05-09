import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../widgets/custom_input.dart';
import '../widgets/custom_button.dart';
import '../widgets/glass_container.dart';

class RegistroScreen extends StatefulWidget {
  const RegistroScreen({super.key});

  @override
  State<RegistroScreen> createState() => _RegistroScreenState();
}

class _RegistroScreenState extends State<RegistroScreen> {
  String rol = 'estudiante';

  void navegarLogin() {
    Navigator.pop(context);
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
                    AppColors.slate950.withValues(alpha: 0.5),
                    AppColors.slate950.withValues(alpha: 0.95),
                    AppColors.slate950,
                  ],
                  stops: const [0.0, 0.4, 1.0],
                ),
              ),
            ),
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                      GlassContainer(
                      opacity: 0.1,
                      padding: const EdgeInsets.all(16),
                      child: const Icon(
                        Icons.storefront,
                        color: AppColors.primaryRed,
                        size: 32,
                        shadows: [Shadow(color: AppColors.primaryRed, blurRadius: 10)],
                      ),
                    ),
                    const SizedBox(height: 12),
                    RichText(
                      textAlign: TextAlign.center,
                      text: const TextSpan(
                        text: 'CREA TU ',
                        style: TextStyle(
                          color: AppColors.white,
                          fontSize: 24,
                          fontWeight: FontWeight.w900,
                          letterSpacing: -0.5,
                        ),
                        children: [
                          TextSpan(
                            text: 'CUENTA',
                            style: TextStyle(color: AppColors.primaryRed),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 4),
                    const Text(
                      'ÚNETE A LA COMUNIDAD GASTRONÓMICA',
                      style: TextStyle(
                        color: AppColors.primaryRed,
                        fontSize: 9,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 2.0,
                      ),
                    ),
                    const SizedBox(height: 24),
                    Container(
                      padding: const EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        color: AppColors.slate900.withValues(alpha: 0.5),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: AppColors.white.withValues(alpha: 0.1)),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: GestureDetector(
                              onTap: () => setState(() => rol = 'estudiante'),
                              child: AnimatedContainer(
                                duration: const Duration(milliseconds: 300),
                                padding: const EdgeInsets.symmetric(vertical: 10),
                                decoration: BoxDecoration(
                                  color: rol == 'estudiante' ? AppColors.primaryRed.withValues(alpha: 0.2) : Colors.transparent,
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(
                                    color: rol == 'estudiante' ? AppColors.primaryRed.withValues(alpha: 0.5) : Colors.transparent,
                                  ),
                                ),
                                alignment: Alignment.center,
                                child: Text(
                                  'SOY ESTUDIANTE',
                                  style: TextStyle(
                                    color: rol == 'estudiante' ? AppColors.primaryRed : AppColors.slate400,
                                    fontSize: 10,
                                    fontWeight: FontWeight.w900,
                                    letterSpacing: 1.0,
                                  ),
                                ),
                              ),
                            ),
                          ),
                          Expanded(
                            child: GestureDetector(
                              onTap: () => setState(() => rol = 'vendedor'),
                              child: AnimatedContainer(
                                duration: const Duration(milliseconds: 300),
                                padding: const EdgeInsets.symmetric(vertical: 10),
                                decoration: BoxDecoration(
                                  color: rol == 'vendedor' ? AppColors.primaryRed.withValues(alpha: 0.2) : Colors.transparent,
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(
                                    color: rol == 'vendedor' ? AppColors.primaryRed.withValues(alpha: 0.5) : Colors.transparent,
                                  ),
                                ),
                                alignment: Alignment.center,
                                child: Text(
                                  'SOY VENDEDOR',
                                  style: TextStyle(
                                    color: rol == 'vendedor' ? AppColors.primaryRed : AppColors.slate400,
                                    fontSize: 10,
                                    fontWeight: FontWeight.w900,
                                    letterSpacing: 1.0,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 24),
                    CustomInput(
                      label: 'Nombre Completo',
                      placeholder: rol == 'estudiante' ? 'Jhon Marko...' : 'Nombre de tu Puesto',
                    ),
                    const SizedBox(height: 16),
                    const CustomInput(
                      label: 'Correo Electrónico',
                      placeholder: 'ejemplo@correo.com',
                    ),
                    const SizedBox(height: 16),
                    const CustomInput(
                      label: 'Nueva Contraseña',
                      placeholder: '••••••••',
                      isPassword: true,
                    ),
                    const SizedBox(height: 16),
                    const CustomInput(
                      label: 'Confirmar Contraseña',
                      placeholder: '••••••••',
                      isPassword: true,
                    ),
                    const SizedBox(height: 32),
                    CustomButton(
                      text: 'REGISTRARME',
                      backgroundColor: AppColors.primaryRed,
                      textColor: AppColors.white,
                      onPressed: () {},
                    ),
                    const SizedBox(height: 24),
                    GestureDetector(
                      onTap: navegarLogin,
                      child: RichText(
                        textAlign: TextAlign.center,
                        text: TextSpan(
                          text: '¿Ya tienes cuenta?\n',
                          style: const TextStyle(color: AppColors.slate400, fontSize: 12),
                          children: [
                            TextSpan(
                              text: 'Inicia Sesión como ${rol == "estudiante" ? "Estudiante" : "Vendedor"}',
                              style: const TextStyle(
                                color: AppColors.primaryRed,
                                fontWeight: FontWeight.w900,
                                letterSpacing: 0.5,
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
}
