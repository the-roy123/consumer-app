import 'package:cached_network_image/cached_network_image.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:dailymoo/src/core/services/api_service.dart';
import 'package:dailymoo/src/infrastructure/models/offers.dart';
import 'package:dailymoo/src/presentation/features/offers/ui/offerdetails.dart';
import 'package:flutter/material.dart';

class OffersCarousel extends StatelessWidget {
  const OffersCarousel({
    Key? key,
    required this.offers,
  }) : super(key: key);

  final List<Offer?> offers;

  void showDialog(BuildContext context, int i) {
    showModalBottomSheet(
      isScrollControlled: true,
      context: context,
      builder: (BuildContext context) => OffersDetails(
        url: "${ApiService.OFFERS_TERMS}${offers[i]!.name!.toLowerCase()}",
        keyword: offers[i]!.name!.toLowerCase(),
        description: offers[i]!.description!,
        image: "${ApiService.ASSETS_API}${offers[i]!.icon}",
        title: offers[i]!.title!,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return offers.length != 0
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
            itemCount: offers.length,
            itemBuilder: (BuildContext context, int i, _) {
              return GestureDetector(
                onTap: () => showDialog(context, i),
                child: OfferImage(
                  offer: offers[i],
                ),
              );
            },
          )
        : SizedBox();
  }
}

class OfferImage extends StatelessWidget {
  const OfferImage({
    Key? key,
    required this.offer,
  }) : super(key: key);

  final Offer? offer;

  @override
  Widget build(BuildContext context) {
    return CachedNetworkImage(
      imageUrl: "${ApiService.ASSETS_API}${offer!.icon}",
      placeholder: (context, url) => Image.asset(
        "assets/icons/placeholder.png",
      ),
      imageBuilder: (context, imageProvider) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: Card(
          margin: EdgeInsets.zero,
          color: Colors.transparent,
          elevation: 8.0,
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
        child: Icon(
          Icons.error,
        ),
      ),
    );
  }
}
