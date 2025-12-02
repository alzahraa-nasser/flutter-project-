import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mediverse/core/app_colors.dart';

class CustomGenderDropDownMenu extends StatefulWidget {
  final ValueChanged<String>? onChanged;

  const CustomGenderDropDownMenu({super.key, this.onChanged});

  @override
  State<CustomGenderDropDownMenu> createState() => _CustomDropdownmenuState();
}

class _CustomDropdownmenuState extends State<CustomGenderDropDownMenu> {
  final List<String> genders = ['male', 'female'];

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
          data: Theme.of(context).copyWith(
            canvasColor:
                AppColors.white, 
          ),
          child: DropdownButton<String>(
            value: selectedGrade,
            hint: Text(" ", style: TextStyle(color: AppColors.primary)),

            isExpanded: true,
            icon: const Icon(Icons.arrow_drop_down),
            items: genders
                .map(
                  (String gender) => DropdownMenuItem<String>(
                    value: gender,
                    child: Text(
                      gender,
                      style: TextStyle(
                        color: AppColors.primary,
                        fontSize: 14.sp,
                      ),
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
