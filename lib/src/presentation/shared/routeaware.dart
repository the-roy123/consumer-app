// import 'package:firebase_analytics/firebase_analytics.dart';
// import 'package:clevertap_plugin/clevertap_plugin.dart';
import 'package:flutter/widgets.dart';

// A Navigator observer that notifies RouteAwares of changes to state of their Route
final routeObserver = RouteObserver<PageRoute>();

enum AnalyticsRoute {
  home,
  dashboard,
  currentsubscription,
  productlist,
  recentorder,
  product,
  introscreen,
  registeration,
  subscription,
  wallet,
  phoneverification,
  selectcity,
  paymentgateway,
  profile,
  address,
  offer,
  vacation,
  settings,
  help,
  referral,
  notification,
  basket
}

String screenClass(AnalyticsRoute route) {
  switch (route) {
    case AnalyticsRoute.home:
      return 'Home';
    case AnalyticsRoute.dashboard:
      return 'ExampleRoute';
    case AnalyticsRoute.currentsubscription:
      return 'CurrentSubscription';
    case AnalyticsRoute.productlist:
      return 'ProductList';
    case AnalyticsRoute.recentorder:
      return 'RecentOrder';
    case AnalyticsRoute.product:
      return 'ProductScreen';
    case AnalyticsRoute.introscreen:
      return 'IntroScreen';
    case AnalyticsRoute.registeration:
      return 'Registeration';
    case AnalyticsRoute.subscription:
      return 'Subscription';
    case AnalyticsRoute.wallet:
      return 'Wallet';
    case AnalyticsRoute.phoneverification:
      return 'PhoneVerification';
    case AnalyticsRoute.selectcity:
      return 'SelectCity';
    case AnalyticsRoute.paymentgateway:
      return 'PaymentGateway';
    case AnalyticsRoute.profile:
      return 'Profile';
    case AnalyticsRoute.address:
      return 'Address';
    case AnalyticsRoute.offer:
      return 'Offer';
    case AnalyticsRoute.vacation:
      return 'Vacations';
    case AnalyticsRoute.settings:
      return 'Settings';
    case AnalyticsRoute.help:
      return 'Help';
    case AnalyticsRoute.referral:
      return 'Referral';
    case AnalyticsRoute.notification:
      return 'Notification';
    case AnalyticsRoute.basket:
      return 'Basket';
  }
}

String screenName(AnalyticsRoute route) {
  switch (route) {
    case AnalyticsRoute.home:
      return '/';
    case AnalyticsRoute.dashboard:
      return '/dashboard';
    case AnalyticsRoute.currentsubscription:
      return '/currentsubscription';
    case AnalyticsRoute.productlist:
      return '/productlist';
    case AnalyticsRoute.recentorder:
      return '/recentorder';
    case AnalyticsRoute.product:
      return '/products';
    case AnalyticsRoute.introscreen:
      return '/introscreen';
    case AnalyticsRoute.registeration:
      return '/registeration';
    case AnalyticsRoute.subscription:
      return '/subscription';
    case AnalyticsRoute.wallet:
      return '/wallet';
    case AnalyticsRoute.phoneverification:
      return '/phoneverification';
    case AnalyticsRoute.selectcity:
      return '/selectcity';
    case AnalyticsRoute.paymentgateway:
      return '/paymentgateway';
    case AnalyticsRoute.profile:
      return '/profile';
    case AnalyticsRoute.address:
      return '/address';
    case AnalyticsRoute.offer:
      return '/offer';
    case AnalyticsRoute.vacation:
      return '/vacation';
    case AnalyticsRoute.settings:
      return '/settings';
    case AnalyticsRoute.help:
      return '/help';
    case AnalyticsRoute.referral:
      return '/referral';
    case AnalyticsRoute.notification:
      return '/notification';
    case AnalyticsRoute.basket:
      return '/basket';
  }
}

mixin RouteAwareAnalytics<T extends StatefulWidget> on State<T>
    implements RouteAware {
  AnalyticsRoute get route;

  @override
  void didChangeDependencies() {
    //routeObserver.subscribe(this, ModalRoute.of(context));
    super.didChangeDependencies();
  }

  @override
  void dispose() {
    routeObserver.unsubscribe(this);
    super.dispose();
  }

  @override
  void didPop() {}

  @override
  void didPopNext() {
    // Called when the top route has been popped off,
    // and the current route shows up.
    // _setCurrentScreen(route);
  }

  @override
  void didPush() {
    // Called when the current route has been pushed.
    // _setCurrentScreen(route);
  }

  @override
  void didPushNext() {}

  // Future<void> _setCurrentScreen(AnalyticsRoute analyticsRoute) {
  //   print('Setting current screen to $analyticsRoute');
  //   // return FirebaseAnalytics().setCurrentScreen(
  //   //   screenName: screenName(analyticsRoute),
  //   //   screenClassOverride: screenClass(analyticsRoute),
  //   // );
  //   return CleverTapPlugin.recordScreenView(screenName(analyticsRoute));
  // }
}
