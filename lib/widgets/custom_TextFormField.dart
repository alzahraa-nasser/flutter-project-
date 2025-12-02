import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:mediverse/core/app_colors.dart';
import 'package:mediverse/widgets/custom_obsecure_icon.dart';

class CustomTextFormField extends StatefulWidget {
  final String? labelText;
  final String? hintText;
  final int? maxLines;
  final String? prefixIconPath;
  final IconData? prefixIcon;
  final bool? isObscureText;
  final Widget? suffixIcon;
  final TextEditingController? controller;
  final void Function(String)? onChanged;
  final String? Function(String?)? validator;

  final TextInputType? keyboardType;

  const CustomTextFormField({
    super.key,
    this.labelText,
    this.prefixIconPath,
    this.isObscureText,
    this.suffixIcon,
    this.controller,
    this.prefixIcon,
    this.maxLines,
    this.hintText,
    this.onChanged,
    this.validator,
    this.keyboardType,
  });

  @override
  State<CustomTextFormField> createState() => _CustomTextFormFieldState();
}

class _CustomTextFormFieldState extends State<CustomTextFormField> {
  final formkey = GlobalKey<FormState>();
  late bool isObscureText;

  @override
  void initState() {
    super.initState();
    isObscureText = widget.isObscureText ?? false;
  }

  void toggleObscureText() {
    setState(() {
      isObscureText = !isObscureText;
    });
  }

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      onTapOutside: (event) => FocusScope.of(context).unfocus(),
      key: formkey,
      controller: widget.controller,
      keyboardType: widget.keyboardType,        
      obscureText: isObscureText,
      maxLines: isObscureText ? 1 : (widget.maxLines ?? 1),

      onChanged: (value) {
        widget.onChanged?.call(value);
      },

      style: TextStyle(
        fontSize: 12.sp,
        fontWeight: FontWeight.w500,
        color: AppColors.primary,
      ),

      decoration: InputDecoration(
        filled: true,
        fillColor: AppColors.white,

        prefixIcon: widget.prefixIconPath != null
            ? Padding(
                padding: const EdgeInsets.all(10.0),
                child: SvgPicture.asset(
                  widget.prefixIconPath!,
                  width: 18.w,
                  height: 18.h,
                ),
              )
            : (widget.prefixIcon != null
                ? Padding(
                    padding: const EdgeInsets.all(10.0),
                    child: Icon(
                      widget.prefixIcon,
                      color: AppColors.lightgrey,
                    ),
                  )
                : null),

        suffixIcon: (widget.isObscureText ?? false)
            ? CustomObsecureIcon(
                isObscure: isObscureText,
                toggle: toggleObscureText,
              )
            : widget.suffixIcon,

        hintText: widget.hintText,
        hintStyle: TextStyle(
          color: AppColors.primary,
          fontWeight: FontWeight.w500,
          fontSize: 10.sp,
        ),

        labelText: widget.labelText,
        labelStyle: TextStyle(
          color: AppColors.lightgrey,
          fontWeight: FontWeight.w500,
          fontSize: 12.sp,
        ),

        border: OutlineInputBorder(
          borderSide: BorderSide(color: AppColors.primary, width: 2.w),
        ),
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(color: AppColors.lightgrey, width: 1.w),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: AppColors.primary, width: 1.w),
        ),
      ),

      validator: widget.validator ??
          (value) {
            if (value == null || value.isEmpty) return 'required!';
            return null;
          },
    );
  }
}
