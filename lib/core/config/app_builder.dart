import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:taallam/core/config/role.dart';
import 'package:taallam/core/style/repo.dart';
import 'package:taallam/core/utils/static_messages.dart';
import 'package:taallam/core/widgets/snack_bar.dart';
import 'package:taallam/features/auth/login/controller.dart';
import '../routes/routes.dart';
import '../services/rest_api/rest_api.dart';

class AppBuilder extends GetxService {
  GetStorage box = GetStorage("app");

  late Role role;
  // GeneralUser? user;
  String? token;
  String? refreshToken;
  loadData() async {
    await box.initStorage;

    if (!box.hasData("role")) {
      setRole(Role.new_user);
    } else {
      role = Role.fromString(box.read("role"));
    }

    if (box.hasData("token")) {
      token = box.read("token");
    }
    if (box.hasData("refreshToken")) {
      refreshToken = box.read("refreshToken");
    }
  }

  setRole(Role role) {
    this.role = role;
    box.write("role", role.name);
  }

  setTokenAndRefreshToken(String? token, String? refreshToken) {
    this.token = token;
    this.refreshToken = refreshToken;
    Get.find<APIService>().setToken(token);
    if (token != null) {
      box.write("token", token);
    } else {
      box.remove("token");
    }
    if (refreshToken != null) {
      box.write("refreshToken", refreshToken);
    } else {
      box.remove("refreshToken");
    }
  }

  Future<ResponseModel> fetchData(Request request, {bool retry = true}) async {
    ResponseModel response = await APIService.instance.request(request);

    if (response.statusCode == 401 && retry) {
      bool refreshed = await refresh();
      if (refreshed) {
        return await fetchData(request, retry: false);
      }
    }

    return response;
  }

  logout() async {
    if (role != Role.guest) {
      ResponseModel response = await fetchData(
        Request(endPoint: EndPoints.logOut, method: RequestMethod.Post),
        retry: true,
      );

      if (response.success) {
        setRole(Role.unregistered);
        setTokenAndRefreshToken(null, null);
        if (Get.isRegistered<LoginPageController>()) {
          Get.until((route) => route.settings.name == Pages.login.value);
        } else {
          Get.offAllNamed(Pages.login.value);
        }
      } else {
        showSnackbar(StaticMessages.Alarm, response.message);
      }
    } else {
      Get.offAllNamed(Pages.login.value);
    }
  }

  Future<bool> refresh() async {
    ResponseModel response = await APIService.instance.request(
      Request(
        endPoint: EndPoints.refreshToken,
        method: RequestMethod.Post,
        body: {"refreshToken": refreshToken},
      ),
    );

    if (response.success) {
      setTokenAndRefreshToken(
        response.data['accessToken'],
        response.data['refreshToken'],
      );
      return true; // التحديث نجح
    } else {
      setRole(Role.unregistered);
      Get.offAllNamed(Pages.login.value);
      showSnackbar(StaticMessages.Alarm, response.message);
      return false; // التحديث فشل
    }
  }

  init() async {
    await loadData();
    Get.put(APIService(token: token));
    if (role == Role.new_user) {
      Get.offNamed(Pages.intro.value);
    } else if (role == Role.guest) {
      Get.offNamed(Pages.home.value);
    } else if (role == Role.unregistered) {
      Get.offNamed(Pages.login.value);
    } else {
      Get.offNamed(Pages.home.value);
    }
  }
}
