import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mediverse/core/app_colors.dart';

class CustomTimePicker extends StatefulWidget {
  final bool isTime;
  const CustomTimePicker({super.key, required this.isTime});

  @override
  CustomTimePickerState createState() => CustomTimePickerState();
}

class CustomTimePickerState extends State<CustomTimePicker> {
  DateTime? selectedDate;
  TimeOfDay? selectedTime;

  String _getDisplayText(BuildContext context) {
    if (!widget.isTime) {
      return selectedDate != null
          ? "${selectedDate!.day}/${selectedDate!.month}/${selectedDate!.year}"
          : " ";
    } else {
      return selectedTime != null ? selectedTime!.format(context) : " ";
    }
  }

  Future<void> _pickDate() async {
    final now = DateTime.now();

    if (selectedDate != null &&
        selectedDate!.isBefore(DateTime(now.year, now.month, now.day))) {
      selectedDate = null;
    }

    final picked = await showDatePicker(
      context: context,
      initialDate: selectedDate ?? now,
      firstDate: DateTime(1950),
      lastDate: now,
      useRootNavigator: true,
    );

    if (picked != null) {
      setState(() => selectedDate = picked);
    }
  }

  Future<void> _pickTime() async {
    final picked = await showTimePicker(
      context: context,
      initialTime: selectedTime ?? const TimeOfDay(hour: 9, minute: 0),
      useRootNavigator: true,
    );
    if (picked != null) {
      setState(() => selectedTime = picked);
    }
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: widget.isTime ? _pickTime : _pickDate,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 2.w, vertical: 8.h),
        decoration: BoxDecoration(
          border: Border.all(color: AppColors.primary, width: 1),
          color: AppColors.white,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              _getDisplayText(context),
              style: TextStyle(fontSize: 16.sp, color: AppColors.primary),
            ),
            const Icon(Icons.arrow_drop_down, color: AppColors.primary),
          ],
        ),
      ),
    );
  }
}
