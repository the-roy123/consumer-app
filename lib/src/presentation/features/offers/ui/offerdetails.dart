import 'package:auto_size_text/auto_size_text.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:dailymoo/src/core/app_color.dart';
import 'package:flutter/material.dart';

class OffersDetails extends StatefulWidget {
  final String url;
  final String keyword;
  final String description;
  final String image;
  final String? referral;
  final bool? isRegistered;
  final String? username;
  final String title;

  const OffersDetails({
    Key? key,
    required this.url,
    required this.keyword,
    required this.description,
    required this.image,
    this.referral,
    this.isRegistered,
    this.username,
    required this.title,
  }) : super(key: key);

  @override
  _OffersDetailsState createState() => _OffersDetailsState();
}

class _OffersDetailsState extends State<OffersDetails> {
  @override
  void initState() {
    super.initState();
    // CleverTapPlugin.recordEvent("Offer Clicked", {
    //   "title": "${widget.title}",
    //   "name": "${widget.username}",
    //   "description": "${widget.description}"
    // });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(20),
      child: ListView(
        shrinkWrap: true,
        children: [
          _title(context),
          _details(context),
        ],
      ),
    );
  }

  Widget _title(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          "${widget.title}",
          style: TextStyle(
            color: AppColor.darkText,
            fontWeight: FontWeight.bold,
            fontSize: 21,
          ),
        ),
        Spacer(),
        MaterialButton(
          color: Colors.grey.shade200,
          shape: CircleBorder(),
          child: Icon(
            Icons.close,
            color: Colors.grey.shade600,
          ),
          onPressed: () => Navigator.pop(context),
        ),
      ],
    );
  }

  Widget _details(BuildContext context) {
    String d = "\u2022 ${widget.description.replaceAll("\r\n", "\r\n\u2022 ")}";
    return ListView(
      shrinkWrap: true,
      physics: ClampingScrollPhysics(),
      children: [
        CachedNetworkImage(
          height: 180,
          width: double.infinity,
          imageUrl: widget.image,
          placeholder: (context, url) => Image.asset(
            "assets/icons/placeholder.png",
          ),
          imageBuilder: (context, imageProvider) => Container(
            decoration: BoxDecoration(
              image: DecorationImage(
                image: imageProvider,
              ),
            ),
          ),
          errorWidget: (context, url, error) => Container(
            child: Icon(Icons.error),
          ),
        ),
        Padding(
          padding: EdgeInsets.symmetric(vertical: 10),
          child: Text(
            "Details",
            style: TextStyle(
              color: AppColor.darkText,
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
        ),
        Container(
            padding: EdgeInsets.only(bottom: 10),
            height: 200,
            child: SingleChildScrollView(
              child: AutoSizeText(
                "$d",
                style: TextStyle(
                  color: Colors.grey,
                  fontSize: 12,
                ),
              ),
            )),
        Align(
          alignment: Alignment.centerRight,
          child: GestureDetector(
            // onTap: () {
            //   Navigator.of(context).push(
            //     MaterialPageRoute(
            //       builder: (context) => CustomWebView(
            //         url: widget.url,
            //         loading: widget.keyword,
            //       ),
            //     ),
            //   );
            // },
            child: Text(
              "\*T&C applicable",
              style: TextStyle(
                color: AppColor.primaryColor,
                fontSize: 12,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
