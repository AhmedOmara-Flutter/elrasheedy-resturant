import 'package:elrasheedy_market/core/utils/app_imports.dart';

class RegisterViewBody extends StatefulWidget {
  const RegisterViewBody({super.key});

  @override
  State<RegisterViewBody> createState() => _RegisterViewBodyState();
}

class _RegisterViewBodyState extends State<RegisterViewBody>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _headerAnim;
  late Animation<double> _formAnim;
  late Animation<double> _footerAnim;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    );
    _headerAnim = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.0, 0.4, curve: Curves.easeOut),
    );
    _formAnim = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.3, 0.7, curve: Curves.easeOut),
    );
    _footerAnim = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.6, 1.0, curve: Curves.easeOut),
    );
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Widget _buildAnimated({
    required Animation<double> animation,
    required Widget child,
    double offset = 20,
  }) {
    return FadeTransition(
      opacity: animation,
      child: AnimatedBuilder(
        animation: animation,
        child: child,
        builder: (context, child) {
          return Transform.translate(
            offset: Offset(0, offset.h * (1 - animation.value)),
            child: child,
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: LayoutBuilder(
        builder: (context, constraints) {
          return SingleChildScrollView(
            keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
            physics: const BouncingScrollPhysics(),
            padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
            child: ConstrainedBox(
              constraints: BoxConstraints(
                minHeight: constraints.maxHeight - 32.h,
              ),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 480),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _buildAnimated(
                        animation: _headerAnim,
                        child: Column(
                          children: [
                            Container(
                              width: 200.w,
                              height: 200.w,
                              padding: EdgeInsets.all(14.w),
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: Colors.white, // لون خلفية الصورة
                                border: Border.all(color: AppColor.accentColor, width: 2),
                                boxShadow: [
                                  BoxShadow(
                                    color: AppColor.accentColor.withValues(alpha: .25),
                                    blurRadius: 18,
                                    offset: const Offset(0, 6),
                                  ),
                                ],
                              ),
                              child: ClipOval(
                                child: Image.asset(
                                  Assets.assets.images.rashedy.path,
                                  fit: BoxFit.contain,
                                ),
                              ),
                            ),
                            SizedBox(height: 24.h),
                            Text(
                              "يلا نبدأ 🚀",
                              textAlign: TextAlign.center,
                              style: StyleManager.font19Weight700,
                            ),
                            SizedBox(height: 8.h),
                            Padding(
                              padding: EdgeInsets.symmetric(horizontal: 16.w),
                              child: Text(
                                "أنشئ حسابك في ثواني واطلب أحلى الكريبات والبيتزا",
                                textAlign: TextAlign.center,
                                style: StyleManager.font13Weight600.copyWith(
                                  color: AppColor.border,
                                  height: 1.5,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 28.h),
                      _buildAnimated(
                        animation: _formAnim,
                        child: const RegisterForm(),
                      ),
                      SizedBox(height: 28.h),
                      _buildAnimated(
                        animation: _footerAnim,
                        child: const CustomAuthFooter(),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}