import 'dart:ui';
import 'package:flutter/material.dart';
import '../theme/colors.dart';

class TermsModal extends StatelessWidget {
  const TermsModal({super.key});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: const EdgeInsets.symmetric(horizontal: 40, vertical: 40),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(30),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 25, sigmaY: 25),
          child: Container(
            width: 900,
            padding: const EdgeInsets.all(40),
            decoration: BoxDecoration(
              color: AppColors.verdeTurquesa.withOpacity(0.18),
              borderRadius: BorderRadius.circular(30),
              border: Border.all(
                color: Colors.white.withOpacity(0.40),
                width: 1.5,
              ),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      "Términos de Servicio",
                      style: TextStyle(
                        fontFamily: "Montserrat",
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: Container(
                        padding: const EdgeInsets.all(6),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.25),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(Icons.close_rounded, color: Colors.white),
                      ),
                    )
                  ],
                ),

                const SizedBox(height: 25),

                const Text(
                  "El uso de SkinSpectrum implica la aceptación de nuestros términos. "
                  "El diagnóstico asistido es un apoyo médico y no reemplaza la valoración profesional.",
                  style: TextStyle(
                    fontSize: 17,
                    height: 1.5,
                    fontFamily: "Montserrat",
                    color: Colors.white,
                  ),
                ),

                const SizedBox(height: 20),

                const Text(
                  "Los resultados dependen de la calidad de la imagen y las condiciones de captura. "
                  "SkinSpectrum se reserva el derecho de actualizar estos términos en cualquier momento.",
                  style: TextStyle(
                    fontSize: 17,
                    height: 1.5,
                    fontFamily: "Montserrat",
                    color: Colors.white,
                  ),
                ),

                const SizedBox(height: 35),

                Align(
                  alignment: Alignment.bottomRight,
                  child: GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: const Text(
                      "Cerrar",
                      style: TextStyle(
                        color: Color(0xFFE76F51),
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        fontFamily: "Montserrat",
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
