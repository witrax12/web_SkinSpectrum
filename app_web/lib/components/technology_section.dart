import 'package:flutter/material.dart';
import '../theme/colors.dart';

class TechnologySection extends StatelessWidget {
  const TechnologySection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 100),
      color: Colors.white,
      child: Column(
        children: [
          const Text(
            "Tecnología que impulsa SkinSpectrum",
            style: TextStyle(
              fontSize: 34,
              fontWeight: FontWeight.bold,
              fontFamily: "Montserrat",
              color: Color(0xFF264653),
            ),
          ),
          const SizedBox(height: 20),
          Text(
            "Combinamos machine learning, análisis en la nube y un modelo CNN optimizado\n"
            "para brindar diagnósticos rápidos y confiables.",
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 17,
              height: 1.6,
              color: Colors.black.withOpacity(0.70),
            ),
          ),
          const SizedBox(height: 70),

          Wrap(
            alignment: WrapAlignment.center,
            spacing: 40,
            runSpacing: 40,
            children: const [
              _TechCard(
                icon: Icons.science_outlined,
                title: "Modelo CNN optimizado",
                text:
                    "Entrenado con miles de imágenes dermatológicas clasificadas por especialistas.",
              ),
              _TechCard(
                icon: Icons.cloud_outlined,
                title: "Procesamiento en la nube",
                text:
                    "Vertex AI ejecuta predicciones rápidas y precisas en tiempo real.",
              ),
              _TechCard(
                icon: Icons.shield_outlined,
                title: "Seguridad y cifrado",
                text:
                    "Firebase protege la información médica con estándares modernos.",
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _TechCard extends StatefulWidget {
  final IconData icon;
  final String title;
  final String text;

  const _TechCard({
    required this.icon,
    required this.title,
    required this.text,
  });

  @override
  State<_TechCard> createState() => _TechCardState();
}

class _TechCardState extends State<_TechCard> {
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
        height: 230, // 🔥 MISMO TAMAÑO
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
