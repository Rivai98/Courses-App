import 'package:e_learning_app/core/constants/app_colors.dart';
import 'package:e_learning_app/core/theme/text_styles.dart';
import 'package:flutter/material.dart';

class CutomTextFormField extends StatefulWidget {
  final String labelText;
  final String hintText;
  final TextEditingController controller;
  final IconData prefixIcon;
  final bool isPassword;
  bool obsecureText;
  Color? color;
  final String? Function(String?)? validator;
  CutomTextFormField({
    super.key,
    required this.labelText,
    required this.hintText,
    required this.controller,
    required this.prefixIcon,
    required this.isPassword,
    required this.obsecureText,
    required this.validator,
    this.color,
  });

  @override
  State<CutomTextFormField> createState() => _CutomTextFormFieldState();
}

class _CutomTextFormFieldState extends State<CutomTextFormField> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(widget.labelText, style: TextStyles.labelTextStyle(context)),
          const SizedBox(height: 8),
          TextFormField(
            obscureText: widget.obsecureText,
            controller: widget.controller,
            validator: widget.validator,
            onTapOutside: (event) => FocusScope.of(context).unfocus(),
            decoration: InputDecoration(
              fillColor:
                  widget.color ?? AppColors.primaryColor.withOpacity(0.1),
              filled: true,

              hintText: widget.hintText,
              prefixIcon: Icon(
                widget.prefixIcon,
                color: AppColors.primaryColor,
              ),

              suffixIcon: widget.isPassword
                  ? IconButton(
                      onPressed: () {
                        setState(
                          () => widget.obsecureText = !widget.obsecureText,
                        );
                      },
                      icon: Icon(
                        widget.obsecureText
                            ? Icons.visibility_off
                            : Icons.visibility,
                        color: AppColors.primaryColor,
                      ),
                    )
                  : null,

              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
                borderSide: BorderSide.none,
              ),
            ),
          ),

         
        ],
      ),
    );
  }
}
