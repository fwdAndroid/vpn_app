import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';
import 'package:vpn_app/helpers/constants.dart';

import '../models/faq_model.dart';
import '../services/api_services.dart';

class FAQScreen extends StatefulWidget {
  const FAQScreen({Key? key}) : super(key: key);

  @override
  State<FAQScreen> createState() => _FAQScreenState();
}

class _FAQScreenState extends State<FAQScreen> {
  final APIs _apIs = Get.put(APIs());

  @override
  void initState() {
    super.initState();
    _apIs.loadFAQ();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      //app bar
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        centerTitle: true,
        title: Text('faqs'.tr, style: const TextStyle(fontSize: 18)),
      ),

      body: _faqData(),
    );
  }

  _faqData() => GetBuilder<APIs>(
    builder: (api) {
      if (api.loading.value == true) {
        return _loadingWidget();
      }

      if (api.faqList.isEmpty) {
        return _noVPNFound();
      }
      return Container(
        margin: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
        decoration: BoxDecoration(
          color: secondry,
          borderRadius: BorderRadius.circular(12),
        ),
        child: ListView.builder(
          itemCount: api.faqList.length,
          shrinkWrap: true,
          physics: BouncingScrollPhysics(),
          padding: EdgeInsets.symmetric(vertical: 10, horizontal: 10),
          itemBuilder: (ctx, i) {
            FAQModel vpn = api.faqList[i];
            return Column(
              children: [
                Theme(
                  data: Theme.of(context).copyWith(
                    dividerColor: Colors.transparent,
                    colorScheme: const ColorScheme.light(primary: textPrimery),
                  ),
                  child: ExpansionTile(
                    tilePadding: EdgeInsets.zero,
                    title: Text(
                      vpn.title,
                      textAlign: TextAlign.start,
                      style: const TextStyle(
                        fontSize: 18,
                        color: Colors.white,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    expandedAlignment: Alignment.topLeft,
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(10.0),
                        child: Text(
                          vpn.description,
                          style: const TextStyle(
                            fontSize: 16,
                            color: textSecondry,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Divider(color: textSecondry, thickness: 0.5),
              ],
            );
          },
        ),
      );
    },
  );

  _loadingWidget() => SizedBox(
    width: double.infinity,
    height: double.infinity,
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        //lottie animation
        LottieBuilder.asset(
          'assets/lottie/loading.json',
          width: Get.width * .7,
        ),

        //text
        Text(
          'loading'.tr,
          style: const TextStyle(
            fontSize: 18,
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    ),
  );

  _noVPNFound() => Center(
    child: Text(
      'faq_not_found'.tr,
      style: const TextStyle(
        fontSize: 18,
        color: Colors.white,
        fontWeight: FontWeight.bold,
      ),
    ),
  );
}
