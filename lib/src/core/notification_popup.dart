import 'dart:convert';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:dailymoo/src/infrastructure/models/popup.dart';
import 'package:flutter/material.dart';

class NotificationPopUp extends StatefulWidget {
  final Popup? popup;

  const NotificationPopUp({Key? key, this.popup}) : super(key: key);

  @override
  _NotificationPopUpState createState() => _NotificationPopUpState();
}

class _NotificationPopUpState extends State<NotificationPopUp> {
  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      contentPadding: EdgeInsets.all(0.0),
      title:
          widget.popup?.head?.type == null || widget.popup?.head?.type == null
              ? Text("")
              : widget.popup?.head?.type == "image"
                  ? CachedNetworkImage(
                      imageUrl: widget.popup!.head!.item!,
                    )
                  : Text(
                      widget.popup!.head!.item!,
                      style: TextStyle(),
                    ),
      content: widget.popup?.body == null
          ? Text("")
          : widget.popup?.body?.type == "image"
              ? CachedNetworkImage(
                  imageUrl: widget.popup!.head!.item!,
                )
              : Text(
                  "${widget.popup?.body?.title}\n${widget.popup?.body?.description}",
                  style: TextStyle(),
                ),
      actions: widget.popup?.footer?.type == "" ||
              widget.popup?.footer?.type == null
          ? [
              TextButton(
                child: Text("Close"),
                onPressed: () {
                  Navigator.of(context).pop();
                },
              )
            ]
          : [
              widget.popup?.footer?.type == "button"
                  ? TextButton(
                      child: Text(widget.popup!.footer!.text!),
                      onPressed: () {
                        Navigator.of(context).pushNamed(
                            widget.popup!.footer!.path!,
                            arguments: jsonDecode(widget.popup!.footer!.args!));
                      },
                    )
                  : TextButton(
                      child: Text(widget.popup!.footer!.text!),
                      onPressed: () {
                        Navigator.of(context).pushNamed('/');
                      },
                    )
            ],
    );
  }
}
