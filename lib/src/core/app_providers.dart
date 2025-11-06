import 'package:dailymoo/src/presentation/features/addmoney/controller/addmoney.dart';
import 'package:dailymoo/src/presentation/features/addresslist/controller/addresslist.dart';
import 'package:dailymoo/src/presentation/features/newcheckout/controller/newcheckout.dart';
import 'package:dailymoo/src/presentation/features/wallet/controller/cashfree_wallet.dart';
import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';

// import 'package:dailymoo/src/presentation/features/address/controller/address.dart';

import 'package:dailymoo/src/presentation/features/profile-tab/addresses/address_controller.dart'
    as NewAddr;

import 'package:dailymoo/src/presentation/features/auth/controller/auth_router.dart';
import 'package:dailymoo/src/presentation/features/currentSubscription/controller/currentsubscription.dart';
import 'package:dailymoo/src/presentation/features/googlepick/controller/googlepick.dart';
import 'package:dailymoo/src/presentation/features/help/controller/help.dart';
import 'package:dailymoo/src/presentation/features/home/controller/home.dart';
import 'package:dailymoo/src/presentation/features/intro/controller/intro.dart';
import 'package:dailymoo/src/presentation/features/notification/controller/notification.dart';
import 'package:dailymoo/src/presentation/features/otp/controller/otp.dart';
import 'package:dailymoo/src/presentation/features/phoneauth/controller/phoneauth.dart';
import 'package:dailymoo/src/presentation/features/productlist/controller/productlist.dart';
import 'package:dailymoo/src/presentation/features/productrecommend/controller/productrecommend.dart';
import 'package:dailymoo/src/presentation/features/profileoffer/controller/profileoffer.dart';
import 'package:dailymoo/src/presentation/features/profilesettings/controller/profilesetting.dart';
import 'package:dailymoo/src/presentation/features/recentsubscription/controller/recentsub.dart';
import 'package:dailymoo/src/presentation/features/referral/controller/referral.dart';
import 'package:dailymoo/src/presentation/features/selectcity/controller/selectcity.dart';
import 'package:dailymoo/src/presentation/features/settings/controller/settings.dart';
import 'package:dailymoo/src/presentation/features/splash/controller/splash.dart';
import 'package:dailymoo/src/presentation/features/subscription/controller/subscription.dart';
import 'package:dailymoo/src/presentation/features/transaction/controller/transactionlist.dart';
import 'package:dailymoo/src/presentation/features/vacation/controller/vacation.dart';
import 'package:dailymoo/src/presentation/shared/base.dart';
import 'package:dailymoo/src/presentation/shared/confirmdialog/controller/confirm.dart';
import 'package:dailymoo/src/presentation/shared/globalnav/controller/globalnav.dart';

List<SingleChildWidget> providers = [
  ChangeNotifierProvider(create: (_) => BaseController()),
  ChangeNotifierProvider(create: (_) => GlobalNavController()),
  ChangeNotifierProvider(create: (_) => SplashController()),
  ChangeNotifierProvider(create: (_) => IntroController()),
  ChangeNotifierProvider(create: (_) => SelectCityController()),
  ChangeNotifierProvider(create: (_) => CurrentSubscriptionController()),
  ChangeNotifierProvider(create: (_) => HomeController()),
  ChangeNotifierProvider(create: (_) => OtpController()),
  ChangeNotifierProvider(create: (_) => PhoneAuthController()),
  ChangeNotifierProvider(create: (_) => ProductListController()),
  ChangeNotifierProvider(create: (_) => ProfileSettingController()),
  ChangeNotifierProvider(create: (_) => SelectCityController()),
  ChangeNotifierProvider(create: (_) => AuthRouterController()),
  // ChangeNotifierProvider(create: (_) => AddressController()),
  ChangeNotifierProvider(create: (_) => NewAddr.AddressController()),
  ChangeNotifierProvider(create: (_) => RecentSubscriptionController()),
  ChangeNotifierProvider(create: (_) => TransactionListController()),
  ChangeNotifierProvider(create: (_) => ProductRecommendController()),
  ChangeNotifierProvider(create: (_) => HelpController()),
  //ChangeNotifierProvider(create: (_) => BacketController()),
  ChangeNotifierProvider(create: (_) => ReferralController()),
  ChangeNotifierProvider(create: (_) => NotificationControlletr()),
  ChangeNotifierProvider(create: (_) => ProfileOfferController()),
  ChangeNotifierProvider(create: (_) => VacationController()),
  ChangeNotifierProvider(create: (_) => SettingsController()),
  ChangeNotifierProvider(create: (_) => ConfirmController()),
  ChangeNotifierProvider(create: (_) => GooglePickController()),
  //ChangeNotifierProvider(create: (_) => BasketCheckoutController()),
  ChangeNotifierProvider(create: (_) => SubscriptionController()),
  ChangeNotifierProvider(create: (_) => NewCheckoutController()),
  ChangeNotifierProvider(create: (_) => AddressListController()),
  ChangeNotifierProvider(create: (_) => CashFreeWalletController()),
  ChangeNotifierProvider(create: (_) => AddMoneyController()),
];
