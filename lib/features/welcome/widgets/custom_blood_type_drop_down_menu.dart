import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mediverse/core/app_colors.dart';

class CustomBloodTypeDropDownMenu extends StatefulWidget {
  final ValueChanged<String>? onChanged;

  const CustomBloodTypeDropDownMenu({super.key, this.onChanged});

  @override
  State<CustomBloodTypeDropDownMenu> createState() =>
      _CustomDropdownmenuState();
}

class _CustomDropdownmenuState extends State<CustomBloodTypeDropDownMenu> {
  final List<String> bloodTypes = [
    "A+",
    "A-",
    "B+",
    "B-",
    "AB+",
    "AB-",
    "O+",
    "O-",
  ];

  String? selectedGrade;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: AppColors.white,
        border: Border.all(color: AppColors.secondary),
        borderRadius: BorderRadius.circular(12),
      ),
      child: DropdownButtonHideUnderline(
        child: Theme(
          data: Theme.of(context).copyWith(canvasColor: AppColors.white),
          child: DropdownButton<String>(
            value: selectedGrade,
            hint: Text(
              " ",
              style: TextStyle(color: AppColors.primary, fontSize: 10.sp),
            ),

            isExpanded: true,
            icon: const Icon(Icons.arrow_drop_down),
            items: bloodTypes
                .map(
                  (String bloodType) => DropdownMenuItem<String>(
                    value: bloodType,
                    child: Text(
                      bloodType,
                      style: TextStyle(color: AppColors.primary),
                    ),
                  ),
                )
                .toList(),
            onChanged: (String? newValue) {
              setState(() => selectedGrade = newValue);
              if (widget.onChanged != null && newValue != null) {
                widget.onChanged!(newValue);
              }
            },
          ),
        ),
      ),
    );
  }
}
