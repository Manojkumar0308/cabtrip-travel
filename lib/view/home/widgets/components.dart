import 'package:flutter/material.dart';
import '../../../core/styles/colorsRes.dart';

class SelectRentalOutstationCard extends StatefulWidget {
  final List<String> selectTypeList;
  final ValueChanged<String> onChanged; // return selected value

  const SelectRentalOutstationCard({
    Key? key,
    required this.selectTypeList,
    required this.onChanged,
  }) : super(key: key);

  @override
  _SelectRentalOutstationCardState createState() => _SelectRentalOutstationCardState();
}

class _SelectRentalOutstationCardState extends State<SelectRentalOutstationCard> {
  String? selectedValue; // store selected value

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(left: 15,right: 15,bottom: 15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(20),
          bottomRight: Radius.circular(20),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.5),
            spreadRadius: 2,
            blurRadius: 5,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        children: List.generate(widget.selectTypeList.length, (index) {
          final item = widget.selectTypeList[index];
          final isSelected = selectedValue == item;
          return InkWell(
            onTap: () {
              setState(() {
                selectedValue = item;
              });
              widget.onChanged(item);
            },
            child: Container(
            //  margin: const EdgeInsets.only(bottom: 5),
              decoration: BoxDecoration(
                color: isSelected
                    ? ColorsRes.selectedLightColor
                    : Colors.transparent,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                child: Text(
                  item,
                  style: TextStyle(
                    fontWeight: isSelected ? FontWeight.w500 : FontWeight.normal,
                  ),
                ),
              ),
            ),
          );
        }),
      ),
    );
  }
}



Widget addMoreButtonCity(BuildContext context,{VoidCallback? onTap}){
  return Row(mainAxisAlignment: MainAxisAlignment.end,
    children: [
      InkWell(
        onTap: onTap,
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 20,vertical: 10),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(30),
            color: ColorsRes.buttonColor
          ),
            child: Row(
              children: [
                Icon(Icons.add,color: Colors.black,size: 30),
            Text("Add More City",style: TextStyle(color: Colors.black,fontSize: 14,fontWeight: FontWeight.w500),)
              ],
            ),
        ),
      ),
    ],
  );
}