import 'package:dailymoo/src/infrastructure/models/customer_profile.dart';
import 'package:dailymoo/src/presentation/features/help/ui/widegts/help_screen.dart';
import 'package:dailymoo/src/presentation/features/profileoffer/ui/offers_screen.dart';
import 'package:dailymoo/src/presentation/features/referral/ui/referral_screen.dart';
import 'package:dailymoo/src/presentation/features/transaction/ui/transaction_screen_new.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/route_manager.dart';
import 'package:google_fonts/google_fonts.dart';

class WalletOption extends StatelessWidget {
  WalletOption({
    Key? key,
    required this.icon,
    required this.text,
    required this.push,
    this.profile,
    this.args,
  }) : super(key: key);

  final String icon;
  final String text;
  final String push;
  final Profile? profile;
  final dynamic args;
  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    return Expanded(
      child: GestureDetector(
        onTap: () {
          switch (push) {
            case ("/transactions"):
              Get.to(
                () => NewTransactionScreen(),
              );
              break;
            case ("/offer"):
              Get.to(
                () => OffersScreen(doj: args["doj"]),
              );
              break;
            case ("/help"):
              Get.to(
                () => HelpScreen(
                  username: profile == null ? "" : profile!.name!,
                  email: profile == null ? "" : profile!.email!,
                  cno: profile == null ? "" : profile!.cno!,
                ),
              );
              break;
            case ("/referral"):
              Get.to(
                () => ReferralScreen(
                  referral: profile == null ? "" : profile!.refcode!,
                  isRegistered:
                      profile == null ? false : profile!.cno!.isNotEmpty,
                  refterm: profile == null ? "" : profile!.refterms!,
                  reftext: profile == null ? "" : profile!.reftext!,
                  refsend: profile == null ? "" : profile!.refsend!,
                  username: profile == null ? "" : profile!.name!,
                  redirecturl: profile == null ? "" : profile!.redirecturl!,
                  reflinkdesc: profile == null ? "" : profile!.reflinkdesc!,
                  reflinkicon: profile == null ? "" : profile!.reflinkicon!,
                  reflinktitle: profile == null ? "" : profile!.reflinktitle!,
                  reficon: profile == null ? "" : profile!.reficon!,
                ),
              );
              break;

            default:
          }
        },
        child: Container(
          width: width / 2,
          height: width / 6,
          margin: EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.all(Radius.circular(10)),
            boxShadow: <BoxShadow>[
              BoxShadow(
                color: Colors.grey.shade300,
                offset: Offset(5, 5),
                blurRadius: 10,
              )
            ],
          ),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 10),
            child: Row(
              children: [
                Flexible(
                  child: SvgPicture.asset(
                    "assets/svg/others/$icon.svg",
                    height: 38,
                    width: 38,
                  ),
                ),
                // Spacer(),
                SizedBox(
                  width: 2,
                ),
                Flexible(
                  flex: 2,
                  fit: FlexFit.tight,
                  child: Text(
                    "$text",
                    style: GoogleFonts.poppins(
                      textStyle: TextStyle(color: Colors.grey),
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
