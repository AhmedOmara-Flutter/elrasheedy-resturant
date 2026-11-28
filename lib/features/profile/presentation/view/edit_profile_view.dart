import 'package:elrasheedy_market/features/profile/presentation/widgets/edit_profile_view_body.dart';

import '../../../../core/utils/app_imports.dart';
import '../../../../core/widgets/restaurant_background.dart';

class EditProfileView extends StatelessWidget {
  const EditProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    return RestaurantBackground(
      child: Scaffold(
        body: EditProfileViewBody(),
      ),
    );
  }
}
