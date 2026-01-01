import 'package:asood/core/constants/constants.dart';
import 'package:asood/core/widgets/custom_button.dart';
import 'package:asood/core/widgets/custom_dialog.dart';
import 'package:flutter/material.dart';

void commisionDialog(BuildContext context) {
  return CustomDialog(
    context: context,
    height: 270,
    title: "قیمت گذاری پورسانت",
    widget: Container(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      height: 180,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Text(
            '!لطفا هزینه پورسانت سطح مورد نظر را وارد نمائید',
            style: TextStyle(fontSize: 16),
          ),
          TextField(
            maxLines: 1,
            keyboardType: TextInputType.number,
            style: TextStyle(color: Colors.white),
            
            decoration: InputDecoration(
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(25),
                borderSide: BorderSide(color: Colora.primaryColor),
              ),
              filled: true,
              fillColor: Colora.primaryColor.withOpacity(0.7),
              hintText: 'اینجا وارد نمایید',
              hintStyle: TextStyle(color: Colora.scaffold, fontSize: 12),
            ),
          ),
          SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              CustomButton(
                onPress: () {},
                text: 'ثبت',
                width: 150,
                height: 40,
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colora.primaryColor,
              ),
              CustomButton(
                onPress: () {
                  Navigator.of(context).pop();
                },
                text: 'لغو',
                width: 150,
                height: 40,
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colora.primaryColor,
              ),
            ],
          ),
        ],
      ),
    ),
  ).showCustomDialog();
}
