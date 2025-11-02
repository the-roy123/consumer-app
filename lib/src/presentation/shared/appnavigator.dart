import 'package:dailymoo/src/infrastructure/models/customer_profile.dart';
import 'package:dailymoo/src/infrastructure/models/product/localproduct.dart';
import 'package:dailymoo/src/infrastructure/repositories/product.dart';
import 'package:dailymoo/src/presentation/features/address/ui/address_screen.dart';
import 'package:dailymoo/src/presentation/features/help/ui/widegts/help_screen.dart';
import 'package:dailymoo/src/presentation/features/product/ui/product_screen.dart';
import 'package:dailymoo/src/presentation/features/profile-tab/addresses/views/address_page.dart';
import 'package:dailymoo/src/presentation/features/profileoffer/ui/offers_screen.dart';
import 'package:dailymoo/src/presentation/features/recentsubscription/ui/recent_subscription.dart';
import 'package:dailymoo/src/presentation/features/referral/ui/referral_screen.dart';
import 'package:dailymoo/src/presentation/features/selectcity/ui/select_city.dart';
import 'package:dailymoo/src/presentation/features/transaction/ui/transaction_screen_new.dart';
import 'package:dailymoo/src/presentation/features/wallet/ui/widgets/cashfree_wallet.dart';
import 'package:dailymoo/src/presentation/shared/globalnav/ui/globalnav.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AppNavigator extends StatefulWidget {
  final String url;
  final dynamic args;
  const AppNavigator({Key? key, required this.url, this.args});

  @override
  _AppNavigatorState createState() => _AppNavigatorState();
}

class _AppNavigatorState extends State<AppNavigator>
    with WidgetsBindingObserver {
  late ProductCategory productCategoryBox;
  Future<void> getProductS() async {
    var _productResponse = await ProductImplementation().getLocalProducts();
    _productResponse.fold((error) => print(error.message),
        (product) => productCategoryBox = product);
    // ProductCategory productCategoryBox =
    // productBox = await Hive.openBox("productCategory");
  }

  naviogateToProduct() {
    // ProductCategory productCategoryBox =
    //     productBox.values.last as ProductCategory;
    var _product = productCategoryBox.products!
        .where((p) => p.id == widget.args.toString())
        .toList();

    return Get.to(
      () => ProductScreen(
        product: _product.first,
      ),
    );
  }

  pathNavigator(BuildContext context, String path) async {
    try {
      switch (path) {
        case "/dashboard":
          Get.offAll(() => GlobalNavBar(
                index: 0,
              ));
          break;
        //return context.router.push(GlobalNavBarRoute());
        case "/products":
          return Get.off(
            () => ProductScreen(product: widget.args),
          );
        case "/profile":
          Get.offAll(() => GlobalNavBar(index: 3))!.then((value) => goToHome);
          break;
        case "/currentsubscription":
          Get.offAll(() => GlobalNavBar(index: 2));
          break;
        case "/recentorders":
          return Get.to(() => RecentSubscription());
        case "/offer":
          return Get.to(() => OffersScreen(
              doj: widget.args != null ? widget.args.toString() : ""));
        case "/recentorder":
          return Get.to(() => RecentSubscription());
        case "/wallet":
          var result = Get.to(
            () => CFWalletScreen(
              customerProfile: CustomerProfile(),
            ),
          );
          if (result == null) {
            goToHome();
          }
          break;
        case "/address":
          return Get.to(() => AddressPage());
        case "/referral":
          return Get.to(
            () => ReferralScreen(
              referral: "",
              isRegistered: false,
              reftext: "",
              refsend: "",
              refterm: "",
              username: "",
              reflinktitle: "",
              reflinkicon: "",
              reflinkdesc: "",
              redirecturl: "",
              reficon: "",
            ),
          );
        case "/help":
          return Get.to(
            () => HelpScreen(
              username: "",
              email: "",
              cno: "",
            ),
          );
        case "/productlist":
          return Get.offAll(
              () => GlobalNavBar(index: 1, catName: widget.args.toString()),
              predicate: (_) => true);
        case "/registration":
          return Get.offAll(() => SelectCityScreen(isQuickLogin: false));
        case "/transactions":
          return Get.to(() => NewTransactionScreen());
        case "/product":
          return naviogateToProduct();

        default:
          Get.offAll(() => GlobalNavBar(index: 0));
      }
    } catch (e) {
      print(e);
      Get.offAll(() => GlobalNavBar(index: 0));
    }
  }

  Future<void> goToHome() async {
    Future.delayed(Duration(seconds: 2), () {});
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      goToHome();
    }
  }

  @override
  void initState() {
    Future.delayed(Duration.zero, () {
      goToHome();
      if (widget.url.contains("product")) {
        getProductS().then((_) => pathNavigator(context, widget.url));
      } else {
        pathNavigator(context, widget.url);
      }
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: double.maxFinite,
      width: double.maxFinite,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: Colors.white,
        image: DecorationImage(
          image: AssetImage("assets/background_image.png"),
          fit: BoxFit.cover,
        ),
      ),
      child: ElevatedButton(
        onPressed: () {
          Get.offAll(GlobalNavBar(index: 0));
        },
        child: Text(
          "Go to Home",
          style: TextStyle(color: Colors.white),
        ),
      ),
    );
  }
}
