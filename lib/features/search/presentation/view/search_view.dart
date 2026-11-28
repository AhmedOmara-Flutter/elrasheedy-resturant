
import 'package:elrasheedy_market/core/widgets/restaurant_background.dart';

import '../../../../core/utils/app_imports.dart';
import '../widgets/search_view_body.dart';

class SearchView extends StatelessWidget {
  const SearchView({super.key});

  @override
  Widget build(BuildContext context) {
    return RestaurantBackground(
      child: Scaffold(
        backgroundColor: AppColor.transparent,
        body: SearchViewBody(),
      ),
    );
  }
}
