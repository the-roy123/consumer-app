import 'package:cached_network_image/cached_network_image.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:dailymoo/src/core/services/api_service.dart';
import 'package:dailymoo/src/infrastructure/models/offers.dart';
import 'package:dailymoo/src/presentation/features/offers/ui/offerdetails.dart';
import 'package:flutter/material.dart';

class ImageCarousel extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    List<Offer> _o = [];
    Offers? _offers;
    _offers?.offers!.forEach((o) {
      if (o!.type!.contains("payment")) {
        _o.add(o);
      }
    });
    return CarouselSlider.builder(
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
      itemBuilder: (BuildContext context, int i, int r) {
        return GestureDetector(
          onTap: () {
            showModalBottomSheet(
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
                  url: "${ApiService.OFFERS_TERMS}${_o[i].name!.toLowerCase()}",
                  keyword: _o[i].name!.toLowerCase(),
                  description: _o[i].description!,
                  image: "${ApiService.ASSETS_API}${_o[i].icon}",
                  title: _o[i].title!,
                );
              },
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
                      Radius.circular(
                        10,
                      ),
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
    );
  }
}
