import 'package:get/get.dart';
import 'package:ousadbazar/app/core/helper/auth_helper.dart';
import 'package:ousadbazar/app/modules/address/controllers/address_controller.dart';
import 'package:ousadbazar/app/modules/categories/controllers/categories_controller.dart';
import 'package:ousadbazar/app/modules/wishlist/controllers/wishlist_controller.dart';
import '../../modules/cart/controllers/cart_controller.dart';
import '../../modules/home/controllers/home_controller.dart';
import '../../modules/login/controllers/login_controller.dart';
import '../connection_manager/connection_manager_binding.dart';

class InitialBinding extends Bindings {
  @override
  void dependencies() {
    ConnectionManagerBinding().dependencies();
    Get.lazyPut(() => HomeController(), fenix: true);
    Get.lazyPut(() => CartController(), fenix: true);
    Get.lazyPut(() => CategoriesController(), fenix: true);
    Get.lazyPut(() => WishlistController(), fenix: true);
    Get.lazyPut(() => LoginController(), fenix: true);
  }
}
