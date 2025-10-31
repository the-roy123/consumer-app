import 'package:cached_network_image/cached_network_image.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:dailymoo/src/core/app_color.dart';
import 'package:dailymoo/src/core/services/api_service.dart';
import 'package:dailymoo/src/infrastructure/models/offers.dart';
import 'package:dailymoo/src/presentation/features/offers/ui/offerdetails.dart';
import 'package:dailymoo/src/presentation/features/profileoffer/controller/profileoffer.dart';
import 'package:flutter/material.dart';

class ImageCarousel extends StatelessWidget {
  final ProfileOfferController controller;
  const ImageCarousel({Key? key, required this.controller}) : super(key: key);

  Future<Widget?> _showSheet(BuildContext context, String url, String key,
      String description, String image, String title) {
    return showModalBottomSheet(
      isScrollControlled: true,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(
            10,
          ),
          topRight: Radius.circular(
            10,
          ),
        ),
      ),
      context: context,
      builder: (BuildContext context) {
        return OffersDetails(
          url: url,
          keyword: key,
          description: description,
          image: image,
          title: title,
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    List<Offer> _o = [];
    controller.offers.offers!.forEach((o) {
      if (o!.type!.contains("offer")) {
        _o.add(o);
      }
    });
    return _o.length != 0
        ? CarouselSlider.builder(
            options: CarouselOptions(
              enlargeCenterPage: true,
              enableInfiniteScroll: false,
              autoPlayInterval: Duration(seconds: 5),
              autoPlayAnimationDuration: Duration(milliseconds: 300),
              initialPage: 0,
              autoPlay: true,
              viewportFraction: 0.95,
              aspectRatio: 2060 / 868,
            ),
            itemCount: _o.length,
            itemBuilder: (BuildContext context, int i, _) {
              return GestureDetector(
                onTap: () {
                  _showSheet(
                    context,
                    "${ApiService.OFFERS_TERMS}${_o[i].name!.toLowerCase()}",
                    _o[i].name!.toLowerCase(),
                    _o[i].description!,
                    "${ApiService.ASSETS_API}${_o[i].icon}",
                    _o[i].title!,
                  );
                },
                child: CachedNetworkImage(
                  imageUrl: "${ApiService.ASSETS_API}${_o[i].icon}",
                  placeholder: (context, url) => Image.asset(
                    "assets/icons/placeholder.png",
                  ),
                  imageBuilder: (context, imageProvider) => Padding(
                    padding: EdgeInsets.symmetric(vertical: 10),
                    child: Card(
                      margin: EdgeInsets.zero,
                      color: Colors.transparent,
                      elevation: 8,
                      shadowColor: Colors.black38,
                      child: Container(
                        margin: EdgeInsets.zero,
                        padding: EdgeInsets.zero,
                        decoration: BoxDecoration(
                          color: Colors.grey,
                          borderRadius: BorderRadius.all(
                            Radius.circular(10),
                          ),
                          image: DecorationImage(
                            image: imageProvider,
                            fit: BoxFit.fill,
                          ),
                        ),
                      ),
                    ),
                  ),
                  errorWidget: (context, url, error) => Container(
                    child: Icon(Icons.error),
                  ),
                ),
              );
            },
          )
        : SizedBox(
            height: MediaQuery.of(context).size.height / 5,
            width: double.infinity,
            child: Center(
              child: Text(
                "Add money to your wallet to get offers recommendations.",
                style: TextStyle(
                  color: AppColor.primaryColor,
                  fontSize: 18,
                ),
                textAlign: TextAlign.center,
              ),
            ),
          );
  }
}
