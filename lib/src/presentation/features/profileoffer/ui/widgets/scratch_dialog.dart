import 'dart:convert';
import 'package:dailymoo/src/core/app_events.dart';
import 'package:dailymoo/src/core/appeventhandler.dart';
import 'package:dailymoo/src/core/services/api_service.dart';
import 'package:dailymoo/src/infrastructure/models/scratch_cards.dart';
import 'package:dailymoo/src/presentation/shared/scratch_box.dart';
import 'package:flutter/material.dart';

import 'package:http/http.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ScratchDialog extends StatefulWidget {
  final String tag;
  final String offer;
  final String scratchCard;
  final String id;
  final List<ScratchCard> dupScratchCard;
  final int index;
  final String icons;

  const ScratchDialog({
    Key? key,
    this.tag = "",
    this.offer = "",
    this.scratchCard = "",
    this.id = "",
    required this.dupScratchCard,
    this.index = 0,
    this.icons = "",
  }) : super(key: key);

  @override
  _ScratchDialogState createState() => _ScratchDialogState();
}

class _ScratchDialogState extends State<ScratchDialog> {
  String at = "";
  List<ScratchCard> _dupScratch = [];

  @override
  void initState() {
    super.initState();
    _dupScratch = widget.dupScratchCard;
  }

  Future reedemOffer(String id) async {
    SharedPreferences _shared = await SharedPreferences.getInstance();
    String? v = _shared.getString('appVer');
    at = _shared.getString('at') ?? '';
    var queryParams = {'access_token': '$at', 'id': '$id', 'v': v};
    Response res =
        await post(Uri.parse(ApiService.REEDEM_CARD), body: queryParams);
    Map<String, dynamic> _resMap = await json.decode(res.body);
    if (_resMap['ResponseCode'] == 200) {
      AppEventHandler.sendEvent(
          eventName: AppEvents.SCRATCHCARD_SUCCESS, eventValue: _resMap);

      setState(() {
        _dupScratch[widget.index].status = "1";
      });
      Navigator.of(context).pop(_dupScratch);
    } else {
      Navigator.of(context).pop();
      AppEventHandler.sendEvent(
          eventName: AppEvents.SCRATCHCARD_FAILED, eventValue: _resMap);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent.withOpacity(0.85),
      body: SafeArea(
        child: Stack(
          children: [
            Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Scratch to win!",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                    ),
                  ),
                  SizedBox(height: 20),
                  Hero(
                    tag: widget.tag,
                    child: Material(
                      child: ScratchBox(
                        offer: widget.offer,
                        scratchCard: widget.scratchCard,
                        icons: widget.icons,
                        onScratch: () {
                          reedemOffer(widget.id);
                        },
                      ),
                    ),
                  ),
                  SizedBox(height: 20),
                  Text(
                    "Chance to win free subscription",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                    ),
                  ),
                ],
              ),
            ),
            Positioned(
              top: 40,
              left: 10,
              child: MaterialButton(
                color: Colors.white.withOpacity(0.2),
                shape: CircleBorder(),
                child: Icon(
                  Icons.close,
                  color: Colors.white,
                ),
                onPressed: () => Navigator.of(context).pop(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
