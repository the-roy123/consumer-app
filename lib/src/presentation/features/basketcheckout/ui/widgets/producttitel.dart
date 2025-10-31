// import 'package:auto_size_text/auto_size_text.dart';
// import 'package:cached_network_image/cached_network_image.dart';
// import 'package:flutter/material.dart';
// import 'package:velocity_x/velocity_x.dart';

// import 'package:dailymoo/src/core/app_color.dart';
// import 'package:dailymoo/src/core/services/api_service.dart';
// import 'package:dailymoo/src/infrastructure/models/product/localproduct.dart';
// import 'package:dailymoo/src/presentation/features/basketcheckout/controller/basketcheckout.dart';

// import 'rowprduct.dart';

// class ProductTitel extends StatelessWidget {
//   final Product product;
//   final String frequency;
//   final List<int> weakQuantity;
//   final String allQuantity;
//   final BasketCheckoutController controller;
//   const ProductTitel({
//     Key? key,
//     required this.product,
//     required this.frequency,
//     required this.weakQuantity,
//     required this.allQuantity,
//     required this.controller,
//   }) : super(key: key);

//   getFreq() async {
//     return await controller.getFreq(frequency);
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       child: Padding(
//         padding: EdgeInsets.symmetric(horizontal: 20),
//         child: Card(
//           shadowColor: Colors.grey.shade300,
//           child: ListView(
//             shrinkWrap: true,
//             physics: NeverScrollableScrollPhysics(),
//             children: [
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   Expanded(
//                     flex: 1,
//                     child: Padding(
//                       padding: EdgeInsets.symmetric(horizontal: 10),
//                       child: CachedNetworkImage(
//                         imageUrl: "${ApiService.ASSETS_API}${product.icon}",
//                         height: 100,
//                         width: 100,
//                         placeholder: (context, url) => Image.asset(
//                           "assets/icons/placeholder.png",
//                           height: 100,
//                           width: 100,
//                         ),
//                         errorWidget: (context, url, error) => Icon(Icons.error),
//                       ),
//                     ),
//                   ),
//                   Expanded(
//                     flex: 2,
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                       mainAxisSize: MainAxisSize.min,
//                       children: [
//                         AutoSizeText(
//                           "${product.name}",
//                           style: TextStyle(
//                             color: Colors.black54,
//                             fontSize: 14,
//                             fontWeight: FontWeight.bold,
//                           ),
//                           maxLines: 1,
//                         ),
//                         AutoSizeText(
//                           "${product.package} pack",
//                           style: TextStyle(
//                             color: Colors.grey,
//                             fontSize: 14,
//                           ),
//                           maxLines: 1,
//                         ),
//                         AutoSizeText(
//                           "₹ ${product.price}",
//                           style: TextStyle(
//                             fontWeight: FontWeight.bold,
//                             color: Colors.black54,
//                             fontSize: 18,
//                           ),
//                           maxLines: 1,
//                         )
//                       ],
//                     ),
//                   ),
//                 ],
//               ),
//               (frequency == "Customize")
//                   ? ListView(
//                       physics: NeverScrollableScrollPhysics(),
//                       shrinkWrap: true,
//                       children: [
//                         10.heightBox,
//                         RowProduct(
//                             keyVal: "Frequency",
//                             controller: controller,
//                             frequency: frequency),
//                         GridView.count(
//                           crossAxisCount: controller.weekDays.length,
//                           shrinkWrap: true,
//                           physics: NeverScrollableScrollPhysics(),
//                           children: List.generate(
//                             controller.weekDays.length,
//                             (index) => Padding(
//                               padding: EdgeInsets.symmetric(
//                                   horizontal: 10, vertical: 10),
//                               child: Material(
//                                 elevation: 4,
//                                 color: (weakQuantity[index] != 0)
//                                     ? AppColor.primaryColor
//                                     : Colors.white,
//                                 child: Center(
//                                   child: Text(
//                                     controller.weekDays[index],
//                                     textAlign: TextAlign.center,
//                                     style: TextStyle(
//                                       color: (weakQuantity[index] != 0)
//                                           ? Colors.white
//                                           : AppColor.primaryColor,
//                                       fontSize: 18,
//                                     ),
//                                   ),
//                                 ),
//                                 shape: RoundedRectangleBorder(
//                                   borderRadius: BorderRadius.circular(10),
//                                 ),
//                               ),
//                             ),
//                           ),
//                         ),
//                         GridView.count(
//                           shrinkWrap: true,
//                           crossAxisCount: controller.weekDays.length,
//                           physics: NeverScrollableScrollPhysics(),
//                           children: List.generate(
//                             controller.weekDays.length,
//                             (index) => Padding(
//                               padding: EdgeInsets.symmetric(horizontal: 10),
//                               child: Material(
//                                 color: Colors.white,
//                                 child: Center(
//                                   child: Text(
//                                     weakQuantity[index].toString(),
//                                     textAlign: TextAlign.center,
//                                     style: TextStyle(
//                                       fontWeight: FontWeight.bold,
//                                       color: Colors.black54,
//                                       fontSize: 18,
//                                     ),
//                                   ),
//                                 ),
//                                 shape: RoundedRectangleBorder(
//                                   borderRadius: BorderRadius.circular(25),
//                                 ),
//                               ),
//                             ),
//                           ),
//                         ),
//                       ],
//                     )
//                   : Card(
//                       shadowColor: Colors.grey.shade300,
//                       margin: EdgeInsets.zero,
//                       child: Column(
//                         children: [
//                           10.heightBox,
//                           RowProduct(
//                               keyVal: "Frequency",
//                               controller: controller,
//                               frequency: frequency),
//                           Row(
//                             children: [
//                               Expanded(
//                                 flex: 1,
//                                 child: Padding(
//                                   padding: EdgeInsets.only(left: 20),
//                                   child: AutoSizeText(
//                                     "Quantity",
//                                     style: TextStyle(
//                                       color: Colors.grey,
//                                       fontSize: 14,
//                                       fontWeight: FontWeight.w500,
//                                     ),
//                                     maxLines: 1,
//                                   ),
//                                 ),
//                               ),
//                               Expanded(
//                                 flex: 2,
//                                 child: AutoSizeText(
//                                   "$allQuantity",
//                                   softWrap: true,
//                                   style: TextStyle(
//                                     fontWeight: FontWeight.bold,
//                                     color: Colors.black54,
//                                     fontSize: 16,
//                                   ),
//                                   maxLines: 1,
//                                 ),
//                               ),
//                             ],
//                           ),
//                           10.heightBox,
//                         ],
//                       ),
//                     )
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
