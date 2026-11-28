import 'dart:async';

import 'package:elrasheedy_market/core/utils/category_navigation.dart';
import 'package:elrasheedy_market/features/home/presentation/widgets/skeletonizer_category_item.dart';

import '../../../../core/utils/app_imports.dart';
import '../../../category/presentation/view_model/category_cubit.dart';
import 'category_item.dart';

/// قائمة الأقسام: لو الأقسام أعرض من الشاشة بتلف لوحدها (لا نهائية)
/// وبتقف لما تلمسها، ولو قليلة بتتعرض ثابتة من غير تكرار.
class CategoriesList extends StatefulWidget {
  const CategoriesList({super.key});

  @override
  State<CategoriesList> createState() => _CategoriesListState();
}

class _CategoriesListState extends State<CategoriesList> {
  final ScrollController _controller = ScrollController();
  Timer? _timer;
  Timer? _resumeTimer;
  bool _userTouching = false;

  // سرعة المشي: بكسل كل نبضة (قلّلها عشان أهدى)
  static const double _step = 0.5;
  static const Duration _tick = Duration(milliseconds: 16);

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(_tick, (_) {
      // الـ controller بيتربط بالقائمة بس لما تكون محتاجة تلف
      if (_userTouching || !_controller.hasClients) return;
      _controller.jumpTo(_controller.offset + _step);
    });
  }

  void _onTouchStart() {
    _userTouching = true;
    _resumeTimer?.cancel();
  }

  void _onTouchEnd() {
    // بعد ما يسيب إيده بـ 2 ثانية يكمل المشي
    _resumeTimer?.cancel();
    _resumeTimer = Timer(const Duration(seconds: 2), () {
      if (mounted) _userTouching = false;
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _resumeTimer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CategoryCubit, CategoryState>(
      builder: (context, state) {
        if (state is CategoryGetSuccess) {
          final categories = state.categories;

          if (categories.isEmpty) {
            return SizedBox(
              height: 80.h,
              child: Container(
                width: double.infinity,
                margin: EdgeInsets.symmetric(
                  horizontal: 20.w,
                  vertical: 10.h,
                ),
                alignment: Alignment.center,
                child: Text(
                  'لا يوجد حاليا أقسام برجاء الاضافه',
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.labelLarge,
                ),
              ),
            );
          }

          return SizedBox(
            height: 200.h,
            child: LayoutBuilder(
              builder: (context, constraints) {
                final double itemWidth = 118.w; // نفس عرض CategoryItem
                final double spacing = 10.w;

                // عرض كل الأقسام جنب بعض + الهامش من الناحيتين
                final double contentWidth = categories.length * itemWidth +
                    (categories.length - 1) * spacing +
                    Constants.screenHorizontal * 2;

                final bool shouldLoop = contentWidth > constraints.maxWidth;

                return Listener(
                  onPointerDown: (_) => _onTouchStart(),
                  onPointerUp: (_) => _onTouchEnd(),
                  onPointerCancel: (_) => _onTouchEnd(),
                  child: ListView.builder(
                    // علشان القائمة تتبني من جديد لو الحالة اتغيرت
                    key: ValueKey(shouldLoop),
                    controller: shouldLoop ? _controller : null,
                    scrollDirection: Axis.horizontal,
                    physics: const BouncingScrollPhysics(),
                    padding: EdgeInsets.symmetric(
                      horizontal: Constants.screenHorizontal,
                    ),
                    // null = قائمة لا نهائية
                    itemCount: shouldLoop ? null : categories.length,
                    itemBuilder: (context, i) {
                      final category = categories[i % categories.length];
                      final bool isLast =
                          !shouldLoop && i == categories.length - 1;

                      return Padding(
                        padding: EdgeInsetsDirectional.only(
                          end: isLast ? 0 : spacing,
                        ),
                        child: CategoryItem(
                          data: CategoryData(
                            category.name,
                            Icons.category_rounded,
                            category.imageUrl,
                          ),
                          onTap: () {
                            // يروح لصفحة المنتجات ويفتح على القسم ده
                            openCategoryRequest.value = category.name;
                          },
                        ),
                      );
                    },
                  ),
                );
              },
            ),
          );
        }

        if (state is CategoryGetError) {
          return Center(
            child: Text(
              state.message,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          );
        }

        return SizedBox(
          height: 200.h,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: EdgeInsets.symmetric(
              horizontal: Constants.screenHorizontal,
            ),
            itemBuilder: (context, index) => SkeletonizerCategoryItem(),
            separatorBuilder: (context, index) => SizedBox(width: 10.w),
            itemCount: 5,
          ),
        );
      },
    );
  }
}