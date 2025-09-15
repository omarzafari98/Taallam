import 'package:get/get.dart';
import 'package:taallam/core/config/app_builder.dart';
import 'package:taallam/core/config/role.dart';
import 'package:taallam/core/services/rest_api/rest_api.dart';
import 'package:taallam/core/services/state_management/obs.dart';
import 'package:taallam/core/utils/static_messages.dart';
import 'package:taallam/core/widgets/snack_bar.dart';
import 'package:taallam/features/main/Model/profile_model.dart';

class MainPageController extends GetxController {
  AppBuilder appBuilder = Get.find();
  Rx<int> selectedIndex = 0.obs;
  ObsVar<ProfileModel> Profile = ObsVar(null);
  @override
  onInit() {
    fetchProfile();
    super.onInit();
  }

  @override
  onClose() {
    super.onClose();
  }
 
  void changeIndex(int index) {
    selectedIndex.value = index;
  }

  fetchProfile() async {
    if (appBuilder.role != Role.guest) {
      ResponseModel response = await appBuilder.fetchData(
        Request(
          endPoint: EndPoints.profile,
          method: RequestMethod.Get,
          fromJson: ProfileModel.fromJson,
        ),
      );

      if (response.success) {
        Profile.value = response.data;
      } else {
        showSnackbar(StaticMessages.Alarm, response.message);
      }
    }
  }
}
