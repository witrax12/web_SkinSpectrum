import 'package:flutter/material.dart';
import 'package:animate_do/animate_do.dart';

class WhySection extends StatelessWidget {
  const WhySection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.symmetric(vertical: 120, horizontal: 40),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1200),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              FadeInDown(
                duration: const Duration(milliseconds: 700),
                child: const Text(
                  "¿Por qué SkinSpectrum es confiable?",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 36,
                    fontFamily: "Montserrat",
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF264653),
                  ),
                ),
              ),

              const SizedBox(height: 20),

              FadeInUp(
                duration: const Duration(milliseconds: 700),
                child: Text(
                  "Nuestro sistema combina inteligencia artificial avanzada, revisión médica especializada "
                  "y una infraestructura en la nube que garantiza seguridad, precisión y disponibilidad.",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 18,
                    height: 1.6,
                    fontFamily: "Montserrat",
                    color: Colors.black54,
                  ),
                ),
              ),

              const SizedBox(height: 70),

              /// 🔥 Tarjetas alineadas y uniformes
              Wrap(
                alignment: WrapAlignment.center,
                spacing: 40,
                runSpacing: 40,
                children: const [
                  _WhyCard(
                    icon: Icons.verified_user_outlined,
                    title: "Modelo Validado",
                    text:
                        "Nuestro modelo CNN ha sido entrenado con miles de imágenes curadas por especialistas en dermatología.",
                  ),
                  _WhyCard(
                    icon: Icons.phonelink_setup_outlined,
                    title: "Diagnóstico en App Móvil",
                    text:
                        "El diagnóstico se realiza directamente desde la aplicación móvil para mayor comodidad del paciente.",
                  ),
                  _WhyCard(
                    icon: Icons.health_and_safety_outlined,
                    title: "Detección Temprana",
                    text:
                        "Identificamos señales iniciales de cáncer de piel gracias a técnicas de Machine Learning.",
                  ),
                  _WhyCard(
                    icon: Icons.lock_outline,
                    title: "Seguridad en la Nube",
                    text:
                        "Toda la información se procesa en Firebase y Vertex AI, cumpliendo con estándares de seguridad.",
                  ),
                ],
              ),

              const SizedBox(height: 80),
            ],
          ),
        ),
      ),
    );
  }
}

class _WhyCard extends StatefulWidget {
  final IconData icon;
  final String title;
  final String text;

  const _WhyCard({
    required this.icon,
    required this.title,
    required this.text,
  });

  @override
  State<_WhyCard> createState() => _WhyCardState();
}

class _WhyCardState extends State<_WhyCard> {
  bool hover = false;

  @override
  Widget build(BuildContext context) {
    return FadeInUp(
      duration: const Duration(milliseconds: 650),
      child: MouseRegion(
        onEnter: (_) => setState(() => hover = true),
        onExit: (_) => setState(() => hover = false),
        cursor: SystemMouseCursors.click,

        child: AnimatedContainer(
          duration: const Duration(milliseconds: 220),
          curve: Curves.easeOut,

          width: 260,
          height: 260,
          padding: const EdgeInsets.all(26),

          transform: Matrix4.identity()
            ..scale(hover ? 1.05 : 1.0),

          decoration: BoxDecoration(
            color: const Color(0xFFF5FBF9),
            borderRadius: BorderRadius.circular(22),
            border: Border.all(
              color: hover
                  ? const Color(0xFF2A9D8F)
                  : const Color(0xFF2A9D8F).withOpacity(0.3),
              width: hover ? 2 : 1,
            ),
            boxShadow: [
              BoxShadow(
                color: hover
                    ? const Color(0xFF2A9D8F).withOpacity(0.35)
                    : Colors.black.withOpacity(0.08),
                blurRadius: hover ? 22 : 14,
                offset: Offset(0, hover ? 10 : 6),
              ),
            ],
          ),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(widget.icon, size: 34, color: const Color(0xFF2A9D8F)),
              const SizedBox(height: 18),
              Text(
                widget.title,
                style: const TextStyle(
                  fontFamily: "Montserrat",
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF264653),
                ),
              ),
              const SizedBox(height: 10),
              Expanded(
                child: Text(
                  widget.text,
                  style: TextStyle(
                    fontFamily: "Montserrat",
                    fontSize: 14,
                    height: 1.5,
                    color: Colors.black.withOpacity(0.75),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
