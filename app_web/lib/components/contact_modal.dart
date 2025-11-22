import 'dart:ui';
import 'package:flutter/material.dart';

class ContactModal extends StatefulWidget {
  const ContactModal({super.key});

  @override
  State<ContactModal> createState() => _ContactModalState();
}

class _ContactModalState extends State<ContactModal> {
  final _formKey = GlobalKey<FormState>();

  final nameCtrl = TextEditingController();
  final emailCtrl = TextEditingController();
  final messageCtrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      elevation: 0,
      insetPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
      child: _glassContainer(context),
    );
  }

  // ---------------------------------------------------------
  // GLASS CONTAINER ESTÉTICO
  // ---------------------------------------------------------
  Widget _glassContainer(BuildContext context) {
    return Center(
      child: ClipRRect(
        borderRadius: BorderRadius.circular(30),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 18, sigmaY: 18),
          child: Container(
            width: 600,
            padding: const EdgeInsets.all(35),
            decoration: BoxDecoration(
              color: const Color(0xFF2A9D8F).withOpacity(0.18),
              borderRadius: BorderRadius.circular(30),
              border: Border.all(color: Colors.white.withOpacity(0.28)),
              boxShadow: [
                BoxShadow(
                  blurRadius: 20,
                  offset: const Offset(0, 8),
                  color: const Color(0xFF2A9D8F).withOpacity(0.25),
                )
              ],
            ),
            child: Form(
              key: _formKey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  _buildHeader(context),
                  const SizedBox(height: 18),

                  _inputField(
                    "Nombre completo",
                    nameCtrl,
                    validator: (v) =>
                        v!.trim().isEmpty ? "Este campo es obligatorio" : null,
                  ),
                  const SizedBox(height: 18),

                  _inputField(
                    "Correo electrónico",
                    emailCtrl,
                    validator: (v) {
                      if (v == null || v.trim().isEmpty) {
                        return "Este campo es obligatorio";
                      }
                      final emailReg = RegExp(
                          r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
                      if (!emailReg.hasMatch(v)) return "Correo inválido";
                      return null;
                    },
                  ),
                  const SizedBox(height: 18),

                  _inputField(
                    "Mensaje",
                    messageCtrl,
                    maxLines: 5,
                    validator: (v) =>
                        v!.trim().isEmpty ? "Este campo es obligatorio" : null,
                  ),
                  const SizedBox(height: 28),

                  _submitButton(context),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  // ---------------------------------------------------------
  // HEADER
  // ---------------------------------------------------------
  Widget _buildHeader(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const Text(
          "Hablemos",
          style: TextStyle(
            fontFamily: "Montserrat",
            fontSize: 28,
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        InkWell(
          onTap: () => Navigator.pop(context),
          child: Container(
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.25),
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.close_rounded,
                color: Colors.white, size: 26),
          ),
        )
      ],
    );
  }

  // ---------------------------------------------------------
  // INPUT FIELD ESTILO GLASS
  // ---------------------------------------------------------
  Widget _inputField(
    String hint,
    TextEditingController controller, {
    int maxLines = 1,
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: controller,
      maxLines: maxLines,
      validator: validator,
      style: const TextStyle(
        fontFamily: "Montserrat",
        color: Colors.white,
      ),
      decoration: InputDecoration(
        filled: true,
        fillColor: Colors.white.withOpacity(0.10),
        hintText: hint,
        hintStyle: TextStyle(
          color: Colors.white.withOpacity(0.70),
          fontFamily: "Montserrat",
        ),
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(
            color: Colors.white.withOpacity(0.35),
            width: 1.2,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(
            color: Colors.white,
            width: 1.4,
          ),
        ),
      ),
    );
  }

  // ---------------------------------------------------------
  // BOTÓN — incluye validación y notificación elegante
  // ---------------------------------------------------------
  Widget _submitButton(BuildContext context) {
    return GestureDetector(
      onTap: () {
        if (!_formKey.currentState!.validate()) return;

        _showSuccessDialog(context);
      },
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          padding: const EdgeInsets.symmetric(horizontal: 35, vertical: 14),
          decoration: BoxDecoration(
            color: const Color(0xFFE76F51),
            borderRadius: BorderRadius.circular(14),
            boxShadow: [
              BoxShadow(
                blurRadius: 12,
                offset: const Offset(0, 5),
                color: const Color(0xFFE76F51).withOpacity(0.45),
              )
            ],
          ),
          child: const Text(
            "Enviar mensaje",
            style: TextStyle(
              fontFamily: "Montserrat",
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }

  // ---------------------------------------------------------
  // ALERTA GLASS BONITA
  // ---------------------------------------------------------
  void _showSuccessDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (_) => Dialog(
        backgroundColor: Colors.transparent,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(22),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 14, sigmaY: 14),
            child: Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: const Color(0xFF2A9D8F).withOpacity(0.20),
                borderRadius: BorderRadius.circular(22),
                border: Border.all(color: Colors.white.withOpacity(0.35)),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text(
                    "Mensaje enviado",
                    style: TextStyle(
                      fontFamily: "Montserrat",
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 14),
                  const Text(
                    "Gracias por comunicarte con nosotros.\nTe responderemos lo antes posible.",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontFamily: "Montserrat",
                      height: 1.4,
                      fontSize: 15,
                      color: Colors.white70,
                    ),
                  ),
                  const SizedBox(height: 18),
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 20, vertical: 10),
                      decoration: BoxDecoration(
                        color: const Color(0xFFE9C46A),
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: const Text(
                        "Cerrar",
                        style: TextStyle(
                          fontFamily: "Montserrat",
                          color: Color(0xFF264653),
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  )
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
