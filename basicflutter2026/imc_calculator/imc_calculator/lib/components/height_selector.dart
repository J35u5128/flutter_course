import 'package:flutter/material.dart';
import 'package:imc_calculator/core/app_colors.dart';
import 'package:imc_calculator/core/app_styles.dart';

class HeightSelector extends StatefulWidget {
  final double selectedHeight;
  final Function(double) onHeightChanged;
  const HeightSelector({super.key, required this.selectedHeight, required this.onHeightChanged});

  @override
  State<HeightSelector> createState() => _HeightSelectorState();
}

class _HeightSelectorState extends State<HeightSelector> {
  
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 16.0, right: 16.0),
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.backgroundComponent,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 8.0),
              child: Text('Altura'.toUpperCase(), style: TextStyles.bodyText,),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(widget.selectedHeight.toInt().toString(), style: TextStyles.bodyText,),
                const SizedBox(width: 8,),
                Text('cm', style: TextStyles.bodyText,),
              ],
            ),
            Slider(
              value: widget.selectedHeight,
              min: 150,
              max: 220,
              onChanged: (value) {
                widget.onHeightChanged(value);
              },
            ),
          ],
        ),
      ),
    );
  }
}