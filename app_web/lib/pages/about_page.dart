import 'package:flutter/material.dart';
import '../components/navbar.dart';
import '../components/footer.dart';
import '../components/about_section.dart';
import '../components/privacy_modal.dart';
import '../components/terms_modal.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          SingleChildScrollView(
            child: Column(
              children: const [
                SizedBox(height: 120),
                AboutSection(),
                Footer(),
              ],
            ),
          ),

          const NavBar(),
        ],
      ),
    );
  }
}


//
// ------------------------------------------------------------
//  HERO PREMIUM NUEVO (FULL WIDTH, WAVE, BONITO)
// ------------------------------------------------------------
class _HeroPremium extends StatelessWidget {
  const _HeroPremium();

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(vertical: 120, horizontal: 20),
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Color(0xFF264653),
                Color(0xFF2A9D8F),
              ],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),
        ),

        Positioned(
          bottom: 0,
          left: 0,
          right: 0,
          child: ClipPath(
            clipper: _BottomWaveClipper(),
            child: Container(
              height: 100,
              color: Colors.white,
            ),
          ),
        ),

        Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 900),
            child: Column(
              children: const [
                SizedBox(height: 40),

                // 🔹 TITULO EN VERDE TURQUESA
                Text(
                  "Nosotros",
                  style: TextStyle(
                    fontFamily: "Montserrat",
                    color: Color(0xFF2A9D8F), // VERDE TURQUESA
                    fontSize: 46,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                SizedBox(height: 12),

                // 🔹 SUBTÍTULO TAMBIÉN EN VERDE TURQUESA
                Text(
                  "Conoce la historia, el propósito y el equipo detrás de SkinSpectrum",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontFamily: "Montserrat",
                    color: Color(0xFF2A9D8F), // VERDE TURQUESA
                    fontSize: 18,
                  ),
                ),

                SizedBox(height: 60),
              ],
            ),
          ),
        ),
      ],
    );
  }
}


// WAVE CLIPPER
class _BottomWaveClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final path = Path();
    path.lineTo(0, size.height - 40);

    final firstControl = Offset(size.width / 4, size.height);
    final firstEnd = Offset(size.width / 2, size.height - 40);

    final secondControl = Offset(size.width * 3 / 4, size.height - 80);
    final secondEnd = Offset(size.width, size.height - 40);

    path.quadraticBezierTo(
        firstControl.dx, firstControl.dy, firstEnd.dx, firstEnd.dy);
    path.quadraticBezierTo(
        secondControl.dx, secondControl.dy, secondEnd.dx, secondEnd.dy);

    path.lineTo(size.width, 0);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}

//
// ------------------------------------------------------------
//  HISTORIA
// ------------------------------------------------------------
class _HistoriaPremium extends StatelessWidget {
  const _HistoriaPremium();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        children: [
          const Text(
            "Nuestra Historia",
            style: TextStyle(
              fontFamily: "Montserrat",
              fontSize: 34,
              fontWeight: FontWeight.bold,
              color: Color(0xFF264653),
            ),
          ),
          const SizedBox(height: 10),
          const Text(
            "Cómo comenzó SkinSpectrum y el camino que hemos recorrido.",
            textAlign: TextAlign.center,
            style: TextStyle(
              fontFamily: "Montserrat",
              fontSize: 17,
              color: Colors.black54,
            ),
          ),
          const SizedBox(height: 40),

          ClipRRect(
            borderRadius: BorderRadius.circular(22),
            child: Image.asset(
              "src/content/team/images/equipo.jpg",
              width: 900,
              height: 350,
              fit: BoxFit.cover,
            ),
          ),
        ],
      ),
    );
  }
}

