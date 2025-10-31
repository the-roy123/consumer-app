import 'package:auto_size_text/auto_size_text.dart';
import 'package:dailymoo/src/core/app_constants.dart';
import 'package:dailymoo/src/presentation/features/help/controller/help.dart';
import 'package:flutter/material.dart';

import 'package:dailymoo/src/core/app_color.dart';
import 'package:dailymoo/src/presentation/shared/loader.dart';
import 'package:provider/provider.dart';

import 'faqdetails_screen.dart';

class FaqScreen extends StatefulWidget {
  @override
  _FaqScreenState createState() => _FaqScreenState();
}

class _FaqScreenState extends State<FaqScreen> {
  @override
  void initState() {
    super.initState();
    //CleverTapPlugin.recordScreenView("FAQ Screen");
    Future.delayed(Duration.zero, () {
      context.read<HelpController>().getFaq();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage("assets/background_image.png"),
            fit: BoxFit.fill,
          ),
        ),
        child: SafeArea(
          child: Consumer<HelpController>(
            builder: (context, controller, child) {
              return controller.appState == AppState.Busy
                  ? Loader()
                  : Padding(
                      padding: EdgeInsets.only(
                        left: 20,
                        right: 20,
                      ),
                      child:
                          NotificationListener<OverscrollIndicatorNotification>(
                        // ignore: missing_return
                        onNotification: (overscroll) {
                          overscroll.disallowIndicator();
                          return true;
                        },
                        child: ListView(
                          children: [
                            SizedBox(
                              height: 20,
                            ),
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                IconButton(
                                  icon: Icon(
                                    Icons.arrow_back_ios,
                                    color: AppColor.darkText,
                                  ),
                                  onPressed: () => Navigator.pop(context),
                                ),
                                Text(
                                  "I want to?",
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: AppColor.darkText,
                                    fontSize: 26,
                                  ),
                                ),
                              ],
                            ),
                            ListView.builder(
                              physics: NeverScrollableScrollPhysics(),
                              primary: false,
                              shrinkWrap: true,
                              itemCount: controller.faqModel.length,
                              itemBuilder: (BuildContext context, int index) {
                                return GestureDetector(
                                  onTap: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => FaqDetails(
                                          content: controller
                                              .faqModel[index].content!,
                                          title:
                                              controller.faqModel[index].title!,
                                        ),
                                      ),
                                    );
                                  },
                                  child: Card(
                                    elevation: 4,
                                    child: SizedBox(
                                      height: 60,
                                      width: double.infinity,
                                      child: Padding(
                                        padding: EdgeInsets.symmetric(
                                          horizontal: 20,
                                        ),
                                        child: Row(
                                          children: [
                                            AutoSizeText(
                                              "${controller.faqModel[index].title}",
                                              style: TextStyle(
                                                color: Colors.black54,
                                                fontSize: 16,
                                              ),
                                              textAlign: TextAlign.left,
                                            ),
                                            Spacer(),
                                            Icon(
                                              Icons.arrow_forward_ios,
                                              color: Colors.grey,
                                            )
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                );
                              },
                            ),
                          ],
                        ),
                      ),
                    );
            },
          ),
        ),
      ),
    );
  }
}
