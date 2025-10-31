import 'package:auto_size_text/auto_size_text.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:dailymoo/src/core/app_color.dart';
import 'package:dailymoo/src/core/app_constants.dart';
import 'package:dailymoo/src/core/app_events.dart';
import 'package:dailymoo/src/core/appeventhandler.dart';
import 'package:dailymoo/src/core/services/api_service.dart';
import 'package:dailymoo/src/core/styles.dart';
import 'package:dailymoo/src/infrastructure/models/product/localproduct.dart';
import 'package:dailymoo/src/presentation/features/product/ui/product_screen.dart';
import 'package:dailymoo/src/presentation/shared/fade_animation.dart';
import 'package:dough/dough.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class MealsView extends StatefulWidget {
  final Product p;
  final GlobalKey<ScaffoldState> scaffoldKey;

  const MealsView({
    Key? key,
    required this.p,
    required this.scaffoldKey,
  }) : super(key: key);

  @override
  _MealsViewState createState() => _MealsViewState();
}

class _MealsViewState extends State<MealsView> {
  bool isClicked = false;
  bool almostZero = false;

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    var _currentTextScaleFactor = MediaQuery.of(context).textScaleFactor;
    var _isTextScaled = _currentTextScaleFactor > 1.0;
    print('Product ${widget.p.id} ${widget.p.category} ${widget.p.name}');
    return GestureDetector(
      onTap: () {
        AppEventHandler.sendEvent(
            eventName: AppEvents.PRODUCT_CLICKED,
            eventValue: {
              'Content_ID': widget.p.id,
              'Content_Type': widget.p.category,
              'Currency': 'INR',
              'ValueToSum': widget.p.price,
              'package': widget.p.package,
              'timeStamp': DateTime.now().toIso8601String(),
            });
        if (widget.p.view == "1") {
          Get.to(() => ProductScreen(product: widget.p));
        } else if (widget.p.view == "2") {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                'Coming Soon',
                style: TextStyle(color: Colors.white),
              ),
            ),
          );
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                'Not available in your area',
                style: TextStyle(color: Colors.white),
              ),
            ),
          );
        }
      },
      child: FadeAnimation(
        delay: 2,
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: AspectRatio(
            aspectRatio: 0.7,
            child: SizedBox(
              height: 250,
              width: 200,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Flexible(
                    flex: 5,
                    child: PhysicalModel(
                      color: Colors.grey.withOpacity(0.5),
                      elevation: 12.0,
                      borderRadius: BorderRadius.only(
                        topRight: Radius.circular(54.0),
                        topLeft: Radius.circular(16.0),
                      ),
                      child: ClipRRect(
                        borderRadius:
                            BorderRadius.only(topLeft: Radius.circular(16.0)),
                        child: DecoratedBox(
                          child: Stack(
                            clipBehavior: Clip.antiAlias,
                            children: [
                              Positioned(
                                left: -165,
                                top: -165,
                                child: Container(
                                  height: 300,
                                  width: 300,
                                  decoration: BoxDecoration(
                                    color: Colors.lightGreen.shade200,
                                    shape: BoxShape.circle,
                                  ),
                                ),
                              ),
                              Positioned(
                                top: 0,
                                // left: 15,
                                child: FadeAnimation(
                                  delay: 0.1,
                                  child: Align(
                                    alignment: Alignment.center,
                                    child: PressableDough(
                                      child: ProductImage(
                                        title: widget.p.pname!,
                                        icon: widget.p.icon,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              Positioned.fill(
                                bottom: 10,
                                child: Padding(
                                  padding: EdgeInsets.symmetric(
                                      horizontal: _isTextScaled ? 4.0 : 16.0),
                                  child: Column(
                                    mainAxisSize: MainAxisSize.max,
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Spacer(flex: 8),
                                      Flexible(
                                        flex: 4,
                                        fit: FlexFit.tight,
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Flexible(
                                              flex: 4,
                                              fit: FlexFit.tight,
                                              child: AutoSizeText(
                                                widget.p.name!,
                                                maxLines: 3,
                                                textAlign: TextAlign.left,
                                                overflow: TextOverflow.ellipsis,
                                                style: TextStyle(
                                                  fontWeight: FontWeight.bold,
                                                  // fontSize:
                                                  //     ScreenUtil().setSp(13)
                                                  fontSize: 13,
                                                  color: Colors.black54,
                                                ),
                                                textScaleFactor: widget.p.name!
                                                                .length >=
                                                            15 &&
                                                        _isTextScaled
                                                    ? 1.0
                                                    : _currentTextScaleFactor,
                                                maxFontSize: 13,
                                              ),
                                            ),
                                            Spacer(),
                                            Column(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.center,
                                              children: [
                                                Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment.center,
                                                  children: [
                                                    Icon(
                                                      Icons.currency_rupee,
                                                      size:
                                                          20, // Adjust the size as needed
                                                      color: AppColor.darkText,
                                                    ),
                                                    SizedBox(
                                                        width:
                                                            4), // Adds a small space between the icon and the text
                                                    AutoSizeText(
                                                      '${widget.p.price}',
                                                      textAlign:
                                                          TextAlign.center,
                                                      style: const TextStyle(
                                                        fontWeight:
                                                            FontWeight.bold,
                                                        fontSize: 18,
                                                        color:
                                                            AppColor.darkText,
                                                      ),
                                                      maxFontSize: 18,
                                                    ),
                                                  ],
                                                ),
                                                Visibility(
                                                  visible: int.parse(
                                                          widget.p.price!) <
                                                      int.parse(
                                                          widget.p.baseprice),
                                                  child: Row(
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .center,
                                                    children: [
                                                      Icon(
                                                        Icons.currency_rupee,
                                                        size:
                                                            18, // Adjust the size as needed
                                                        color: Colors.grey[500],
                                                      ),
                                                      SizedBox(
                                                          width:
                                                              4), // Adds a small space between the icon and the text
                                                      AutoSizeText(
                                                        '${widget.p.baseprice}',
                                                        textAlign:
                                                            TextAlign.center,
                                                        style: TextStyle(
                                                          fontWeight:
                                                              FontWeight.bold,
                                                          fontSize: 14,
                                                          color:
                                                              Colors.grey[500],
                                                          decoration:
                                                              TextDecoration
                                                                  .lineThrough,
                                                          decorationColor:
                                                              Colors.grey[500],
                                                          decorationThickness:
                                                              1.5,
                                                        ),
                                                        maxFontSize: 14,
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                      ),
                                      AutoSizeText(
                                        widget.p.package!,
                                        style: TextStyle(
                                          fontSize: 12,
                                          color: Colors.black54,
                                        ),
                                        maxFontSize: 12,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              Positioned(
                                child: Align(
                                  alignment: FractionalOffset.topRight,
                                  child: Visibility(
                                    visible: widget.p.isNew,
                                    child: SizedBox(
                                      height: 45,
                                      width: 45,
                                      child: DecoratedBox(
                                        decoration: BoxDecoration(
                                          shape: BoxShape.circle,
                                          color: AppColor.primaryColor,
                                        ),
                                        child: Center(
                                          child: Text(
                                            'NEW',
                                            style: TextStyle(
                                              color: Colors.white,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          decoration: BoxDecoration(
                            color: Colors.grey.shade200,
                            borderRadius: BorderRadius.only(
                              topRight: Radius.circular(54.0),
                              topLeft: Radius.circular(16.0),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  Flexible(
                    flex: 1,
                    child: Container(
                      decoration: BoxDecoration(
                        color: AppColor.primaryColor,
                        borderRadius: BorderRadius.only(
                          bottomLeft: Radius.circular(16.0),
                          bottomRight: Radius.circular(16.0),
                        ),
                      ),
                      padding: const EdgeInsets.all(8.0),
                      child: Text(
                        widget.p.isBundle ? 'ORDER' : 'SUBSCRIBE',
                        textAlign: TextAlign.center,
                        style: AppTextStyle.capsText,
                      ),
                    ),
                  )
                ],
              ),
            ),
          ),
        ),
      ),
      // child: Stack(
      //   children: <Widget>[
      //     FadeAnimation(
      //       delay: 2,
      //       child: Padding(
      //         padding: EdgeInsets.only(top: 6, left: 8, right: 8, bottom: 0),
      //         child: ClipRRect(
      //           borderRadius: BorderRadius.only(
      //             bottomRight: Radius.circular(ScreenUtil().setHeight(16.0)),
      //             bottomLeft: Radius.circular(ScreenUtil().setHeight(16.0)),
      //             topLeft: Radius.circular(ScreenUtil().setHeight(16.0)),
      //             topRight: Radius.circular(ScreenUtil().setHeight(54.0)),
      //           ),
      //           child: Container(
      //             decoration: BoxDecoration(
      //               gradient: LinearGradient(
      //                 colors: [
      //                   AppColor.backgroudColor,
      //                   Colors.grey.shade100,
      //                   Colors.grey.shade200,
      //                 ],
      //                 begin: Alignment.topLeft,
      //                 end: Alignment.bottomRight,
      //               ),
      //             ),
      //             child: Stack(
      //               children: [
      //                 FadeAnimation(
      //                   delay: 0.4,
      //                   child: Padding(
      //                     padding:
      //                         EdgeInsets.only(top: ScreenUtil().setHeight(188)),
      //                     child: Column(
      //                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
      //                       children: [
      //                         Expanded(
      //                           flex: 4,
      //                           child: Padding(
      //                             padding: EdgeInsets.symmetric(
      //                               horizontal: ScreenUtil().setWidth(12),
      //                             ),
      //                             child: Row(
      //                               mainAxisAlignment:
      //                                   MainAxisAlignment.spaceBetween,
      //                               crossAxisAlignment:
      //                                   CrossAxisAlignment.start,
      //                               children: [
      //                                 Expanded(
      //                                   flex: 2,
      //                                   child: Column(
      //                                     mainAxisAlignment:
      //                                         MainAxisAlignment.end,
      //                                     crossAxisAlignment:
      //                                         CrossAxisAlignment.start,
      //                                     children: <Widget>[
      //                                       Expanded(
      //                                         flex: 3,
      //                                         child: AutoSizeText(
      //                                           "${widget.p.name}",
      //                                           textAlign: TextAlign.left,
      //                                           style: TextStyle(
      //                                             fontWeight: FontWeight.bold,
      //                                             // fontSize:
      //                                             //     ScreenUtil().setSp(13),
      //                                             color: Colors.black54,
      //                                           ),
      //                                           maxLines: 2,
      //                                           // maxFontSize: 13,
      //                                           textScaleFactor: 1,
      //                                           overflow: TextOverflow.ellipsis,
      //                                         ),
      //                                       ),
      //                                       Expanded(
      //                                         flex: 2,
      //                                         child: Row(
      //                                           mainAxisAlignment:
      //                                               MainAxisAlignment.start,
      //                                           crossAxisAlignment:
      //                                               CrossAxisAlignment.start,
      //                                           children: <Widget>[
      //                                             AutoSizeText(
      //                                               "${widget.p.package}",
      //                                               style: TextStyle(
      //                                                 fontSize: ScreenUtil()
      //                                                     .setSp(12),
      //                                                 color: Colors.black54,
      //                                               ),
      //                                               maxFontSize: 12,
      //                                             ),
      //                                           ],
      //                                         ),
      //                                       ),
      //                                     ],
      //                                   ),
      //                                 ),
      //                                 Expanded(
      //                                   child: Row(
      //                                     mainAxisAlignment:
      //                                         MainAxisAlignment.end,
      //                                     crossAxisAlignment:
      //                                         CrossAxisAlignment.start,
      //                                     children: <Widget>[
      //                                       AutoSizeText(
      //                                         '₹ ',
      //                                         style: TextStyle(
      //                                           fontWeight: FontWeight.w500,
      //                                           fontSize:
      //                                               ScreenUtil().setSp(14.9),
      //                                           color: AppColor.darkText,
      //                                         ),
      //                                         maxFontSize: 18,
      //                                       ),
      //                                       AutoSizeText(
      //                                         "${widget.p.price}",
      //                                         textAlign: TextAlign.center,
      //                                         style: TextStyle(
      //                                           fontWeight: FontWeight.bold,
      //                                           fontSize:
      //                                               ScreenUtil().setSp(18),
      //                                           color: AppColor.darkText,
      //                                         ),
      //                                         maxFontSize: 18,
      //                                       ),
      //                                     ],
      //                                   ),
      //                                 )
      //                               ],
      //                             ),
      //                           ),
      //                         ),
      //                         Padding(
      //                           padding: const EdgeInsets.only(top: 8.0),
      //                           child: Container(
      //                             width: double.infinity,
      //                             decoration: BoxDecoration(
      //                               color: (widget.p.view == "2")
      //                                   ? Colors.white
      //                                   : AppColor.primaryColor,
      //                               borderRadius: BorderRadius.only(
      //                                 bottomRight: Radius.circular(
      //                                     ScreenUtil().setHeight(16)),
      //                                 bottomLeft: Radius.circular(
      //                                     ScreenUtil().setHeight(16)),
      //                               ),
      //                               border: Border.all(
      //                                   color: AppColor.primaryColor),
      //                               boxShadow: <BoxShadow>[
      //                                 BoxShadow(
      //                                     color: Colors.grey.withOpacity(0.4),
      //                                     offset: Offset(6.0, 6.0),
      //                                     blurRadius: 6.0),
      //                               ],
      //                             ),
      //                             child: Padding(
      //                               padding: EdgeInsets.symmetric(
      //                                 vertical: ScreenUtil().setWidth(6),
      //                               ),
      //                               child: Text(
      //                                 widget.p.view == "2"
      //                                     ? "COMING SOON"
      //                                     : "SUBSCRIBE",
      //                                 textAlign: TextAlign.center,
      //                                 style: TextStyle(
      //                                   // fontWeight: FontWeight.bold,
      //                                   fontSize: ScreenUtil().setSp(14),
      //                                   letterSpacing: 0.2,
      //                                   color: (widget.p.view == "2")
      //                                       ? AppColor.primaryColor
      //                                       : Colors.white,
      //                                 ),
      //                               ),
      //                             ),
      //                           ),
      //                         ),
      //                       ],
      //                     ),
      //                   ),
      //                 ),
      //                 Positioned(
      //                   left: -100,
      //                   top: -100,
      //                   child: CircleAvatar(
      //                     radius: 130,
      //                     backgroundColor: AppColor.darkBack.withOpacity(0.5),
      //                   ),
      //                 ),
      //               ],
      //             ),
      //           ),
      //         ),
      //       ),
      //     ),
      //     Positioned(
      //       top: 15,
      //       left: 15,
      //       child: FadeAnimation(
      //         delay: 0.1,
      //         child: Align(
      //           alignment: Alignment.center,
      //           child: PressableDough(
      //             child: _img(widget.p.icon, widget.p.pname!),
      //           ),
      //         ),
      //       ),
      //     ),
      //   ],
      // ),
    );
  }
}

class ProductImage extends StatelessWidget {
  const ProductImage({Key? key, this.icon, required this.title})
      : super(key: key);

  final String? icon;
  final String title;

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    return Hero(
      tag: title,
      child: ConstrainedBox(
        constraints: new BoxConstraints(
          maxWidth: width / 3.3,
          maxHeight: width / 3.3,
          minHeight: width / 3.7,
          minWidth: width / 3.7,
        ),
        child: CachedNetworkImage(
          imageUrl: (icon == null)
              ? AppConstants.DEFAULT_IMAGE
              : "${ApiService.ASSETS_API}$icon",
          placeholder: (context, url) =>
              Image.asset("assets/icons/placeholder.png"),
          errorWidget: (context, url, error) => Icon(Icons.error),
          fit: BoxFit.contain,
        ),
      ),
    );
  }
}
