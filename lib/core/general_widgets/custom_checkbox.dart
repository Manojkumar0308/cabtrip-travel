import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:customer/core/extensions/style_extension.dart';
import 'package:customer/core/styles/colorsRes.dart';

class BorderRadiusCheckboxListTile extends StatelessWidget {
  final String title;
  final bool isChecked;
  final ValueChanged<bool?> onChanged;
  final bool? isTrailing;

  const BorderRadiusCheckboxListTile({
    super.key,
    required this.title,
    required this.isChecked,
    required this.onChanged,
    this.isTrailing = false,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => onChanged(!isChecked),
      child: ListTile(
        title: Text(
          title,
          style: context.bodyTxtStyle.copyWith(
              fontSize: 16, color: Colors.black, fontWeight: FontWeight.w500),
        ),
        trailing: isTrailing!
            ? Container(
                decoration: BoxDecoration(
                  color: isChecked
                      ? ColorsRes.appSecondaryColor
                      : Colors.transparent,
                  border: isChecked
                      ? Border.all(
                          color: ColorsRes.appSecondaryColor,
                          width: 2,
                        )
                      : Border.all(
                          color: Colors.transparent,
                        ),
                  borderRadius: BorderRadius.circular(
                    4,
                  ),
                ),
                child: isChecked
                    ? const Icon(
                        Icons.check,
                        color: Colors.white,
                        size: 20,
                      )
                    : DottedBorder(
                        borderType: BorderType.RRect,
                        radius: const Radius.circular(2),
                        color: Colors.black,
                        strokeWidth: 1.5,
                        padding: EdgeInsets.zero,
                        child: const SizedBox(
                          height: 20,
                          width: 20,
                        )),
              )
            : null,
        leading: !isTrailing!
            ? Container(
                decoration: BoxDecoration(
                  color: isChecked
                      ? ColorsRes.appSecondaryColor
                      : Colors.transparent,
                  border: isChecked
                      ? Border.all(color: ColorsRes.appSecondaryColor, width: 2)
                      : Border.all(
                          color: Colors.transparent,
                        ),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: isChecked
                    ? const Icon(
                        Icons.check,
                        color: Colors.white,
                        size: 20,
                      )
                    : DottedBorder(
                        borderType: BorderType.RRect,
                        radius: const Radius.circular(2),
                        color: Colors.black,
                        strokeWidth: 1.5,
                        padding: EdgeInsets.zero,
                        child: const SizedBox(
                          height: 20,
                          width: 20,
                        )),
              )
            : null,
      ),
    );
  }
}
