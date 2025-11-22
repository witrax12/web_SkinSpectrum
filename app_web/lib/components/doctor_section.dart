import 'package:flutter/material.dart';
import '../theme/colors.dart';
import 'doctor_application_modal.dart';

class DoctorSection extends StatelessWidget {
  const DoctorSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 80, horizontal: 60),
      color: AppColors.azulProfundo,
      child: Column(
        children: [
          const Text(
            "¿ERES DERMATÓLOGO?",
            style: TextStyle(
              color: AppColors.mostaza,
              fontWeight: FontWeight.bold,
              fontSize: 16,
              fontFamily: "Montserrat",
            ),
          ),
          const SizedBox(height: 10),

          const Text(
            "Únete a la red de especialistas SkinSpectrum",
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.white,
              fontSize: 32,
              fontWeight: FontWeight.bold,
              fontFamily: "Montserrat",
            ),
          ),

          const SizedBox(height: 20),

          const SizedBox(
            width: 600,
            child: Text(
              "Colabora con diagnósticos dermatológicos asistidos por IA. "
              "Forma parte de una comunidad médica enfocada en salud e innovación.",
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.white70,
                fontSize: 18,
                fontFamily: "Montserrat",
              ),
            ),
          ),

          const SizedBox(height: 35),

          MouseRegion(
            cursor: SystemMouseCursors.click,
            child: GestureDetector(
              onTap: () {
                showDialog(
                  context: context,
                  barrierDismissible: true,
                  barrierColor: Colors.black54,
                  builder: (context) => const DoctorApplicationModal(),
                );
              },
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 250),
                padding: const EdgeInsets.symmetric(
                    horizontal: 30, vertical: 16),
                decoration: BoxDecoration(
                  color: AppColors.verdeTurquesa,   // ✔ REEMPLAZADO
                  borderRadius: BorderRadius.circular(30),
                  boxShadow: [
                    BoxShadow(
                      blurRadius: 12,
                      offset: const Offset(0, 6),
                      color: AppColors.verdeTurquesa.withOpacity(0.5),
                    ),
                  ],
                ),
                child: const Text(
                  "Postularme como especialista",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontFamily: "Montserrat",
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
