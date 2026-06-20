import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'training_program_option_card.dart';

class TrainingProgramOptionsList extends StatelessWidget {
  const TrainingProgramOptionsList({
    super.key,
    required this.options,
    required this.selectedIndex,
    required this.onOptionSelected,
  });

  final List<TrainingProgramOption> options;
  final int selectedIndex;
  final ValueChanged<int> onOptionSelected;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (int index = 0; index < options.length; index++) ...[
          TrainingProgramOptionCard(
            option: options[index],
            isSelected: selectedIndex == index,
            onTap: () => onOptionSelected(index),
          ),
          if (index != options.length - 1) SizedBox(height: 16.sp),
        ],
      ],
    );
  }
}
