import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:app_web/components/contact_modal.dart';

class NavBar extends StatefulWidget {
  const NavBar({super.key});

  @override
  State<NavBar> createState() => _NavBarState();
}

class _NavBarState extends State<NavBar> {
  double _opacity = 0.10;
  double _blur = 14;

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: 0,
      left: 0,
      right: 0,
      child: ClipRRect(
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: _blur, sigmaY: _blur),
          child: Stack(
            children: [
              // ---------------------------------------------------------
              // 🔵 CAPA DE OLAS
              // ---------------------------------------------------------
              SizedBox(
                height: 120,
                width: double.infinity,
                child: SvgPicture.string(
                  _waveSVG,
                  fit: BoxFit.cover,
                ),
              ),

              // ---------------------------------------------------------
              // 🔹 NAVBAR SUPERIOR (Glass + Transparente)
              // ---------------------------------------------------------
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 20),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(_opacity),
                  border: Border(
                    bottom: BorderSide(
                      color: Colors.white.withOpacity(0.20),
                      width: 1,
                    ),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _logoAnimated(),
                    Row(
                      children: [
                        _navItem(context, "Inicio", "/"),
                        const SizedBox(width: 28),
                        _navItem(context, "Nosotros", "/nosotros"),
                        const SizedBox(width: 28),
                        _contactButton(context),
                        const SizedBox(width: 28),
                        _loginButton(),
                      ],
                    )
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ---------------------------------------------------------
  // LOGO ANIMADO
  // ---------------------------------------------------------
  Widget _logoAnimated() {
    return TweenAnimationBuilder(
      tween: Tween<double>(begin: 0.85, end: 1),
      duration: const Duration(milliseconds: 800),
      curve: Curves.easeOutBack,
      builder: (_, value, __) {
        return Transform.scale(
          scale: value,
          child: const Text(
            "SkinSpectrum",
            style: TextStyle(
              fontFamily: "Montserrat",
              fontSize: 32,
              fontWeight: FontWeight.bold,
              color: Colors.white, // ← BLANCO FINAL
            ),
          ),
        );
      },
    );
  }

  // ---------------------------------------------------------
  // LINK NORMAL
  // ---------------------------------------------------------
  Widget _navItem(BuildContext context, String title, String route) {
    return InkWell(
      onTap: () => Navigator.pushNamed(context, route),
      child: Text(
        title,
        style: const TextStyle(
          fontFamily: "Montserrat",
          fontSize: 18,
          fontWeight: FontWeight.w600,
          color: Color(0xFF264653),
        ),
      ),
    );
  }

  // ---------------------------------------------------------
  // BOTÓN CONTÁCTANOS (MODAL)
  // ---------------------------------------------------------
  Widget _contactButton(BuildContext context) {
    return InkWell(
      onTap: () {
        showDialog(
          context: context,
          barrierDismissible: true,
          barrierColor: Colors.black.withOpacity(0.40),
          builder: (context) => const ContactModal(),
        );
      },
      child: const Text(
        "Contáctanos",
        style: TextStyle(
          fontFamily: "Montserrat",
          fontSize: 18,
          fontWeight: FontWeight.w600,
          color: Color(0xFF264653),
        ),
      ),
    );
  }

  // ---------------------------------------------------------
  // BOTÓN INICIAR SESIÓN
  // ---------------------------------------------------------
  Widget _loginButton() {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 12),
        decoration: BoxDecoration(
          color: const Color(0xFF2A9D8F),
          borderRadius: BorderRadius.circular(14),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFF2A9D8F).withOpacity(0.45),
              blurRadius: 12,
              offset: const Offset(0, 5),
            )
          ],
        ),
        child: const Text(
          "Iniciar Sesión",
          style: TextStyle(
            fontFamily: "Montserrat",
            fontSize: 16,
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}

// --------------------------------------------------------------------------
// SVG DE OLAS PROFESIONAL
// --------------------------------------------------------------------------
const String _waveSVG = '''
<svg viewBox="0 0 1440 320" xmlns="http://www.w3.org/2000/svg">
  <path fill="#264653" fill-opacity="1" d="M0,64L80,80C160,96,320,128,480,133.3C640,139,800,117,960,106.7C1120,96,1280,96,1360,96L1440,96L1440,0L1360,0C1280,0,1120,0,960,0C800,0,640,0,480,0C320,0,160,0,80,0L0,0Z"></path>
  <path fill="#304C89" fill-opacity="0.65" d="M0,128L80,144C160,160,320,192,480,208C640,224,800,224,960,213.3C1120,203,1280,181,1360,170.7L1440,160L1440,0L1360,0C1280,0,1120,0,960,0C800,0,640,0,480,0C320,0,160,0,80,0L0,0Z"></path>
  <path fill="#2A9D8F" fill-opacity="0.45" d="M0,192L80,208C160,224,320,256,480,250.7C640,245,800,203,960,192C1120,181,1280,203,1360,208L1440,213L1440,0L1360,0C1280,0,1120,0,960,0C800,0,640,0,480,0C320,0,160,0,80,0L0,0Z"></path>
</svg>
''';
