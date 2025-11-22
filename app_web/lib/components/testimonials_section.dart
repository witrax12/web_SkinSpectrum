import 'package:flutter/material.dart';
import '../theme/colors.dart';

class TestimonialsSection extends StatelessWidget {
  const TestimonialsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 100, horizontal: 40),
      color: Colors.white,
      child: Column(
        children: [
          const Text(
            "Opiniones de especialistas",
            style: TextStyle(
              fontSize: 34,
              fontWeight: FontWeight.bold,
              fontFamily: "Montserrat",
              color: AppColors.azulProfundo,
            ),
          ),
          const SizedBox(height: 60),

          Wrap(
            spacing: 40,
            runSpacing: 40,
            alignment: WrapAlignment.center,
            children: const [
              _TestimonialCard(
                quote:
                    "SkinSpectrum permite acelerar el análisis preliminar de lesiones sospechosas.",
                author: "Dr. Martínez",
              ),
              _TestimonialCard(
                quote:
                    "La precisión del modelo CNN es impresionante. Es una herramienta útil en consulta.",
                author: "Dra. López",
              ),
              _TestimonialCard(
                quote:
                    "Complementa la revisión médica con un soporte rápido basado en IA.",
                author: "Dr. Silva",
              ),
            ],
          )
        ],
      ),
    );
  }
}

class _TestimonialCard extends StatefulWidget {
  final String quote;
  final String author;

  const _TestimonialCard({
    required this.quote,
    required this.author,
  });

  @override
  State<_TestimonialCard> createState() => _TestimonialCardState();
}

class _TestimonialCardState extends State<_TestimonialCard> {
  bool hover = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => hover = true),
      onExit: (_) => setState(() => hover = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeOut,
        width: 360,
        height: 260,
        padding: const EdgeInsets.all(26),

        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              AppColors.verdeTurquesa.withOpacity(0.20),
              AppColors.azulProfundo.withOpacity(0.10),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(24),
          border: Border.all(
            color: AppColors.verdeTurquesa.withOpacity(0.35),
          ),
          boxShadow: [
            BoxShadow(
              color: hover
                  ? AppColors.verdeTurquesa.withOpacity(0.35)
                  : Colors.black.withOpacity(0.08),
              blurRadius: hover ? 25 : 14,
              offset: const Offset(0, 6),
            ),
          ],
        ),

        /// ANIMACIÓN DE SCALE SUAVE
        transform: hover
            ? (Matrix4.identity()..scale(1.03))
            : Matrix4.identity(),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(
              Icons.format_quote_rounded,
              size: 40,
              color: AppColors.verdeTurquesa,
            ),
            const SizedBox(height: 10),

            Text(
              widget.quote,
              style: TextStyle(
                fontSize: 16,
                height: 1.45,
                fontFamily: "Montserrat",
                color: AppColors.azulProfundo.withOpacity(0.85),
              ),
            ),

            const Spacer(),

            Text(
              "— ${widget.author}",
              style: const TextStyle(
                fontSize: 15,
                fontFamily: "Montserrat",
                fontWeight: FontWeight.bold,
                color: AppColors.azulProfundo,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
