import 'package:asood/features/market/presentation/blocs/edit_product/edit_product_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:asood/core/constants/constants.dart';

class ActiveBroadcastWidget extends StatelessWidget {
  const ActiveBroadcastWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<EditProductBloc, EditProductState>(
      builder: (context, state) {
        return Container(
          height: Dimensions.height * 0.07,
          decoration: BoxDecoration(
            color: Colora.lightBlue,
            borderRadius: BorderRadius.circular(30),
          ),
          margin: EdgeInsets.symmetric(vertical: Dimensions.height * 0.02),
          padding: EdgeInsets.symmetric(horizontal: Dimensions.width * 0.05),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(
                width: Dimensions.width * 0.4,
                child: CheckboxListTile(
                  title: Padding(
                    padding: const EdgeInsets.only(top: 5.0),
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(
                        'نمایش در نیازمندی',
                        style: TextStyle(
                          color: Colora.scaffold,
                          fontSize: Dimensions.width * 0.035,
                        ),
                      ),
                    ),
                  ),
                  value: state.isRequirement,
                  onChanged: (newValue) {
                    context.read<EditProductBloc>().add(
                      SetIsRequirementEvent(
                        isRequirement: !state.isRequirement,
                      ),
                    );
                  },
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                  side: const BorderSide(color: Colora.scaffold),
                  fillColor: WidgetStateProperty.all(Colora.scaffold),
                  activeColor: Colora.scaffold,
                  checkColor: Colora.primaryColor,
                  contentPadding: EdgeInsets.zero,
                ),
              ),
              SizedBox(
                width: Dimensions.width * 0.4,
                child: CheckboxListTile(
                  title: Padding(
                    padding: const EdgeInsets.only(top: 5.0),
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(
                        'نیاز به بازاریابی ویژه',
                        style: TextStyle(
                          color: Colora.scaffold,
                          fontSize: Dimensions.width * 0.035,
                        ),
                      ),
                    ),
                  ),
                  value: state.isMarketer,
                  onChanged: (newValue) {
                    context.read<EditProductBloc>().add(
                      SetIsMarketerEvent(isMarketer: !state.isMarketer),
                    );
                  },
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                  side: const BorderSide(color: Colora.scaffold),
                  activeColor: Colora.scaffold,
                  fillColor: WidgetStateProperty.all(Colora.scaffold),
                  checkColor: Colora.primaryColor,
                  contentPadding: EdgeInsets.zero,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