//
// ------------------------------------------------------------
//  LINEA DEL TIEMPO PREMIUM
// ------------------------------------------------------------
class _LineaTiempoPremium extends StatelessWidget {
  const _LineaTiempoPremium();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 30),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(26),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 22,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Línea del Tiempo del Proyecto",
            style: TextStyle(
              fontFamily: "Montserrat",
              fontSize: 30,
              fontWeight: FontWeight.bold,
              color: Color(0xFF264653),
            ),
          ),
          const SizedBox(height: 30),

          _item("2024", "Inicio del Proyecto",
              "Se planteó SkinSpectrum como solución para diagnosticar todo tipo de piel con apoyo de IA."),
          _item("2024", "Entrenamiento del Modelo CNN",
              "Entrenado en TensorFlow con miles de imágenes dermatológicas."),
          _item("2024–2025", "Desarrollo de la App y Web",
              "Construcción del panel web y la app en Flutter para médicos y pacientes."),
          _item("2025", "Integración con Firebase y Vertex AI",
              "Modelo desplegado en la nube y conectado al flujo clínico."),
        ],
      ),
    );
  }

  Widget _item(String year, String title, String desc) {
    return Container(
      margin: const EdgeInsets.only(bottom: 26),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            margin: const EdgeInsets.only(top: 6),
            width: 14,
            height: 14,
            decoration: const BoxDecoration(
              color: Color(0xFF2A9D8F),
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 18),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "$year — $title",
                  style: const TextStyle(
                    fontFamily: "Montserrat",
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF264653),
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  desc,
                  style: const TextStyle(
                    fontFamily: "Montserrat",
                    fontSize: 15,
                    height: 1.5,
                    color: Colors.black87,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

//
// ------------------------------------------------------------
//  MISIÓN / VISIÓN / VALORES
// ------------------------------------------------------------
class _MisionVisionValores extends StatelessWidget {
  const _MisionVisionValores();

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 30,
      runSpacing: 30,
      alignment: WrapAlignment.center,
      children: const [
        _InfoCard(
          title: "Misión",
          text:
              "Brindar una herramienta accesible y precisa que apoye la detección temprana del cáncer de piel en todo tipo de tonos mediante inteligencia artificial.",
        ),
        _InfoCard(
          title: "Visión",
          text:
              "Convertirnos en la plataforma líder en análisis dermatológico digital inclusivo, confiable y accesible.",
        ),
        _InfoCard(
          title: "Valores",
          text:
              "• Inclusión\n• Innovación\n• Ética\n• Responsabilidad\n• Precisión Científica",
        ),
      ],
    );
  }
}

class _InfoCard extends StatelessWidget {
  final String title;
  final String text;

  const _InfoCard({
    required this.title,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 320,
      height: 260, // ← mantiene TODAS IGUALES
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 28),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontFamily: "Montserrat",
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Color(0xFF2A9D8F), // Verde turquesa institucional
            ),
          ),
          const SizedBox(height: 14),
          Expanded(
            child: Text(
              text,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontFamily: "Montserrat",
                fontSize: 15,
                height: 1.45,
                color: Colors.black.withOpacity(0.75),
              ),
            ),
          ),
        ],
      ),
    );
  }
}


//
// ------------------------------------------------------------
//  EQUIPO PREMIUM
// ------------------------------------------------------------
class _NuestroEquipo extends StatelessWidget {
  const _NuestroEquipo();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Text(
          "Nuestro Equipo",
          style: TextStyle(
            fontFamily: "Montserrat",
            fontSize: 36,
            fontWeight: FontWeight.bold,
            color: Color(0xFF264653),
          ),
        ),
        const SizedBox(height: 10),
        const Text(
          "Las mentes detrás de SkinSpectrum",
          style: TextStyle(
            fontFamily: "Montserrat",
            fontSize: 16,
            color: Colors.black54,
          ),
        ),
        const SizedBox(height: 40),

        Wrap(
          spacing: 30,
          runSpacing: 30,
          alignment: WrapAlignment.center,
          children: const [
            _TeamCard(
              image: "src/content/team/images/milian.png",
              name: "Jose de Jesús Milian Ribera",
              role:
                  "Desarrollador de IA y arquitecto de la app móvil y backend.",
            ),
            _TeamCard(
              image: "src/content/team/images/ruby.png",
              name: "Diana Ruby Ojeda Colohua",
              role:
                  "Investigadora principal en dermatología y documentación científica.",
            ),
            _TeamCard(
              image: "src/content/team/images/angelica.png",
              name: "Angélica Lagunes Serna",
              role: "Encargada de documentación y análisis de QA.",
            ),
            _TeamCard(
              image: "src/content/team/images/lalo.png",
              name: "Eduardo Morales Morales",
              role:
                  "Desarrollador web y conexión con base de datos para plataforma médica.",
            ),
            _TeamCard(
              image: "src/content/team/images/eder.png",
              name: "Eder Aldez",
              role: "Inspiración y apoyo conceptual del proyecto.",
            ),
          ],
        ),
      ],
    );
  }
}

class _TeamCard extends StatefulWidget {
  final String image;
  final String name;
  final String role;

