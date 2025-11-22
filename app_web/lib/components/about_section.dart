import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:animate_do/animate_do.dart';
import 'doctor_application_modal.dart';
/// ------------------------------------------------------------
///  HERO "NOSOTROS" PREMIUM (DEGRADADO + WAVE)
/// ------------------------------------------------------------
class HeroSectionNosotros extends StatelessWidget {
  const HeroSectionNosotros({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // Fondo degradado
        Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(vertical: 130, horizontal: 20),
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Color(0xFF264653), // Azul profundo
                Color(0xFF304C89), // Azul medianoche
                Color(0xFF2A9D8F), // Verde turquesa
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),

        // Glow decorativo
        Positioned(
          top: -40,
          right: -60,
          child: Container(
            width: 220,
            height: 220,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              gradient: RadialGradient(
                colors: [
                  Color(0x33E9C46A),
                  Colors.transparent,
                ],
              ),
            ),
          ),
        ),

        // Wave inferior blanca
        Positioned(
          bottom: 0,
          left: 0,
          right: 0,
          child: ClipPath(
            clipper: _BottomWaveClipper(),
            child: Container(
              height: 110,
              color: Colors.white,
            ),
          ),
        ),

        // Contenido central
        Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1000),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                children: [
                  const SizedBox(height: 40),
                  FadeInDown(
                    duration: const Duration(milliseconds: 700),
                    child: const Text(
                      "Nosotros",
                      style: TextStyle(
                        fontFamily: "Montserrat",
                        color: Color(0xFFE9C46A),
                        fontSize: 46,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                  const SizedBox(height: 14),
                  FadeInUp(
                    duration: const Duration(milliseconds: 800),
                    child: const Text(
                      "Dermatología de precisión impulsada por inteligencia artificial,\ncreada para tonos de piel históricamente poco atendidos.",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontFamily: "Montserrat",
                        color: Colors.white70,
                        fontSize: 17,
                        height: 1.5,
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  FadeInUp(
                    duration: const Duration(milliseconds: 900),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 22,
                        vertical: 10,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.black.withOpacity(0.18),
                        borderRadius: BorderRadius.circular(999),
                        border: Border.all(
                          color: Colors.white.withOpacity(0.25),
                        ),
                      ),
                      child: const Text(
                        "Detección temprana • Inclusión • Ciencia de datos clínica",
                        style: TextStyle(
                          fontFamily: "Montserrat",
                          color: Colors.white,
                          fontSize: 13,
                          letterSpacing: 0.8,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
                  const SizedBox(height: 70),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

/// Wave inferior
class _BottomWaveClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final path = Path();
    path.lineTo(0, size.height - 40);

    final firstPoint = Offset(size.width * 0.35, size.height);
    final firstControl = Offset(size.width * 0.15, size.height - 25);
    path.quadraticBezierTo(
      firstControl.dx,
      firstControl.dy,
      firstPoint.dx,
      firstPoint.dy,
    );

    final secondPoint = Offset(size.width, size.height - 30);
    final secondControl = Offset(size.width * 0.75, size.height - 60);
    path.quadraticBezierTo(
      secondControl.dx,
      secondControl.dy,
      secondPoint.dx,
      secondPoint.dy,
    );

    path.lineTo(size.width, 0);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) => false;
}

/// ------------------------------------------------------------
///  SECCIÓN ABOUT COMPLETA (SOBRE + TIMELINE + M/V/V + EQUIPO + CTA)
/// ------------------------------------------------------------
class AboutSection extends StatelessWidget {
  const AboutSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.symmetric(vertical: 70, horizontal: 40),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1100),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 20),

              _SobreProyecto(),

              const SizedBox(height: 80),

              _LineaTiempoPremium(),

              const SizedBox(height: 80),

              _MisionVisionValores(),

              const SizedBox(height: 90),

              _EquipoPremium(),

              const SizedBox(height: 80),

              _CtaFinal(),
            ],
          ),
        ),
      ),
    );
  }
}

