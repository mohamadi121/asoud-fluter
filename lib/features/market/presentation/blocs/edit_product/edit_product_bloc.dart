import 'dart:async';
import 'dart:convert';

import 'package:asood/core/helper/enum_changer.dart';
import 'package:asood/core/http_client/api_status.dart';
import 'package:asood/core/router/app_routers.dart';
import 'package:asood/features/auth/presentation/blocs/auth_bloc.dart';
import 'package:asood/features/market/data/model/product_model.dart';
import 'package:asood/features/market/data/model/theme_model_model.dart';
import 'package:asood/features/market/domain/repository/product_repository.dart';
import 'package:asood/features/market/presentation/blocs/add_product/add_product_bloc.dart'
    as prefix0;
import 'package:asood/locator.dart';
import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:talker/talker.dart';

part 'edit_product_event.dart';
part 'edit_product_state.dart';

class EditProductBloc extends Bloc<EditProductEvent, EditProductState> {
  final ProductRepository productRepository;
  EditProductBloc(this.productRepository) : super(EditProductState.initial()) {
    on<ResetDataEvent>((event, emit) => emit(EditProductState.initial()));
    on<EditProductEvent>((event, emit) {});
    on<InitProduct>(_initProduct);

    on<ProductTypeEvent>(_changeProductType);

    on<SetIsMarketerEvent>(_changeMarketerType);
    on<SetIsRequirementEvent>(_changeIsRequirementType);

    on<SetCategoryEvent>(_changeCategory);

    on<ProductPriceStockEvent>(_changeProductPriceStockExtra);
    on<ChangeProductStockEvent>(_changeProductStock);

    on<DiscountTypeEvent>(_changeDiscountType);
    on<DiscountValuesEvent>(_changeDiscountValues);

    on<ProductExtraEvent>(_changeProductExtra);
    on<LoadProductListEvent>(_loadProductList);
    on<ChangeProductGiftAndRequiredEvent>(_changeProductRequiredGifted);

    on<ProductTagSaleEvent>(_changeProductTgSale);

    on<AddTagsEvent>(_addTags);
    on<AddKeywordsEvent>(_addKeywords);
    on<RemoveKeywordsEvent>(_removeKeywords);

    on<SubmitNewProductEvent>(_submitNewProduct);
    on<UpdatePublishStatusEvent>(_updatePublishStatus);

    on<UpdateProductDetailEvent>(_updateProductDetail);

    on<UpdateCategoryImageEvent>(_updateCategoryImage);
    on<SubmitThemeWithProductEvent>(_submitAndUpdatewithProduct);
  }

  _changeProductType(ProductTypeEvent event, Emitter<EditProductState> emit) {
    emit(state.copyWith(productType: event.type));
  }

  _changeMarketerType(
    SetIsMarketerEvent event,
    Emitter<EditProductState> emit,
  ) {
    emit(state.copyWith(isMarketer: event.isMarketer));
  }

  _changeIsRequirementType(
    SetIsRequirementEvent event,
    Emitter<EditProductState> emit,
  ) {
    emit(state.copyWith(isRequirement: event.isRequirement));
  }

  _changeCategory(SetCategoryEvent event, Emitter<EditProductState> emit) {
    emit(
      state.copyWith(
        selectedCategoryName: event.selectedCategoryName,
        selectedCategoryId: event.selectedCategoryId,
      ),
    );
  }

  _changeProductStock(
    ChangeProductStockEvent event,
    Emitter<EditProductState> emit,
  ) {
    emit(state.copyWith(productStock: event.stock));
  }

  _changeProductPriceStockExtra(
    ProductPriceStockEvent event,
    Emitter<EditProductState> emit,
  ) {
    emit(
      state.copyWith(
        productStockEnable: event.stockEnable,
        productPriceEnable: event.priceEnable,
      ),
    );
  }

  _changeDiscountType(DiscountTypeEvent event, Emitter<EditProductState> emit) {
    emit(state.copyWith(discountType: event.type));
  }

  _changeDiscountValues(
    DiscountValuesEvent event,
    Emitter<EditProductState> emit,
  ) {
    emit(
      state.copyWith(
        discountPercentage: event.percentage,
        discountPeople: event.peopleNumber,
        discountDays: event.daysNumber,
        discountPosition: event.position,
      ),
    );
  }

  _changeProductExtra(ProductExtraEvent event, Emitter<EditProductState> emit) {
    emit(state.copyWith(productGift: event.gift, productExtra: event.extra));
  }

  _changeProductRequiredGifted(
    ChangeProductGiftAndRequiredEvent event,
    Emitter<EditProductState> emit,
  ) {
    emit(
      state.copyWith(
        selectedProductGift: event.selectedProductGift,
        selectedProductExtra: event.selectedProductExtra,
      ),
    );
  }

  _changeProductTgSale(
    ProductTagSaleEvent event,
    Emitter<EditProductState> emit,
  ) {
    emit(
      state.copyWith(
        productTag: event.tag,
        productPosition: event.position,
        productSellType: event.sellType,
        productSendPrice: event.sendPrice,
      ),
    );
  }

  _addTags(AddTagsEvent event, Emitter<EditProductState> emit) {
    emit(state.copyWith(tags: [...state.tags, event.tag]));
  }

  _addKeywords(AddKeywordsEvent event, Emitter<EditProductState> emit) {
    emit(state.copyWith(keywords: [...state.keywords, event.keyword]));
  }