  const _TeamCard({
    required this.image,
    required this.name,
    required this.role,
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
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        width: 260,
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.55),
          borderRadius: BorderRadius.circular(22),
          border: Border.all(
            color: hover
                ? const Color(0xFF2A9D8F).withOpacity(0.5)
                : Colors.white.withOpacity(0.3),
          ),
          boxShadow: [
            BoxShadow(
              color: hover
                  ? const Color(0xFF2A9D8F).withOpacity(0.3)
                  : Colors.black.withOpacity(0.05),
              blurRadius: hover ? 22 : 12,
              offset: Offset(0, hover ? 10 : 4),
            ),
          ],
        ),
        child: Column(
          children: [
            TweenAnimationBuilder<double>(
              tween: Tween(begin: 1, end: hover ? 1.08 : 1),
              duration: const Duration(milliseconds: 200),
              builder: (_, scale, child) {
                return Transform.scale(
                  scale: scale,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(60),
                    child: Image.asset(
                      widget.image,
                      height: 95,
                      width: 95,
                      fit: BoxFit.cover,
                    ),
                  ),
                );
              },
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
              style: TextStyle(
                fontFamily: "Montserrat",
                fontSize: 14,
                height: 1.4,
                color: Colors.black.withOpacity(0.75),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

//
//
// ------------------------------------------------------------
//  FOOTER FULL-WIDTH PREMIUM (MOSTAZA + LETRAS OSCURAS)
// ------------------------------------------------------------
class _FooterFullWidth extends StatelessWidget {
  const _FooterFullWidth();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: const Color(0xFFE9C46A), // Fondo mostaza
      padding: const EdgeInsets.symmetric(vertical: 60),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1200),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ---------- COLUMNA 1 ----------
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text(
                    "SkinSpectrum",
                    style: TextStyle(
                      color: Color(0xFF264653), // Título oscuro
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      fontFamily: "Montserrat",
                    ),
                  ),
                  SizedBox(height: 16),
                  Text(
                    "Diagnóstico dermatológico",
                    style: TextStyle(
                      color: Color(0xFF1A1A1A), // Texto
                      fontSize: 15,
                    ),
                  ),
                  Text(
                    "Inteligencia artificial para salud",
                    style: TextStyle(
                      color: Color(0xFF1A1A1A),
                      fontSize: 15,
                    ),
                  ),
                ],
              ),

              // ---------- COLUMNA 2 ----------
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text(
                    "Navegación",
                    style: TextStyle(
                      color: Color(0xFF264653),
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      fontFamily: "Montserrat",
                    ),
                  ),
                  SizedBox(height: 16),
                  Text("Inicio",
                      style: TextStyle(color: Color(0xFF1A1A1A), fontSize: 15)),
                  Text("Nosotros",
                      style: TextStyle(color: Color(0xFF1A1A1A), fontSize: 15)),
                  Text("Doctores",
                      style: TextStyle(color: Color(0xFF1A1A1A), fontSize: 15)),
                  Text("Contacto",
                      style: TextStyle(color: Color(0xFF1A1A1A), fontSize: 15)),
                ],
              ),

              // ---------- COLUMNA 3 ----------
              Column(
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [
    const Text(
      "Legal",
      style: TextStyle(
        color: Color(0xFF264653),
        fontSize: 18,
        fontWeight: FontWeight.bold,
        fontFamily: "Montserrat",
      ),
    ),
    const SizedBox(height: 16),

    // 👉 AVISO DE PRIVACIDAD (abre modal)
    GestureDetector(
      onTap: () {
        showDialog(
          context: context,
          builder: (_) => const PrivacyModal(),
        );
      },
      child: const Text(
        "Aviso de privacidad",
        style: TextStyle(
          color: Color(0xFF1A1A1A),
          fontSize: 15,
          decoration: TextDecoration.underline,
          fontFamily: "Montserrat",
        ),
      ),
    ),

    const SizedBox(height: 6),

    // 👉 TÉRMINOS DE SERVICIO (abre modal)
    GestureDetector(
      onTap: () {
        showDialog(
          context: context,
          builder: (_) => const TermsModal(),
        );
      },
      child: const Text(
        "Términos de servicio",
        style: TextStyle(
          color: Color(0xFF1A1A1A),
          fontSize: 15,
          decoration: TextDecoration.underline,
          fontFamily: "Montserrat",
        ),
      ),
    ),
  ],
)

            ],
          ),
        ),
      ),
    );
  }
}
