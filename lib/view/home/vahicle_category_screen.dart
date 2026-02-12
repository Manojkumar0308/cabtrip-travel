import 'package:customer/core/general_widgets/custom_appbar.dart';
import 'package:customer/core/share_preference.dart';
import 'package:customer/core/styles/colorsRes.dart';
import 'package:customer/provider/view_model/category_view_model.dart';
import 'package:customer/utils/box_shadow.dart';
import 'package:customer/utils/headings.dart';
import 'package:customer/view/home/widgets/network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class VehicleCategoryScreen extends StatefulWidget {
  const VehicleCategoryScreen({super.key});

  @override
  State<VehicleCategoryScreen> createState() => _VehicleCategoryScreenState();
}

class _VehicleCategoryScreenState extends State<VehicleCategoryScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(
      () => Provider.of<CategoryViewModel>(
        context,
        listen: false,
      ).vehicleCategoryApi(context),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppbar(screenName: 'Vehicle Category', showActions: false),
      body: Consumer<CategoryViewModel>(
        builder: (context, provider, child) {
          if (provider.isLoading) {
            return Center(child: CircularProgressIndicator());
          }
          return SingleChildScrollView(
            child: Column(
              children: List.generate(provider.categoryRes.data?.length ?? 0, (
                index,
              ) {
                return InkWell(
                  onTap: () {
                    if (SharePreference.tripType == "oneway") {
                      provider.categoryControllerOutstationOneway.text =
                          '${provider.categoryRes.data?[index].category}';
                    } else if (SharePreference.tripType == "round") {
                      provider.categoryControllerRoundTrip.text =
                          '${provider.categoryRes.data?[index].category}';
                    } else if (SharePreference.tripType == "local") {
                      provider.categoryControllerLocal.text =
                          '${provider.categoryRes.data?[index].category}';
                    } else if (SharePreference.tripType == "airport") {
                      provider.categoryControllerAirport.text =
                          '${provider.categoryRes.data?[index].category}';
                    }else{

                    }

                    provider.setVehicleId(
                      provider.categoryRes.data?[index].id ?? "",
                    );
                    Navigator.pop(context);
                  },
                  child: Padding(
                    padding: EdgeInsetsGeometry.only(bottom: 25.0),
                    child: Stack(
                      children: [
                        Container(
                          height: 100.h,
                          margin: EdgeInsets.only(left: 10, right: 10),
                          width: MediaQuery.of(context).size.width,
                          padding: EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            color: Colors.white,
                            boxShadow: BoxShadows.defaultShadow,
                          ),
                          child: CustomText(
                            text:
                                '${provider.categoryRes.data?[index].category}',
                            fontWeight: FontWeight.w600,
                            fontSize: 18,
                          ),
                        ),
                        Positioned(
                          bottom: 0,
                          right: 10,
                          child: ClipRRect(
                            borderRadius: BorderRadius.only(
                              bottomLeft: Radius.circular(45),
                              topLeft: Radius.circular(45),
                              bottomRight: Radius.circular(10),
                              topRight: Radius.circular(10),
                            ),
                            child: CustomCachedNetworkImage(
                              height: 100.h,
                              width: MediaQuery.of(context).size.width / 2.2,
                              imageUrl:
                                  '${provider.categoryRes.data?[index].imagePath}',
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }),
            ),
          );
        },
      ),
    );
  }
}
