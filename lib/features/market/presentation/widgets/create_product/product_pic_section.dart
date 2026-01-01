import 'dart:io';
import 'dart:typed_data';

import 'package:asood/core/constants/constants.dart';
import 'package:asood/core/helper/snack_bar_util.dart';
import 'package:asood/features/market/presentation/blocs/add_product/add_product_bloc.dart';
import 'package:dartz/dartz_unsafe.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iconsax/iconsax.dart';
import 'package:image_picker/image_picker.dart';
import 'package:multi_image_picker_view/multi_image_picker_view.dart';

class ProductPicSection extends StatefulWidget {
  const ProductPicSection({super.key});

  @override
  State<ProductPicSection> createState() => _ProductPicSectionState();
}

class _ProductPicSectionState extends State<ProductPicSection> {
  final controller = MultiImagePickerController(
    maxImages: 6,
    picker: (int pickCount, Object? params) async {
      return await pickImagesUsingImagePicker(pickCount);
    },
  );

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AddProductBloc, AddProductState>(
      builder: (context, state) {
        return Container(
          width: Dimensions.width,
          margin: EdgeInsets.symmetric(horizontal: Dimensions.width * 0.02),
          padding: EdgeInsets.symmetric(horizontal: Dimensions.width * 0.06),
          decoration: BoxDecoration(
            color: Colora.scaffold,
            borderRadius: BorderRadius.circular(30),
          ),
          child: Column(
            children: [
              Container(
                alignment: Alignment.centerRight,
                margin: EdgeInsets.symmetric(
                  vertical: Dimensions.height * 0.01,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'تصویر محصول : ',
                      style: TextStyle(
                        color: Colora.primaryColor,
                        fontSize: Dimensions.width * 0.035,
                      ),
                    ),
                    SizedBox(
                      width: 150,
                      height: 140,
                      child: MultiImagePickerView(
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 3,
                          crossAxisSpacing: 5,
                        ),
                        initialWidget: GestureDetector(
                          onTap: () async {
                            var maxFileSizeInBytes = 5 * 1048576;
                            var picked = await controller.pickImages();
                            double fileSize = controller.images.fold<double>(
                              0,
                              (agg, image) => agg += image.bytes?.length ?? 0,
                            );
                            if (picked &&
                                context.mounted &&
                                fileSize <= maxFileSizeInBytes) {
                              context.read<AddProductBloc>().add(
                                UpdateCategoryImageEvent(
                                  selectedCategoryImages:
                                      controller.images
                                          .map((image) => image.path ?? "")
                                          .toList(),
                                  selectedCategoryImageFiles:
                                      controller.images
                                          .map((i) => XFile(i.path!))
                                          .toList(),
                                ),
                              );
                            } else {
                              showSnackBar(
                                context,
                                "حجم عکس بیش از ۵ مگابایت است",
                              );
                            }
                          },
                          child: Container(
                            decoration: BoxDecoration(
                              color: Colora.lightBlue.withAlpha(100),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Icon(Icons.add),
                          ),
                        ),
                        addMoreButton: GestureDetector(
                          onTap: () async {
                            var maxFileSizeInBytes = 5 * 1048576;
                            var picked = await controller.pickImages();
                            double fileSize = controller.images.fold<double>(
                              0,
                              (agg, image) => agg += image.bytes?.length ?? 0,
                            );
                            if (picked &&
                                context.mounted &&
                                fileSize <= maxFileSizeInBytes) {
                              context.read<AddProductBloc>().add(
                                UpdateCategoryImageEvent(
                                  selectedCategoryImages:
                                      controller.images
                                          .map((image) => image.path ?? "")
                                          .toList(),
                                  selectedCategoryImageFiles:
                                      controller.images
                                          .map((i) => XFile(i.path!))
                                          .toList(),
                                ),
                              );
                            } else {
                              showSnackBar(
                                context,
                                "حجم عکس بیش از ۵ مگابایت است",
                              );
                            }
                          },
                          child: Container(
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: Colora.lightBlue.withAlpha(100),
                            ),
                            child: Icon(Icons.add),
                          ),
                        ),
                        shrinkWrap: true,
                        controller: controller,
                      ),
                    ),
                  ],
                ),
              ),

              Container(
                alignment: Alignment.centerRight,
                child: Text(
                  'انتخاب عکس برای محصول باعث جذب مشتری می‌شود.',
                  style: TextStyle(
                    color: Colora.primaryColor,
                    fontSize: Dimensions.width * 0.03,
                  ),
                ),
              ),

              //add image
              Row(
                children: [
                  Align(
                    alignment: Alignment.centerRight,
                    child: Container(
                      width: Dimensions.width * 0.35,
                      alignment: Alignment.center,
                      margin: EdgeInsets.symmetric(
                        vertical: Dimensions.height * 0.01,
                      ),
                      padding: EdgeInsets.symmetric(
                        vertical: Dimensions.height * 0.01,
                        horizontal: Dimensions.width * 0.03,
                      ),
                      decoration: BoxDecoration(
                        color: Colora.primaryColor,
                        borderRadius: BorderRadius.circular(30),
                      ),
                      child: InkWell(
                        onTap: () async {
                          var maxFileSizeInBytes = 5 * 1048576;
                          var picked = await controller.pickImages();
                          if (!picked) {
                            return;
                          }

                          double fileSize = controller.images.fold<double>(
                            0,
                            (agg, image) => agg += image.size,
                          );
                          if (context.mounted &&
                              fileSize <= maxFileSizeInBytes) {
                            context.read<AddProductBloc>().add(
                              UpdateCategoryImageEvent(
                                selectedCategoryImages:
                                    controller.images
                                        .map((image) => image.path ?? "")
                                        .toList(),
                                selectedCategoryImageFiles:
                                    controller.images
                                        .map((i) => XFile(i.path!))
                                        .toList(),
                              ),
                            );
                          } else {
                            showSnackBar(
                              context,
                              "حجم عکس بیش از ۵ مگابایت است",
                            );
                          }
                        },
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            Icon(
                              Iconsax.gallery_add5,
                              // Icons.add_photo_alternate_rounded,
                              color: Colora.scaffold,
                              size: Dimensions.width * 0.06,
                            ),
                            Padding(
                              padding: const EdgeInsets.only(top: 3.0),
                              child: Text(
                                'افزودن عکس',
                                style: TextStyle(
                                  fontSize: Dimensions.width * 0.033,
                                  color: Colora.scaffold,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),

              //images
              Container(
                width: Dimensions.width,
                height:
                    state.productImages.isEmpty ? 0 : Dimensions.height * 0.1,
                margin: EdgeInsets.symmetric(
                  vertical: Dimensions.height * 0.01,
                ),
                child: ListView.builder(
                  shrinkWrap: true,
                  scrollDirection: Axis.horizontal,
                  itemCount: state.productImages.length,
                  itemBuilder:
                      (context, index) => Stack(
                        children: [
                          Container(
                            width: Dimensions.width * 0.2,
                            margin: EdgeInsets.symmetric(
                              horizontal: Dimensions.width * 0.02,
                            ),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(color: Colora.primaryColor),
                            ),
                          ),
                          Positioned(
                            bottom: 0,
                            right: 0,
                            child: Container(
                              decoration: BoxDecoration(
                                color: Colora.primaryColor,
                                border: Border.all(color: Colora.primaryColor),
                                shape: BoxShape.circle,
                              ),
                              child: Icon(
                                Icons.delete_rounded,
                                color: Colors.redAccent,
                                size: Dimensions.width * 0.045,
                              ),
                            ),
                          ),
                        ],
                      ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

Future<List<ImageFile>> pickImagesUsingImagePicker(int pickCount) async {
  final picker = ImagePicker();
  final List<XFile> xFiles;
  if (pickCount > 1) {
    xFiles = await picker.pickMultiImage(
      maxWidth: 1080,
      maxHeight: 1080,
      limit: pickCount,
    );
  } else {
    xFiles = [];
    final xFile = await picker.pickImage(
      source: ImageSource.gallery,
      maxHeight: 1080,
      maxWidth: 1080,
    );
    if (xFile != null) {
      xFiles.add(xFile);
    }
  }
  if (xFiles.isNotEmpty) {
    return xFiles.map<ImageFile>((e) => convertXFileToImageFile(e)).toList();
  }
  return [];
}
