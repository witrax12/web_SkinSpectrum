import 'package:flutter/material.dart';
import '../theme/colors.dart';

class FeatureSection extends StatelessWidget {
  const FeatureSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 90),
      color: Colors.white,
      child: Column(
        children: [
          const Text(
            "Características Principales",
            style: TextStyle(
              fontSize: 34,
              fontWeight: FontWeight.bold,
              fontFamily: "Montserrat",
              color: Color(0xFF264653),
            ),
          ),
          const SizedBox(height: 20),
          Text(
            "Nuestra plataforma combina potencia, precisión y facilidad de uso para brindar una experiencia confiable\n"
            "tanto a pacientes como a especialistas.",
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 17,
              height: 1.6,
              color: Colors.black.withOpacity(0.70),
            ),
          ),
          const SizedBox(height: 60),

          Wrap(
            alignment: WrapAlignment.center,
            spacing: 40,
            runSpacing: 40,
            children: const [
              _FeatureCard(
                icon: Icons.photo_camera_outlined,
                title: "Análisis Fotográfico",
                text: "Realiza un escaneo de la piel directamente desde la app móvil.",
              ),
              _FeatureCard(
                icon: Icons.medical_services_outlined,
                title: "Resultados Confiables",
                text: "Modelos entrenados con miles de imágenes clínicas verificadas.",
              ),
              _FeatureCard(
                icon: Icons.speed_outlined,
                title: "Diagnóstico en Minutos",
                text: "Obtén una evaluación preliminar de forma rápida y segura.",
              ),
            ],
          )
        ],
      ),
    );
  }
}

class _FeatureCard extends StatefulWidget {
  final IconData icon;
  final String title;
  final String text;

  const _FeatureCard({
    required this.icon,
    required this.title,
    required this.text,
  });

  @override
  State<_FeatureCard> createState() => _FeatureCardState();
}

class _FeatureCardState extends State<_FeatureCard> {
  bool hover = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => hover = true),
      onExit: (_) => setState(() => hover = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 220),
        transform: hover ? (Matrix4.identity()..scale(1.03)) : Matrix4.identity(),
        width: 330,
        height: 230, // 🔥 MISMO TAMAÑO PARA TODAS
        padding: const EdgeInsets.all(28),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: AppColors.verdeTurquesa.withOpacity(0.40),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.07),
              blurRadius: 18,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(widget.icon, size: 32, color: AppColors.verdeTurquesa),
            const SizedBox(height: 20),
            Text(
              widget.title,
              style: const TextStyle(
                fontSize: 18,
                fontFamily: "Montserrat",
                fontWeight: FontWeight.bold,
                color: Color(0xFF264653),
              ),
            ),
            const SizedBox(height: 10),
            Expanded(
              child: Text(
                widget.text,
                style: TextStyle(
                  fontSize: 14,
                  height: 1.45,
                  color: Colors.black.withOpacity(0.75),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