/// ------------------------------------------------------------
/// ✔ CORREGIDO: SOBRE EL PROYECTO (centrado + uniforme)
/// ------------------------------------------------------------
class _SobreProyecto extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 900;

    return FadeInUp(
      duration: const Duration(milliseconds: 700),

      /// ⭐⭐⭐ ESTA ES LA CORRECCIÓN ⭐⭐⭐
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1100),

          child: Flex(
            direction: isMobile ? Axis.vertical : Axis.horizontal,
            crossAxisAlignment:
                isMobile ? CrossAxisAlignment.center : CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Texto
              Expanded(
                flex: 3,
                child: Padding(
                  padding: EdgeInsets.only(right: isMobile ? 0 : 30, bottom: 20),
                  child: Column(
                    crossAxisAlignment: isMobile
                        ? CrossAxisAlignment.center
                        : CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "Sobre SkinSpectrum",
                        style: TextStyle(
                          fontFamily: "Montserrat",
                          fontSize: 32,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF264653),
                        ),
                      ),
                      const SizedBox(height: 12),
                      const Text(
                        "SkinSpectrum nace como una iniciativa académica que evoluciona hacia una herramienta clínica de apoyo para la evaluación temprana de cáncer de piel en personas con tonos de piel oscuros.",
                        style: TextStyle(
                          fontFamily: "Montserrat",
                          fontSize: 16,
                          height: 1.6,
                          color: Colors.black87,
                        ),
                        textAlign: TextAlign.justify,
                      ),
                      const SizedBox(height: 16),
                      const Text(
                        "Combinamos modelos de visión por computadora, una arquitectura en la nube con Vertex AI y flujos de trabajo pensados para médicos especialistas.",
                        style: TextStyle(
                          fontFamily: "Montserrat",
                          fontSize: 15,
                          height: 1.6,
                          color: Colors.black54,
                        ),
                        textAlign: TextAlign.justify,
                      ),
                      const SizedBox(height: 22),
                      Wrap(
                        spacing: 14,
                        runSpacing: 10,
                        children: const [
                          _ChipInfo(text: "IA aplicada a dermatología"),
                          _ChipInfo(text: "Enfoque en todo tipo de piel"),
                          _ChipInfo(text: "Infraestructura en la nube"),
                        ],
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(width: 30, height: 30),

              // Foto grupal
              Expanded(
                flex: 3,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(28),
                  child: Stack(
                    children: [
                      Image.asset(
                        "src/content/team/images/equipo.jpg",
                        height: isMobile ? 260 : 290,
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                      Positioned.fill(
                        child: DecoratedBox(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                Colors.black.withOpacity(0.15),
                                Colors.transparent,
                              ],
                              begin: Alignment.bottomCenter,
                              end: Alignment.topCenter,
                            ),
                          ),
                        ),
                      ),
                      Positioned(
                        bottom: 14,
                        left: 18,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.black.withOpacity(0.60),
                            borderRadius: BorderRadius.circular(999),
                          ),
                          child: const Text(
                            "Equipo SkinSpectrum · UTCV",
                            style: TextStyle(
                              fontFamily: "Montserrat",
                              fontSize: 13,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      )
                    ],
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

/// Chip bonito
class _ChipInfo extends StatelessWidget {
  final String text;
  const _ChipInfo({required this.text});

  @override
  Widget build(BuildContext context) {
    return Chip(
      backgroundColor: const Color(0xFFE9F5F0),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(999),
        side: const BorderSide(color: Color(0xFF2A9D8F)),
      ),
      label: Text(
        text,
        style: const TextStyle(
          fontFamily: "Montserrat",
          fontSize: 12,
          color: Color(0xFF264653),
        ),
      ),
    );
  }
}

/// ------------------------------------------------------------
/// LÍNEA DEL TIEMPO PREMIUM
/// ------------------------------------------------------------
class _LineaTiempoPremium extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        FadeInDown(
          duration: const Duration(milliseconds: 700),
          child: const Text(
            "Línea del Tiempo del Proyecto",
            style: TextStyle(
              fontFamily: "Montserrat",
              fontSize: 32,
              fontWeight: FontWeight.bold,
              color: Color(0xFF264653),
            ),
          ),
        ),
        const SizedBox(height: 10),
        FadeInDown(
          duration: const Duration(milliseconds: 800),
          child: Container(
            width: 190,
            height: 6,
            decoration: BoxDecoration(
              color: const Color(0xFF2A9D8F),
              borderRadius: BorderRadius.circular(999),
            ),
          ),
        ),
        const SizedBox(height: 45),

        LayoutBuilder(
          builder: (context, constraints) {
            final width = constraints.maxWidth;
            return SizedBox(
              width: width > 700 ? 650 : width * 0.95,
              child: Column(
                children: const [
                  _TimelineItem(
                    year: "2024",
                    title: "Inicio del Proyecto",
                    description:
                        "Se define SkinSpectrum como solución para apoyar el diagnóstico de cáncer de piel en tonos oscuros utilizando IA.",
                    icon: Icons.lightbulb_outline,
                  ),
                  _TimelineItem(
                    year: "2024",
                    title: "Entrenamiento del Modelo CNN",
                    description:
                        "Entrenamiento del modelo en TensorFlow con miles de imágenes curadas de lesiones dermatológicas.",
                    icon: Icons.science_outlined,
                  ),
                  _TimelineItem(
                    year: "2024–2025",
                    title: "App Móvil y Panel Médico",
                    description:
                        "Desarrollo de la app en Flutter y del panel web para que médicos gestionen pacientes y resultados.",
                    icon: Icons.devices_other_rounded,
                  ),
                  _TimelineItem(
                    year: "2025",
                    title: "Integración en la Nube",
                    description:
                        "Despliegue en Vertex AI, uso de Firebase y Cloud Functions para habilitar un flujo de trabajo médico completo.",
                    icon: Icons.cloud_done_outlined,
                  ),
                ],
              ),
            );
          },
        ),
      ],
    );
  }
}

