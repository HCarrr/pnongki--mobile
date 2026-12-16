import 'package:get/get.dart';
import 'package:pnongki/controller/detail_controller.dart';
import 'package:pnongki/controller/explore_controller.dart';
import 'package:pnongki/controller/feed_controller.dart';
import 'package:pnongki/controller/main_controller.dart';
import 'package:pnongki/controller/notification_controller.dart';
import 'package:pnongki/controller/profile_controller.dart';
import 'package:pnongki/controller/spot_controller.dart';
import 'package:pnongki/pages/bookmark_page.dart';
import 'package:pnongki/pages/detail_page.dart';
import 'package:pnongki/pages/edit_profile_page.dart';
import 'package:pnongki/pages/explore_page.dart';
import 'package:pnongki/pages/feeds_page.dart';
import 'package:pnongki/pages/home_page.dart';
import 'package:pnongki/pages/main_page.dart';
import 'package:pnongki/pages/notification_page.dart';
import 'package:pnongki/pages/profile_page.dart';
import 'route_name.dart';

class PagesRoute {
  static final pages = [
    GetPage(
      name: RouteName.mainPage,
      page: () => const MainPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut<MainController>(() => MainController());
        Get.lazyPut<SpotController>(() => SpotController());
        Get.lazyPut<FeedController>(() => FeedController());
        Get.lazyPut<ProfileController>(() => ProfileController());
        Get.lazyPut<NotificationController>(() => NotificationController());
      }),
    ),
    GetPage(
      name: RouteName.homePage,
      page: () => const HomePage(),
      binding: BindingsBuilder(() {
        Get.lazyPut<SpotController>(() => SpotController());
      }),
    ),
    GetPage(
      name: RouteName.explorePage,
      page: () => const ExplorePage(),
      binding: BindingsBuilder(() {
        Get.lazyPut<ExploreController>(() => ExploreController());
      }),
    ),
    GetPage(
      name: RouteName.feedsPage,
      page: () => const FeedsPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut<FeedController>(() => FeedController());
      }),
    ),
    GetPage(
      name: RouteName.bookmarkPage,
      page: () => const BookmarkPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut<SpotController>(() => SpotController());
      }),
    ),
    GetPage(
      name: RouteName.profilePage,
      page: () => const ProfilePage(),
      binding: BindingsBuilder(() {
        Get.lazyPut<ProfileController>(() => ProfileController());
      }),
    ),
    GetPage(
      name: RouteName.detailPage,
      page: () => const DetailPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut<DetailController>(() => DetailController());
      }),
    ),
    GetPage(
      name: RouteName.notificationPage,
      page: () => const NotificationPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut<NotificationController>(() => NotificationController());
      }),
    ),
    GetPage(
      name: RouteName.editProfilePage,
      page: () => const EditProfilePage(),
    ),
  ];
}
