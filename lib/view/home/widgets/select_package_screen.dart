import 'package:customer/core/general_widgets/custom_appbar.dart';
import 'package:customer/core/share_preference.dart';
import 'package:customer/core/styles/colorsRes.dart';
import 'package:customer/logic/driverCounter/driver_count_cubit.dart';
import 'package:customer/provider/view_model/create_booking_view_model.dart';
import 'package:customer/utils/box_shadow.dart';
import 'package:customer/utils/headings.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
class SelectPackageScreen extends StatefulWidget {
  const SelectPackageScreen({super.key});

  @override
  State<SelectPackageScreen> createState() => _SelectPackageScreenState();
}

class _SelectPackageScreenState extends State<SelectPackageScreen> {
  @override
  void initState() {
    super.initState();
   Future.microtask(() =>  Provider.of<CreateBookingViewModel>(context,listen: false).getLocalPackages(context),);
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppbar(screenName: 'Local package', showActions: false),
      body: Consumer<CreateBookingViewModel>(builder: (context, value, child) {
        if(value.isLoading){
          return Center(child: CircularProgressIndicator());
        }
        return Column(children:List.generate(value.packagesRes.data?.length??0, (index) {
          return InkWell(
            onTap: (){
             setState(() {
               SharePreference.setPackageId ='';
               value. selectedPackages.text =value.packagesRes.data?[index].package??'';
               SharePreference.setPackageId = value.packagesRes.data?[index].id??'';
             });
             context.read<DriverContCubit>().selectPackage(value.packagesRes.data?[index].package??'N/A');
            Navigator.pop(context);
            },
            child: Container(
              margin: EdgeInsets.symmetric(horizontal: 10,vertical: 5),
              padding: EdgeInsets.all(10),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                color: Colors.white,
                boxShadow: BoxShadows.defaultShadow
              ),
              child: Row(children: [
                Icon(Icons.timelapse,color: ColorsRes.appColor),
                SizedBox(width: 20.w),
                CustomText(text: value.packagesRes.data?[index].package??'')
              ],)
            ),
          );
        },));
      },)
    );
  }
}
