import 'dart:ui';
import 'package:flutter/material.dart';

class DoctorInfoModal extends StatelessWidget {
  final Map<String, dynamic> doctor;

  const DoctorInfoModal({
    super.key,
    required this.doctor,
  });

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(28),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 18, sigmaY: 18),
          child: Container(
            padding: const EdgeInsets.all(35),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.13),
              borderRadius: BorderRadius.circular(28),
              border: Border.all(
                color: Colors.white.withOpacity(0.25),
                width: 1.4,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.25),
                  blurRadius: 18,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // -----------------------------------------------------
                // TÍTULO + CERRAR
                // -----------------------------------------------------
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      doctor["name"] ?? "Doctor",
                      style: const TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                        fontFamily: "Montserrat",
                      ),
                    ),
                    InkWell(
                      onTap: () => Navigator.pop(context),
                      child: Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.25),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.close_rounded,
                          color: Colors.white,
                          size: 26,
                        ),
                      ),
                    )
                  ],
                ),

                const SizedBox(height: 20),

                buildInfo("Especialidad", doctor["specialty"]),
                buildInfo("Cédula", doctor["cedula"]),
                buildInfo("Dirección", doctor["address"]),
                buildInfo("Horario", doctor["schedule"]),
                buildInfo("Teléfono", doctor["phone"]),
                buildInfo("Descripción", doctor["description"]),
                buildInfo("Rating", "${doctor["rating"]} ⭐"),

                const SizedBox(height: 30),

                // -----------------------------------------------------
                // BOTÓN CONTACTAR
                // -----------------------------------------------------
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFE76F51),
                      padding: const EdgeInsets.symmetric(
                          vertical: 15, horizontal: 20),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                      shadowColor: const Color(0xFFE76F51).withOpacity(0.4),
                      elevation: 8,
                    ),
                    child: const Text(
                      "Contactar médico",
                      style: TextStyle(
                        fontSize: 17,
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontFamily: "Montserrat",
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget buildInfo(String title, String? value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              color: Colors.white.withOpacity(0.85),
              fontSize: 14,
              fontWeight: FontWeight.w600,
              fontFamily: "Montserrat",
            ),
          ),
          const SizedBox(height: 3),
          Text(
            value ?? "No disponible",
            style: const TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontFamily: "Montserrat",
            ),
          ),
        ],
      ),
    );
  }
}
