import 'package:dailymoo/src/core/services/shared_preferences_service.dart';
import 'package:dailymoo/src/infrastructure/models/customer_profile.dart';
import 'package:dailymoo/src/infrastructure/models/offers.dart';
import 'package:dailymoo/src/infrastructure/repositories/offer.dart';
import 'package:dailymoo/core/di/injection.dart';
import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';

import 'package:dailymoo/src/core/app_constants.dart';
import 'package:dailymoo/src/infrastructure/models/scratch_cards.dart';
import 'package:dailymoo/src/infrastructure/repositories/profile.dart';
import 'package:dailymoo/src/presentation/shared/base.dart';

class ProfileOfferController extends BaseController {
  final SharedPreferencesService _preferencesService =
      getIt<SharedPreferencesService>();

  List<ScratchCard> _scratchCard = [];
  List<ScratchCard> get scratchCard => _scratchCard;

  CustomerProfile? _profile;
  CustomerProfile? get profile => _profile;

  DateTime _doj = new DateTime(0);
  DateTime get doj => _doj;

  bool _neverShow = false;
  bool get neverShow => _neverShow;

  bool _alreadyReviewd = false;
  bool get alreadyReviewd => _alreadyReviewd;

  String _laterDate = "";
  String get laterDate => _laterDate;

  int _laterDiff = 0;
  int get laterDiff => _laterDiff;

  int _days = 0;
  int get days => _days;

  Offers _offers = new Offers(offers: []);
  Offers get offers => _offers;

  initValue() {
    _scratchCard = [];
    _profile = null;
    _doj = new DateTime(0);
    _neverShow = false;
    _alreadyReviewd = false;
    _laterDate = "";
    _laterDiff = 0;
    _days = 0;
    _offers = new Offers(offers: []);
    notifyListeners();
  }

  void updateScrachCard(dynamic value) {
    _scratchCard = value;
    notifyListeners();
  }

  setNeverShow(bool value) async {
    await _preferencesService.setBool(SpConstants.NEVERSHOW, value);
  }

  setLaterDate(String date) async {
    await _preferencesService.setString(SpConstants.LATERDATE, date);
  }

  setReview(bool value) async {
    await _preferencesService.setBool(SpConstants.REVIEWED, value);
  }

  Future<void> setProfile(
      {required String doj, required Future<Widget?> rateApp()}) async {
    try {
      setAppState(AppState.Busy);
      //showLoading();
      if (doj.isEmpty) {
        var response = await ProfileImplementation().getProfile();
        response.fold(
          (error) => showToast(error.message),
          (profile) {
            _profile = profile;
            if (_profile!.profile!.doj == null) {
              _doj = DateTime.parse(doj);
            } else {
              _doj = DateTime.now();
            }
          },
        );
      } else {
        if (doj.isNotEmpty) {
          _doj = DateTime.parse(doj);
        } else {
          _doj = DateTime.now();
        }
      }

      _neverShow = (await _preferencesService.getBool(SpConstants.NEVERSHOW,
          defaultValue: false))!;
      _alreadyReviewd = (await _preferencesService.getBool(SpConstants.REVIEWED,
          defaultValue: false))!;
      _laterDate = (await _preferencesService.getString(SpConstants.LATERDATE,
          defaultValue: ""))!;
      DateTime d;
      if (laterDate.isNotEmpty && laterDate.isNotEmpty) {
        d = DateTime.parse(laterDate);
      } else {
        d = DateTime.now();
      }
      _laterDiff = DateTime.now().difference(d).inDays;
      _days = DateTime.now().difference(_doj).inDays;

      if (days >= 7) {
        if (laterDiff >= 2 && neverShow != true && alreadyReviewd != true) {
          Future.delayed(Duration(seconds: 2), () async {
            DateFormat format = DateFormat('yyyy-MM-dd');
            await _preferencesService.setString(
                SpConstants.LATERDATE, format.format(DateTime.now()));
            rateApp();
          });
        }
      }
      setAppState(AppState.Idle);
      //closeLoading();
    } catch (e, stacktrace) {
      sendBugReport(error: e, stacktrace: stacktrace);
      setAppState(AppState.Idle);
      //closeLoading();
    }
  }

  Future<void> getScartchCard() async {
    try {
      setAppState(AppState.Busy);
      showLoading();
      var response = await ProfileImplementation().getScratchCard();
      response.fold(
        (error) => debugPrint(error.message),
        (cards) => _scratchCard = cards,
      );
      setAppState(AppState.Idle);
      closeLoading();
    } catch (e, stacktrace) {
      sendBugReport(error: e, stacktrace: stacktrace);
      setAppState(AppState.Idle);
      closeLoading();
    }
  }

  Future<void> getOffers() async {
    try {
      setAppState(AppState.Busy);
      //showLoading();
      var response = await OfferImplementation().getOffers();
      response.fold(
        (error) => showToast(error.message),
        (offers) => _offers = offers,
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
