import 'package:elrasheedy_market/core/utils/app_imports.dart';

class CustomTextFormField extends StatefulWidget {
  final TextEditingController? controller;
  final TextInputType? keyboardType;
  final void Function(String?)? onSaved;
  final String? hintText;
  final String? Function(String?)? validator;
  final AutovalidateMode? autoValidateMode;
  final void Function()? onSuffixPressed;
  final IconData? suffixIcon;
  final IconData? prefixIcon;
  final String? label;
  final bool readOnly;

  const CustomTextFormField({
    super.key,
    this.controller,
    this.keyboardType,
    this.hintText,
    this.validator,
    this.autoValidateMode,
    this.onSaved,
    this.onSuffixPressed,
    this.suffixIcon,
    this.prefixIcon,
    this.label,
    this.readOnly = false,
  });

  @override
  State<CustomTextFormField> createState() => _CustomTextFormFieldState();
}

class _CustomTextFormFieldState extends State<CustomTextFormField> {
  bool _focused = false;

  OutlineInputBorder _border(Color color, double width) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(16.r),
      borderSide: BorderSide(color: color, width: width),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Label
        if (widget.label != null) ...[
          Padding(
            padding: EdgeInsetsDirectional.only(start: 4.w),
            child: Text(
              widget.label!,
              style: StyleManager.font14Weight600.copyWith(
                color: AppColor.textPrimary,
              ),
            ),
          ),
          SizedBox(height: 8.h),
        ],

        // الحقل
        Focus(
          canRequestFocus: false,
          onFocusChange: (value) => setState(() => _focused = value),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 220),
            curve: Curves.easeOut,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16.r),
              boxShadow: [
                BoxShadow(
                  color: _focused
                      ? AppColor.accentColor.withValues(alpha: .25)
                      : AppColor.mainColor.withValues(alpha: .06),
                  blurRadius: _focused ? 18 : 10,
                  offset: Offset(0, _focused ? 6 : 3),
                ),
              ],
            ),
            child: TextSelectionTheme(
              data: TextSelectionThemeData(
                selectionColor: AppColor.accentColor.withValues(alpha: .35),
                cursorColor: AppColor.accentColor,
                selectionHandleColor: AppColor.accentColor,
              ),
              child: TextFormField(
                controller: widget.controller,
                keyboardType: widget.keyboardType,
                validator: widget.validator,
                autovalidateMode: widget.autoValidateMode,
                onSaved: widget.onSaved,
                readOnly: widget.readOnly,
                cursorWidth: 1.8,
                style: StyleManager.font15Weight700.copyWith(
                  fontWeight: FontWeight.w600,
                ),
                decoration: InputDecoration(
                  hintText: widget.hintText,
                  hintStyle: StyleManager.font13Weight400.copyWith(
                    color: AppColor.textSecondary.withValues(alpha: .6),
                  ),

                  filled: true,
                  fillColor: AppColor.cardLight,

                  // الأيقونة الأمامية جوه مربع دهبي ناعم
                  prefixIcon: widget.prefixIcon == null
                      ? null
                      : Padding(
                    padding: EdgeInsetsDirectional.only(
                      start: 10.w,
                      end: 8.w,
                    ),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 220),
                      width: 34.w,
                      height: 34.w,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10.r),
                        color: AppColor.accentColor.withValues(
                          alpha: _focused ? .22 : .12,
                        ),
                      ),
                      child: Icon(
                        widget.prefixIcon,
                        size: 18.w,
                        color: _focused
                            ? AppColor.accentColor
                            : AppColor.secondaryColor,
                      ),
                    ),
                  ),
                  prefixIconConstraints: const BoxConstraints(),

                  suffixIcon: widget.suffixIcon == null
                      ? null
                      : IconButton(
                    onPressed: widget.onSuffixPressed,
                    icon: Icon(
                      widget.suffixIcon,
                      size: 20.w,
                      color: AppColor.secondaryColor,
                    ),
                  ),

                  contentPadding: EdgeInsets.symmetric(
                    horizontal: 14.w,
                    vertical: 15.h,
                  ),

                  // الحدود
                  border: _border(AppColor.divider, 1),
                  enabledBorder: _border(AppColor.divider, 1),
                  focusedBorder: _border(AppColor.accentColor, 1.5),
                  errorBorder: _border(AppColor.red, 1.2),
                  focusedErrorBorder: _border(AppColor.red, 1.6),

                  errorStyle: StyleManager.font12Weight500.copyWith(
                    color: AppColor.red,
                    fontWeight: FontWeight.w600,
                  ),
                  errorMaxLines: 2,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}