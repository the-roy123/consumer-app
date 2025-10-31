import 'package:dailymoo/src/core/app_constants.dart';
import 'package:dailymoo/src/infrastructure/models/customer_profile.dart';
import 'package:dailymoo/src/infrastructure/repositories/profile.dart';
import 'package:dailymoo/src/presentation/shared/base.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_branch_sdk/flutter_branch_sdk.dart';
import 'package:share_plus/share_plus.dart';

class ReferralController extends BaseController {
  CustomerProfile? _profile;
  CustomerProfile? get profile => _profile;

  String _referral = "";
  String get referral => _referral;

  bool _isRegistered = false;
  bool get isRegistered => _isRegistered;

  String _refterm = "";
  String get refterm => _refterm;

  String _reftext = "";
  String get reftext => _reftext;

  String _refsend = "";
  String get refsend => _refsend;

  String _name = "";
  String get name => _name;

  String _reflinktitle = "";
  String get reflinktitle => _reflinktitle;

  String _reflinkicon = "";
  String get reflinkicon => _reflinkicon;

  String _reflinkdesc = "";
  String get reflinkdesc => _reflinkdesc;

  String _redirecturl = "";
  String get redirecturl => _redirecturl;

  String _reficon = "";
  String get reficon => _reficon;

  String? _dynamicUrl;
  String? get dynamicUrl => _dynamicUrl;

  late BranchLinkProperties _lp;
  BranchLinkProperties get lp => _lp;

  late BranchUniversalObject _buo;
  BranchUniversalObject get buo => _buo;

  initValue() {
    _profile = null;
    _referral = "";
    _isRegistered = false;
    _refterm = "";
    _reftext = "";
    _refsend = "";
    _name = "";
    _reflinktitle = "";
    _reflinkicon = "";
    _reflinkdesc = "";
    _redirecturl = "";
    _reficon = "";
    _dynamicUrl = null;
    notifyListeners();
  }

  setUrl(
    String referral,
    bool isRegistered,
    String refterm,
    String reftext,
    String refsend,
    String username,
    String redirecturl,
    String reflinkdesc,
    String reflinkicon,
    String reflinktitle,
    String reficon,
  ) async {
    try {
      setAppState(AppState.Busy);
      //showLoading();
      _referral = referral;
      _isRegistered = isRegistered;
      _refterm = refterm;
      _reftext = reftext;
      _refsend = refsend;
      _name = username;
      _redirecturl = redirecturl;
      _reflinkdesc = reflinkdesc;
      _reflinkicon = reflinkicon;
      _reflinktitle = reflinktitle;
      _reficon = reficon;
      await generateBranchUrl();
      setAppState(AppState.Idle);
    } catch (e, stacktrace) {
      sendBugReport(error: e, stacktrace: stacktrace);
      setAppState(AppState.Idle);
    }
  }

  generateBranchUrl() async {
    try {
      BranchUniversalObject buo = BranchUniversalObject(
        canonicalIdentifier: 'dailymoo/refer',
        canonicalUrl: 'https://dailymoo.in/',
        title: '$_reflinktitle',
        imageUrl: "$_reflinkicon",
        contentDescription: '$_reflinkdesc',
        keywords: [
          "Milk"
              "Milk Delivery"
              "Free Delivery"
              "Home Delivery"
              "Milk Delivery App"
              "Online Milk Delivery"
              "Online Milk"
              "Milk delivery bhubaneswar"
              "milk delivery kolkata"
              "milk delivery cuttack"
              "milk buy app"
              "bb daily"
              "milk basket"
              "Pure milk"
              "Bread and Bakery"
              "Muffins"
              "Muffin delivery"
        ],
        publiclyIndex: true,
        locallyIndex: true,
        contentMetadata: BranchContentMetaData()
          ..addCustomMetadata('refcode', referral)
          ..addCustomMetadata('refname', name),
      );
      BranchLinkProperties lp = BranchLinkProperties(
        //alias: 'flutterplugin', //define link url,
        channel: 'app',
        feature: 'app',
        stage: 'new share',
        tags: ['refer', 'refer&earn', 'refer & earn', 'referral'],
        campaign: 'referral-promo',
      );
      lp.addControlParam('url', 'https://dailymoo.in/');
      _lp = lp;
      _buo = buo;
      BranchResponse response =
          await FlutterBranchSdk.getShortUrl(buo: buo, linkProperties: lp);
      if (response.success) {
        _dynamicUrl = response.result;
      } else {
        print('Error : ${response.errorCode} - ${response.errorMessage}');
      }
    } catch (e, stacktrace) {
      sendBugReport(error: e, stacktrace: stacktrace);
    }
  }

  showShareSheet(
      {required String messageText,
      required String androidMessageTitle,
      required String androidSharingTitle}) async {
    Share.share(messageText +
        " " +
        "${_dynamicUrl == null ? "" : _dynamicUrl.toString()}");
  }

  Future<void> getRefLink() async {
    try {
      setAppState(AppState.Busy);
      //showLoading();
      var respose = await ProfileImplementation().getProfile();
      respose.fold(
        (error) => debugPrint(error.message),
        (profile) async {
          _profile = profile;
          if (_profile != null) {
            _referral = _profile!.profile!.refcode!;
            _isRegistered = _profile != null;
            _refterm = _profile!.profile!.refterms!;
            _reftext = _profile!.profile!.reftext!;
            _refsend = _profile!.profile!.refsend!;
            _name = _profile!.profile!.name!;
            _redirecturl = _profile!.profile!.redirecturl!;
            _reflinkdesc = _profile!.profile!.reflinkdesc!;
            _reflinkicon = _profile!.profile!.reflinkicon!;
            _reflinktitle = _profile!.profile!.reflinktitle!;
            _reficon = _profile!.profile!.reficon!;
          }
          await setUrl(
            _referral,
            _isRegistered,
            _refterm,
            _reftext,
            _refsend,
            _name,
            _redirecturl,
            _reflinkdesc,
            _reflinkicon,
            _reflinktitle,
            _reficon,
          );
        },
      );
      setAppState(AppState.Idle);
      //closeLoading();
    } catch (e, stacktrace) {
      sendBugReport(error: e, stacktrace: stacktrace);
      setAppState(AppState.Idle);
      //closeLoading();
    }
  }
}
