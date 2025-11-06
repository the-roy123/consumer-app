import 'package:dailymoo/src/core/models/address.model.dart';
import 'package:flutter/foundation.dart';

final class AddressProvider extends ChangeNotifier {
  List<AddressModel> _addressList = [];
  List<AddressModel> get addressList => _addressList;

  void setAddressList(List<AddressModel> addrList) {
    _addressList = addrList;
  }
}
