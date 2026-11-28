import 'package:elrasheedy_market/core/widgets/app_skeleton_effect.dart';

import '../../../../core/utils/app_imports.dart';
import 'category_item.dart';

class SkeletonizerCategoryItem extends StatelessWidget {
  const SkeletonizerCategoryItem({super.key});

  @override
  Widget build(BuildContext context) {
    return Skeletonizer(
      effect: AppSkeletonEffect.shimmer,
      child: CategoryItem(
        data: const CategoryData('اسم القسم', Icons.category_rounded, ''),
        onTap: () {},
      ),
    );
  }
}