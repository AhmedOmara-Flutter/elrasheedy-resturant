import '../../../../core/utils/app_imports.dart';
import '../../../../core/widgets/restaurant_background.dart';
import '../widgets/favorite_view_body.dart';

class FavoriteView extends StatelessWidget {

  const FavoriteView({super.key,});

  @override
  Widget build(BuildContext context) {
    return RestaurantBackground(
      child: Scaffold(
        body: FavoriteViewBody(),
      ),
    );
  }
}
