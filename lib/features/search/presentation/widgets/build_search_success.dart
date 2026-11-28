import '../../../../core/utils/app_imports.dart';
import '../../../../core/widgets/products_grid_view.dart';
import '../../../../core/entities/product_entity.dart';

class BuildSearchSuccess extends StatelessWidget {
  final List<ProductEntity> products;
  const BuildSearchSuccess({super.key, required this.products});

  @override
  Widget build(BuildContext context) {
    return SliverMainAxisGroup(
      slivers: [
        SliverToBoxAdapter(child: _ResultsHeader(count: products.length)),
        ProductsGridView(products: products),
        SliverToBoxAdapter(
          child: SizedBox(height: 24.h + MediaQuery.of(context).padding.bottom),
        ),
      ],
    );
  }
}

class _ResultsHeader extends StatelessWidget {
  final int count;
  const _ResultsHeader({required this.count});

  @override
  Widget build(BuildContext context) {
    // من ٢ لـ ١٠ "نتائج"، ومن ١١ "نتيجة"
    final label = count == 1 || count > 10 ? 'نتيجة' : 'نتائج';

    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: const Duration(milliseconds: 400),
      curve: Curves.easeOutCubic,
      builder: (context, v, child) => Opacity(
        opacity: v,
        child: Transform.translate(
          offset: Offset(0, 10 * (1 - v)),
          child: child,
        ),
      ),
      child: Padding(
        padding: EdgeInsets.fromLTRB(20.w, 20.h, 20.w, 14.h),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('نتائج البحث', style: StyleManager.font19Weight700),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
              decoration: BoxDecoration(
                color: AppColor.accentColor.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(20.r),
              ),
              // العداد بيعد لحد عدد النتائج
              child: TweenAnimationBuilder<int>(
                tween: IntTween(begin: 0, end: count),
                duration: const Duration(milliseconds: 600),
                curve: Curves.easeOut,
                builder: (context, value, _) => Text(
                  '$value $label',
                  style: StyleManager.font13Weight400.copyWith(
                    color: AppColor.accentColor,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}