  _removeKeywords(RemoveKeywordsEvent event, Emitter<EditProductState> emit) {
    emit(
      state.copyWith(
        keywords:
            state.keywords
                .where((element) => element != event.keyword)
                .toList(),
      ),
    );
  }

  _loadProductList(
    LoadProductListEvent event,
    Emitter<EditProductState> emit,
  ) async {
    emit(state.copyWith(giftStatus: CWSStatus.loading));
    var res = await productRepository.productList(event.marketId);
    if (res is Success) {
      List<ThemeProductModel> product =
          res.response
              ?.asRight()
              ?.map((e) => ThemeProductModel.fromJson(e))
              .toList() ??
          [];

      emit(state.copyWith(giftStatus: CWSStatus.success, productList: product));
    } else if (res is Failure) {
      emit(state.copyWith(giftStatus: CWSStatus.failure));
    }
  }

  _updateCategoryImage(
    UpdateCategoryImageEvent event,
    Emitter<EditProductState> emit,
  ) {
    print("category images ${event.selectedCategoryImages}");
    emit(
      state.copyWith(
        selectedCategoryImage: event.selectedCategoryImages,
        selectedCategoryImageFile: event.selectedCategoryImageFiles,
      ),
    );
  }

  _updatePublishStatus(
    UpdatePublishStatusEvent event,
    Emitter<EditProductState> emit,
  ) {
    emit(state.copyWith(publishStatus: event.publishStatus));
  }

  _updateProductDetail(
    UpdateProductDetailEvent event,
    Emitter<EditProductState> emit,
  ) {
    emit(
      state.copyWith(
        productName: event.productName ?? state.productName,
        productDescription:
            event.productDescription ?? state.productDescription,
        productTechnicalDescription:
            event.productTechnicalDescription ??
            state.productTechnicalDescription,
      ),
    );
  }

  _submitAndUpdatewithProduct(
    SubmitThemeWithProductEvent event,
    Emitter<EditProductState> emit,
  ) async {}
  _submitNewProduct(
    SubmitNewProductEvent event,
    Emitter<EditProductState> emit,
  ) async {
    emit(state.copyWith(status: CWSStatus.loading));
    final Talker talker = locator<Talker>();

    try {
      // مرحله ۱: اگر تخفیف فعاله، اول تخفیف رو ایجاد کن
      if (state.discountType != DiscountType.none) {
        final discountRes = await productRepository.createProductDiscount(
          event.market,
          state.discountPosition as prefix0.PositionEnum,
          state.discountPercentage,
          state.discountDays,
        );

        if (discountRes is! Success) {
          throw Exception('Failed to create product discount');
        }
      }

      // مرحله ۲: ساخت مدل محصول
      final product = ProductModel(
        market: event.market,
        type: state.productType.name,
        name: event.name,
        description: event.description,
        technicalDetail: event.technicalDetail,
        stock: state.productStock,
        price: state.productPrice,
        requiredProduct: state.selectedProductGift?.id ?? "",
        giftProduct: state.selectedProductGift?.id ?? "",
        isMarketer: state.isMarketer,
        sellType: sellTypeEnumChanger(
          state.productSellType as prefix0.SellTypeEnum?,
        ),
        shipCost: 2000, // TODO: Update ship cost from backend
        shipCostPayType: state.productSendPrice.name,
        publishStatus: publishStatusEnumChanger(
          state.publishStatus as prefix0.PublishStatusEnum?,
        ),
        subCategory: state.selectedCategoryId,
        keywords: state.keywords,
        tag: tagEnumChanger(state.productTag as prefix0.TagEnum?),
        tagPosition: tagPositionEnumChanger(
          state.productPosition as prefix0.PositionEnum?,
        ),
        mainPrice: state.productPrice,
        colleaguePrice: state.productPrice,
        marketerPrice: state.productPrice,
        maximumSellPrice: state.productPrice,
        isRequirement: state.isRequirement,
        image: state.selectedCategoryImageFile,
      );

      // مرحله ۳: ساخت محصول
      final createProductRes = await productRepository.updateProduct(product);
      if (createProductRes is Success) {
        final productModel = ProductModel.fromJson(
          createProductRes.response?.asLeft() ?? {},
        );

        // مرحله ۴: آپدیت تم مارکت
        final themeRes = await productRepository.updateMarketTheme(
          themeId: event.themeId,
          productId: productModel.product!,
          themeIndex: event.themeIndex,
        );

        if (themeRes is! Success) {
          throw Exception('Failed to update market theme');
        }

        emit(state.copyWith(status: CWSStatus.success));
      }
    } catch (e) {
      emit(state.copyWith(status: CWSStatus.failure));
    } finally {
      emit(state.copyWith(status: CWSStatus.initial));
    }
  }

  Future<void> _initProduct(
    InitProduct event,
    Emitter<EditProductState> emit,
  ) async {
    emit(
      EditProductState.fromProductModel(
        event.model,
        event.productGift,
        event.productRequired,
      ),
    );
    print(
      "product theme is  ${event.themeProductModel.toString()} with extra ${[event.model.market, event.themeProductModel.id, event.themeProductModel.themeIndex]}",
    );
    event.context.push(
      AppRoutes.editProduct,
      extra: [
        event.model.market,
        event.themeProductModel.id,
        event.themeProductModel.themeIndex,
      ],
    );
  }
}