class _TimelineItem extends StatelessWidget {
  final String year;
  final String title;
  final String description;
  final IconData icon;

  const _TimelineItem({
    required this.year,
    required this.title,
    required this.description,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return FadeInUp(
      duration: const Duration(milliseconds: 650),
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 12),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Column(
              children: [
                Container(width: 2, height: 10, color: const Color(0x33264653)),
                Container(
                  width: 20,
                  height: 20,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: const Color(0xFF2A9D8F), width: 2),
                    color: Colors.white,
                  ),
                  child: const Center(
                    child: CircleAvatar(
                      radius: 3,
                      backgroundColor: Color(0xFF2A9D8F),
                    ),
                  ),
                ),
                Container(width: 2, height: 60, color: const Color(0x33264653)),
              ],
            ),
            const SizedBox(width: 16),

            Expanded(
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
                decoration: BoxDecoration(
                  color: const Color(0xFFF8FAFB),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(icon, color: const Color(0xFFE76F51), size: 26),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "$year · $title",
                            style: const TextStyle(
                              fontFamily: "Montserrat",
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                              color: Color(0xFF264653),
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            description,
                            style: const TextStyle(
                              fontFamily: "Montserrat",
                              fontSize: 14,
                              height: 1.5,
                              color: Colors.black87,
                            ),
                          ),
                        ],
                      ),
                    )
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// ------------------------------------------------------------
/// MISION / VISION / VALORES
/// ------------------------------------------------------------
class _MisionVisionValores extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        FadeInDown(
          duration: const Duration(milliseconds: 700),
          child: const Text(
            "Misión, Visión y Valores",
            style: TextStyle(
              fontFamily: "Montserrat",
              fontSize: 32,
              fontWeight: FontWeight.bold,
              color: Color(0xFF264653),
            ),
          ),
        ),
        const SizedBox(height: 10),
        FadeInDown(
          duration: const Duration(milliseconds: 800),
          child: Container(
            width: 160,
            height: 6,
            decoration: BoxDecoration(
              color: const Color(0xFFE9C46A),
              borderRadius: BorderRadius.circular(999),
            ),
          ),
        ),
        const SizedBox(height: 45),
        Wrap(
          spacing: 30,
          runSpacing: 30,
          alignment: WrapAlignment.center,
          children: const [
            _InfoCard(
              icon: Icons.healing_outlined,
              title: "Misión",
              text:
                  "Brindar una herramienta accesible y precisa que apoye la detección temprana del cáncer de piel en personas con todo tipo de piel, integrando IA y criterio médico.",
            ),
            _InfoCard(
              icon: Icons.visibility_outlined,
              title: "Visión",
              text:
                  "Convertirnos en una plataforma de referencia en análisis dermatológico digital inclusivo, colaborando con especialistas y centros de salud.",
            ),
            _InfoCard(
              icon: Icons.verified_outlined,
              title: "Valores",
              text:
                  "• Inclusión\n• Innovación responsable\n• Ética clínica\n• Transparencia\n• Rigor científico",
            ),
          ],
        ),
      ],
    );
  }
}

