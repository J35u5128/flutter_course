import 'package:flutter/material.dart';
import 'package:imc_calculator/core/app_colors.dart';
import 'package:imc_calculator/core/app_styles.dart';

class ImcResultScreen extends StatelessWidget {
  final double height;
  final int weight;
  const ImcResultScreen({
    super.key,
    required this.height,
    required this.weight,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text('IMC Result'),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
      ),
      body: bodyResult(context),
    );
  }

  Padding bodyResult(BuildContext context) {
    double fixedHeight = height / 100;
    double imc = weight / (fixedHeight * fixedHeight);
    return Padding(
      padding: const EdgeInsets.all(108.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            "Tu resultado es:",
            style: TextStyle(
              fontSize: 38,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(
                top: 32,
                bottom: 32,
              ),
              child: Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: AppColors.backgroundComponent,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Text(getTitleByIMC(imc), style: TextStyle(fontSize: 30, fontWeight: FontWeight.w600, color: getColorByIMC(imc))),
                    Text(
                      "IMC: ${imc.toStringAsFixed(2)}",
                      style: TextStyle(
                        fontSize: 56,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    Text(getDescriptionByIMC(imc), style: TextStyle(fontSize: 26, color: Colors.white, fontWeight: FontWeight.w400)),
                  ],
                ),
              ),
            ),
          ),
          SizedBox(
            width: double.infinity,
            height: 60,
            child: ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
              },
              style: ButtonStyle(
                shape: WidgetStateProperty.all(
                  RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                ),
                backgroundColor: WidgetStateProperty.all(AppColors.primary),
              ),
              child: Text("Finalizar", style: TextStyles.bodyText),
            ),
          ),
        ],
      ),
    );
  }
  
  Color? getColorByIMC(double imc) {
    if (imc < 18.5) {
      return Colors.yellow;
    } else if (imc >= 18.5 && imc < 25) {
      return Colors.green;
    } else if (imc >= 25 && imc < 30) {
      return Colors.orange;
    } else {
      return Colors.red;
    }
  }

  String getTitleByIMC(double imc) {
    if (imc < 18.5) {
      return "Bajo peso";
    } else if (imc >= 18.5 && imc < 25) {
      return "Peso normal";
    } else if (imc >= 25 && imc < 30) {
      return "Sobrepeso";
    } else {
      return "Obesidad";
    }
  }
  
  String getDescriptionByIMC(double imc) {
    if (imc < 18.5) {
      return "Tu IMC está por debajo del rango normal.";
    } else if (imc >= 18.5 && imc < 25) {
      return "Tu IMC está dentro del rango normal.";
    } else if (imc >= 25 && imc < 30) {
      return "Tu IMC indica sobrepeso.";
    } else {
      return "Tu IMC indica obesidad.";
    }
  }

}
