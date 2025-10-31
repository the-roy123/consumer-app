import 'package:flutter/material.dart';

import 'package:shimmer/shimmer.dart';

class HomeShimmer extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      physics: BouncingScrollPhysics(),
      slivers: [
        SliverAppBar(
          automaticallyImplyLeading: false,
          elevation: 0,
          toolbarHeight: 80,
          backgroundColor: Colors.transparent,
          title: Center(
            child: _titleText(),
          ),
        ),
        SliverList(
          delegate: SliverChildListDelegate(
            [
              _imageCarousel(),
              _noSubscription()
              // _calender(),
            ],
          ),
        ),
      ],
    );
  }

  Widget _imageCarousel() {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: 12,
      ),
      child: Shimmer.fromColors(
        direction: ShimmerDirection.ltr,
        baseColor: Colors.grey.shade100,
        highlightColor: Colors.grey.shade200,
        child: AspectRatio(
          aspectRatio: 2060 / 868,
          child: Container(
            height: 300,
            width: 600,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.all(
                Radius.circular(10),
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.shade200,
                  //spreadRadius: ScreenUtil().setWidth(2),
                  blurRadius: 6,
                  offset: Offset(0, 6), // changes position of shadow
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _titleText() {
    return Padding(
      padding: EdgeInsets.symmetric(
        vertical: 20,
      ),
      child: Row(
        // mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Shimmer.fromColors(
                direction: ShimmerDirection.ltr,
                // period: Duration(milliseconds: 5000),
                baseColor: Colors.grey.shade100,

                highlightColor: Colors.grey.shade200,
                child: Container(
                  height: 16,
                  width: 100,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.all(Radius.circular(40)),
                  ),
                ),
              ),
              SizedBox(
                height: 10,
              ),
              Shimmer.fromColors(
                direction: ShimmerDirection.ltr,
                // period: Duration(milliseconds: 5000),
                baseColor: Colors.grey.shade100,
                highlightColor: Colors.grey.shade200,
                child: Container(
                  height: 14,
                  width: 60,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.all(Radius.circular(40)),
                  ),
                ),
              ),
            ],
          ),
          Spacer(),
          Shimmer.fromColors(
            direction: ShimmerDirection.ltr,
            // period: Duration(milliseconds: 5000),
            baseColor: Colors.grey.shade100,
            highlightColor: Colors.grey.shade200,
            child: Container(
              // padding: EdgeInsets.zero,
              // elevation: 4,
              // shape: CircleBorder(),
              height: 40,
              width: 40,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.all(Radius.circular(40)),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.5),
                    //spreadRadius: ScreenUtil().setWidth(2),
                    blurRadius: 4,
                    offset: Offset(0, 0), // changes position of shadow
                  ),
                ],
              ),
            ),
          ),
          SizedBox(
            width: 10,
          ),
          Shimmer.fromColors(
            direction: ShimmerDirection.ltr,
            // period: Duration(milliseconds: 5000),
            baseColor: Colors.grey.shade100,
            highlightColor: Colors.grey.shade200,
            child: Container(
              // padding: EdgeInsets.zero,
              // elevation: 4,
              // shape: CircleBorder(),
              height: 40,
              width: 40,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.all(Radius.circular(40)),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.5),
                    //spreadRadius: ScreenUtil().setWidth(2),
                    blurRadius: 4,
                    offset: Offset(0, 0), // changes position of shadow
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _noSubscription() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(
            height: 20,
          ),
          Shimmer.fromColors(
            direction: ShimmerDirection.ltr,
            // period: Duration(milliseconds: 5000),
            baseColor: Colors.grey.shade100,

            highlightColor: Colors.grey.shade200,
            child: Container(
              height: 16,
              width: 200,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.all(Radius.circular(10)),
              ),
            ),
          ),
          GridView.builder(
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            padding: EdgeInsets.symmetric(
              horizontal: 30,
              // vertical: 20,
            ),
            itemCount: 6,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              childAspectRatio: 0.75,
              crossAxisCount: 2,
              // mainAxisSpacing: 10,
              crossAxisSpacing: 20,
            ),
            controller: new ScrollController(keepScrollOffset: false),
            itemBuilder: (context, index) {
              return _categoryCards();
            },
          ),
        ],
      ),
    );
  }

  Widget _categoryCards() {
    return Shimmer.fromColors(
      direction: ShimmerDirection.ltr,
      // period: Duration(milliseconds: 5000),
      baseColor: Colors.grey.shade100,
      highlightColor: Colors.grey.shade200,
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 8),
        child: Container(
          height: 500,
          width: 300,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.only(
              bottomRight: Radius.circular(16.0),
              bottomLeft: Radius.circular(16.0),
              topLeft: Radius.circular(16.0),
              topRight: Radius.circular(16.0),
            ),
          ),
        ),
      ),
    );
  }
}
