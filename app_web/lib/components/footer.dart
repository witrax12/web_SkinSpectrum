import 'package:flutter/material.dart';
import '../theme/colors.dart';
import 'privacy_modal.dart';
import 'terms_modal.dart';
import 'contact_modal.dart'; // 👈 importante

class Footer extends StatelessWidget {
  const Footer({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 70, horizontal: 80),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            AppColors.mostaza.withOpacity(0.95),
            AppColors.mostaza.withOpacity(0.90),
          ],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              // ----------------------------------------------------------
              //  COLUMNA IZQUIERDA (Marca)
              // ----------------------------------------------------------
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "SkinSpectrum",
                    style: TextStyle(
                      fontFamily: "Montserrat",
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: AppColors.azulProfundo,
                    ),
                  ),
                  const SizedBox(height: 14),
                  Text("Diagnóstico dermatológico",
                      style: TextStyle(
                        color: AppColors.azulProfundo.withOpacity(0.85),
                        fontSize: 15,
                      )),
                  const SizedBox(height: 6),
                  Text("IA aplicada a la salud",
                      style: TextStyle(
                        color: AppColors.azulProfundo.withOpacity(0.85),
                        fontSize: 15,
                      )),
                ],
              ),

              // ----------------------------------------------------------
              //  COLUMNA NAVEGACIÓN
              // ----------------------------------------------------------
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const _FooterTitle("Navegación"),

                  _FooterButton(
                    text: "Inicio",
                    onTap: () => Navigator.pushNamed(context, '/'),
                  ),

                  _FooterButton(
                    text: "Nosotros",
                    onTap: () => Navigator.pushNamed(context, '/nosotros'),
                  ),

                  _FooterButton(
                    text: "Contacto",
                    onTap: () {
                      showDialog(
                        context: context,
                        barrierDismissible: true,
                        builder: (_) => const ContactModal(),
                      );
                    },
                  ),
                ],
              ),

              // ----------------------------------------------------------
              //  COLUMNA LEGAL (NO SE BORRA)
              // ----------------------------------------------------------
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const _FooterTitle("Legal"),

                  _FooterButton(
                    text: "Aviso de privacidad",
                    onTap: () {
                      showDialog(
                        context: context,
                        builder: (_) => const PrivacyModal(),
                      );
                    },
                  ),

                  _FooterButton(
                    text: "Términos de servicio",
                    onTap: () {
                      showDialog(
                        context: context,
                        builder: (_) => const TermsModal(),
                      );
                    },
                  ),
                ],
              ),
            ],
          ),

          const SizedBox(height: 40),
          Divider(
            color: AppColors.azulProfundo.withOpacity(0.25),
            thickness: 1,
          ),
          const SizedBox(height: 16),

          Text(
            "© 2025 SkinSpectrum · Todos los derechos reservados",
            style: TextStyle(
              color: AppColors.azulProfundo.withOpacity(0.75),
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}

// ----------------------------------------------------------
// TITULO
// ----------------------------------------------------------
class _FooterTitle extends StatelessWidget {
  final String text;
  const _FooterTitle(this.text);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Text(
        text,
        style: TextStyle(
          fontFamily: "Montserrat",
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: AppColors.azulProfundo,
        ),
      ),
    );
  }
}

// ----------------------------------------------------------
// BOTÓN CLICKEABLE
// ----------------------------------------------------------
class _FooterButton extends StatefulWidget {
  final String text;
  final VoidCallback onTap;

  const _FooterButton({required this.text, required this.onTap});

  @override
  State<_FooterButton> createState() => _FooterButtonState();
}

class _FooterButtonState extends State<_FooterButton> {
  bool hover = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => hover = true),
      onExit: (_) => setState(() => hover = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedDefaultTextStyle(
          duration: const Duration(milliseconds: 180),
          style: TextStyle(
            fontSize: 15,
            fontFamily: "Montserrat",
            color: hover
                ? AppColors.azulProfundo
                : AppColors.azulProfundo.withOpacity(0.75),
            decoration: TextDecoration.underline,
          ),
          child: Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Text(widget.text),
          ),
        ),
      ),
    );
  }
}
