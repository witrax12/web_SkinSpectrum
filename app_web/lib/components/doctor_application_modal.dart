import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';

class DoctorApplicationModal extends StatefulWidget {
  const DoctorApplicationModal({super.key});

  @override
  State<DoctorApplicationModal> createState() => _DoctorApplicationModalState();
}

class _DoctorApplicationModalState extends State<DoctorApplicationModal> {
  final _formKey = GlobalKey<FormState>();

  // 📂 Archivo PDF obligatorio
  String? cedulaPDF;

  // 📝 Controladores
  final nameCtrl = TextEditingController();
  final specialtyCtrl = TextEditingController();
  final phoneCtrl = TextEditingController();
  final addressCtrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
      elevation: 0,
      child: _glassContainer(context),
    );
  }

  Widget _glassContainer(BuildContext context) {
  return Center(
    child: ClipRRect(
      borderRadius: BorderRadius.circular(30),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 18, sigmaY: 18),
        child: Container(
          width: 600,
          padding: const EdgeInsets.all(35),

          // 🔥 Nuevo diseño glass verde turquesa
          decoration: BoxDecoration(
            color: const Color(0xFF2A9D8F).withOpacity(0.18), // Verde glass
            borderRadius: BorderRadius.circular(30),
            border: Border.all(
              color: Colors.white.withOpacity(0.28),
              width: 1.3,
            ),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFF2A9D8F).withOpacity(0.28),
                blurRadius: 28,
                offset: const Offset(0, 12),
              )
            ],
          ),

          child: Form(
            key: _formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                _buildHeader(context),
                const SizedBox(height: 25),

                _input("Nombre completo", nameCtrl),
                const SizedBox(height: 14),

                _input("Especialidad (obligatoria)", specialtyCtrl, requiredField: true),
                const SizedBox(height: 14),

                _phoneInput(),
                const SizedBox(height: 14),

                _input("Ubicación / Dirección de clínica", addressCtrl),
                const SizedBox(height: 20),

                _pdfPicker(),
                const SizedBox(height: 30),

                _submitButton(),
              ],
            ),
          ),
        ),
      ),
    ),
  );
}

  // ------------------------------
  // 🔵 HEADER
  // ------------------------------
  Widget _buildHeader(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const Text(
          "Solicitud de Médico",
          style: TextStyle(
            color: Colors.white,
            fontFamily: "Montserrat",
            fontSize: 28,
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
            child: const Icon(Icons.close_rounded, color: Colors.white),
          ),
        )
      ],
    );
  }

  // ------------------------------
  // 🔵 INPUT GENERAL
  // ------------------------------
  Widget _input(String hint, TextEditingController controller,
      {bool requiredField = true}) {
    return TextFormField(
      controller: controller,
      validator: (v) {
        if (requiredField && v!.trim().isEmpty) {
          return "Este campo es obligatorio";
        }
        return null;
      },
      style: const TextStyle(color: Colors.white),
      decoration: _decoration(hint),
    );
  }

  // ------------------------------
  // 🔵 INPUT TELÉFONO — SOLO 10 DÍGITOS
  // ------------------------------
  Widget _phoneInput() {
    return TextFormField(
      controller: phoneCtrl,
      keyboardType: TextInputType.number,
      maxLength: 10,
      validator: (v) {
        if (v == null || v.isEmpty) return "El número es obligatorio";
        if (v.length != 10) return "Debe tener exactamente 10 dígitos";
        if (!RegExp(r'^[0-9]+$').hasMatch(v)) return "Solo números permitidos";
        return null;
      },
      style: const TextStyle(color: Colors.white),
      decoration: _decoration("Número telefónico").copyWith(counterText: ""),
    );
  }

  InputDecoration _decoration(String hint) {
    return InputDecoration(
      filled: true,
      fillColor: Colors.white.withOpacity(0.10),
      hintText: hint,
      hintStyle: TextStyle(color: Colors.white.withOpacity(0.70)),
      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide(color: Colors.white.withOpacity(0.35)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: Colors.white),
      ),
    );
  }

  // ------------------------------
  // 🔵 PICKER DE CÉDULA PDF (OBLIGATORIA)
  // ------------------------------
  Widget _pdfPicker() {
    return GestureDetector(
      onTap: () async {
        final result = await FilePicker.platform.pickFiles(
          type: FileType.custom,
          allowedExtensions: ["pdf"],
        );
        if (result != null) {
          setState(() => cedulaPDF = result.files.single.name);
        }
      },
      child: _pickerBase(
        icon: Icons.picture_as_pdf,
        text: cedulaPDF ?? "Subir cédula profesional (PDF) *",
        isSelected: cedulaPDF != null,
      ),
    );
  }

  Widget _pickerBase({
    required IconData icon,
    required String text,
    required bool isSelected,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.10),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.white.withOpacity(0.35)),
      ),
      child: Row(
        children: [
          Icon(icon, color: Colors.white),
          const SizedBox(width: 12),
          Text(
            text,
            style: TextStyle(
              color: isSelected ? Colors.white : Colors.white70,
              fontFamily: "Montserrat",
            ),
          ),
        ],
      ),
    );
  }

  // ------------------------------
  // 🔵 ALERTA PREMIUM
  // ------------------------------
  void _showCedulaAlert() {
    showDialog(
      context: context,
      barrierColor: Colors.black.withOpacity(0.55),
      builder: (_) {
        return Center(
          child: ClipRRect(
            borderRadius: BorderRadius.circular(26),
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 18, sigmaY: 18),
              child: Container(
                width: 420,
                padding: const EdgeInsets.symmetric(horizontal: 26, vertical: 30),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.14),
                  borderRadius: BorderRadius.circular(26),
                  border: Border.all(color: Colors.white.withOpacity(0.25)),
                  boxShadow: [
                    BoxShadow(
                      blurRadius: 20,
                      offset: const Offset(0, 10),
                      color: Colors.black.withOpacity(0.30),
                    )
                  ],
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Falta la cédula",
                      style: TextStyle(
                        fontFamily: "Montserrat",
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFFE9C46A),
                      ),
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      "La cédula profesional (PDF) es obligatoria para continuar.",
                      style: TextStyle(
                        fontFamily: "Montserrat",
                        fontSize: 15,
                        height: 1.44,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 28),
                    Align(
                      alignment: Alignment.centerRight,
                      child: GestureDetector(
                        onTap: () => Navigator.pop(context),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 20, vertical: 10),
                          decoration: BoxDecoration(
                            color: const Color(0xFFE76F51),
                            borderRadius: BorderRadius.circular(14),
                            boxShadow: [
                              BoxShadow(
                                color: const Color(0xFFE76F51).withOpacity(0.4),
                                blurRadius: 12,
                                offset: const Offset(0, 6),
                              )
                            ],
                          ),
                          child: const Text(
                            "Entendido",
                            style: TextStyle(
                              fontFamily: "Montserrat",
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: Colors.white,
                            ),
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
      },
    );
  }

  // ------------------------------
  // 🔵 BOTÓN ENVIAR
  // ------------------------------
  Widget _submitButton() {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: () {
          if (!_formKey.currentState!.validate()) return;

          if (cedulaPDF == null) {
            _showCedulaAlert();
            return;
          }

          Navigator.pop(context);
        },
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
            "Enviar solicitud",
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
}