class _InfoCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String text;

  const _InfoCard({
    required this.icon,
    required this.title,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return FadeInUp(
      duration: const Duration(milliseconds: 650),
      child: Container(
        width: 320,
        height: 260,
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(22),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.08),
              blurRadius: 16,
              offset: const Offset(0, 6),
            ),
          ],
          border: Border.all(
            color: const Color(0xFF2A9D8F).withOpacity(0.30),
            width: 1,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: const Color(0xFF2A9D8F).withOpacity(0.1),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Icon(
                icon,
                color: const Color(0xFF2A9D8F),
                size: 26,
              ),
            ),
            const SizedBox(height: 14),
            Text(
              title,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Color(0xFF264653),
                fontFamily: "Montserrat",
              ),
            ),
            const SizedBox(height: 10),
            Expanded(
              child: Text(
                text,
                style: const TextStyle(
                  fontSize: 14,
                  height: 1.6,
                  color: Colors.black87,
                  fontFamily: "Montserrat",
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// ------------------------------------------------------------
/// EQUIPO PREMIUM
/// ------------------------------------------------------------
class _EquipoPremium extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        FadeInDown(
          duration: const Duration(milliseconds: 700),
          child: const Text(
            "Nuestro Equipo",
            style: TextStyle(
              fontFamily: "Montserrat",
              fontSize: 32,
              fontWeight: FontWeight.bold,
              color: Color(0xFF264653),
            ),
          ),
        ),
        const SizedBox(height: 10),
        FadeInUp(
          duration: const Duration(milliseconds: 800),
          child: const Text(
            "Las personas que hacen posible SkinSpectrum",
            style: TextStyle(
              fontFamily: "Montserrat",
              fontSize: 16,
              color: Colors.black54,
            ),
          ),
        ),
        const SizedBox(height: 50),
        Wrap(
          alignment: WrapAlignment.center,
          spacing: 32,
          runSpacing: 32,
          children: const [
            _TeamCard(
              name: "Jose de Jesús Milian Ribera",
              role: "Desarrollo de IA, arquitectura de app móvil y backend.",
              image: "src/content/team/images/milian.png",
            ),
            _TeamCard(
              name: "Diana Ruby Ojeda Colohua",
              role: "Investigación en dermatología y revisión de literatura científica.",
              image: "src/content/team/images/ruby.png",
            ),
            _TeamCard(
              name: "Angélica Lagunes Serna",
              role: "Documentación, control de calidad y seguimiento académico.",
              image: "src/content/team/images/angelica.png",
            ),
            _TeamCard(
              name: "Eduardo Morales Morales",
              role: "Desarrollo web, UI/UX y conexión con Firebase.",
              image: "src/content/team/images/lalo.png",
            ),
            _TeamCard(
              name: "Eder Aldez",
              role: "Inspiración del proyecto y acompañamiento conceptual.",
              image: "src/content/team/images/eder.png",
            ),
          ],
        ),
      ],
    );
  }
}

class _TeamCard extends StatefulWidget {
  final String name;
  final String role;
  final String image;

  const _TeamCard({
    required this.name,
    required this.role,
    required this.image,
  });

  @override
  State<_TeamCard> createState() => _TeamCardState();
}

class _TeamCardState extends State<_TeamCard> {
  bool hover = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => hover = true),
      onExit: (_) => setState(() => hover = false),
      cursor: SystemMouseCursors.click,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(22),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 220),
            width: 260,
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.60),
              borderRadius: BorderRadius.circular(22),
              border: Border.all(
                color: hover
                    ? const Color(0xFFE9C46A)
                    : Colors.black.withOpacity(0.06),
              ),
              boxShadow: [
                BoxShadow(
                  color: hover
                      ? const Color(0xFFE76F51).withOpacity(0.30)
                      : Colors.black.withOpacity(0.06),
                  blurRadius: hover ? 20 : 12,
                  offset: Offset(0, hover ? 12 : 6),
                ),
              ],
            ),
            child: Column(
              children: [
                TweenAnimationBuilder<double>(
                  tween: Tween(begin: 1, end: hover ? 1.05 : 1),
                  duration: const Duration(milliseconds: 180),
                  builder: (_, scale, child) {
                    return Transform.scale(
                      scale: scale,
                      child: child,
                    );
                  },
                  child: CircleAvatar(
                    radius: 50,
                    backgroundImage: AssetImage(widget.image),
                  ),
                ),
                const SizedBox(height: 14),
                Text(
                  widget.name,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontFamily: "Montserrat",
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF264653),
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  widget.role,
                  textAlign: TextAlign.center,
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontFamily: "Montserrat",
                    fontSize: 13,
                    height: 1.4,
                    color: Colors.black.withOpacity(0.75),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// ------------------------------------------------------------
/// CTA FINAL
/// ------------------------------------------------------------
class _CtaFinal extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return FadeInUp(
      duration: const Duration(milliseconds: 700),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 26, horizontal: 26),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(22),
          gradient: const LinearGradient(
            colors: [
              Color(0xFF264653),
              Color(0xFF2A9D8F),
            ],
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.medical_services_outlined,
              color: Colors.white,
            ),
            const SizedBox(width: 14),
            const Text(
              "¿Eres dermatólogo y quieres colaborar con SkinSpectrum?",
              style: TextStyle(
                fontFamily: "Montserrat",
                fontSize: 15,
                color: Colors.white,
              ),
            ),
            const SizedBox(width: 18),

            // 🔥🔥 ESTE ES EL BOTÓN QUE ABRE EL MODAL 🔥🔥
            InkWell(
              onTap: () {
                showDialog(
                  context: context,
                  barrierColor: Colors.black.withOpacity(0.45),
                  builder: (_) =>  DoctorApplicationModal(),
                );
              },
              child: Container(
                padding: const EdgeInsets.symmetric(
                    horizontal: 18, vertical: 8),
                decoration: BoxDecoration(
                  color: const Color(0xFFE9C46A),
                  borderRadius: BorderRadius.circular(999),
                ),
                child: const Text(
                  "Contáctanos",
                  style: TextStyle(
                    fontFamily: "Montserrat",
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF264653),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
