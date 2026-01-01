part of 'edit_product_bloc.dart';

sealed class EditProductEvent {
  const EditProductEvent();
}

class InitProduct extends EditProductEvent {
  final ProductModel model;
  final ThemeProductModel? productGift;
  final ThemeProductModel? productRequired;
  final BuildContext context;
  final ThemeProductModel themeProductModel;

  const InitProduct({
    required this.model,
    required this.themeProductModel,
    required this.context,
    this.productGift,
    this.productRequired,
  });
}

class ProductTypeEvent extends EditProductEvent {
  final ProductType type;

  const ProductTypeEvent({required this.type});
}

class SetIsMarketerEvent extends EditProductEvent {
  final bool isMarketer;

  const SetIsMarketerEvent({required this.isMarketer});
}

class SetIsRequirementEvent extends EditProductEvent {
  final bool isRequirement;

  const SetIsRequirementEvent({required this.isRequirement});
}

class SetCategoryEvent extends EditProductEvent {
  final String selectedCategoryName;
  final String selectedCategoryId;

  const SetCategoryEvent({
    required this.selectedCategoryName,
    required this.selectedCategoryId,
  });
}

class AddTagsEvent extends EditProductEvent {
  final String tag;

  const AddTagsEvent({required this.tag});
}

class AddKeywordsEvent extends EditProductEvent {
  final String keyword;

  const AddKeywordsEvent({required this.keyword});
}

class RemoveKeywordsEvent extends EditProductEvent {
  final String keyword;

  const RemoveKeywordsEvent({required this.keyword});
}

class ChangeProductStockEvent extends EditProductEvent {
  final int stock;

  const ChangeProductStockEvent({required this.stock});
}

class ChangeProductPriceEvent extends EditProductEvent {
  final int price;

  const ChangeProductPriceEvent({required this.price});
}

class ProductPriceStockEvent extends EditProductEvent {
  final bool? priceEnable;
  final bool? stockEnable;

  const ProductPriceStockEvent({this.priceEnable, this.stockEnable});
}

/// discount settings
class DiscountTypeEvent extends EditProductEvent {
  final DiscountType type;

  const DiscountTypeEvent({required this.type});
}

class DiscountValuesEvent extends EditProductEvent {
  final int? percentage;
  final int? peopleNumber;
  final int? daysNumber;
  final PositionEnum? position;

  const DiscountValuesEvent({
    this.percentage,
    this.peopleNumber,
    this.daysNumber,
    this.position,
  });
}

class ProductTagSaleEvent extends EditProductEvent {
  final TagEnum? tag;
  final PositionEnum? position;
  final SellTypeEnum? sellType;
  final SendPriceEnum? sendPrice;

  const ProductTagSaleEvent({
    this.tag,
    this.position,
    this.sellType,
    this.sendPrice,
  });
}

class SubmitNewProductEvent extends EditProductEvent {
  final String market;
  final String name;
  final String description;
  final String technicalDetail;
  final String themeId;
  final String themeIndex;

  const SubmitNewProductEvent({
    required this.market,
    required this.name,
    required this.description,
    required this.technicalDetail,
    required this.themeId,
    required this.themeIndex,
  });
}

class SubmitThemeWithProductEvent extends EditProductEvent {
  const SubmitThemeWithProductEvent();
}

class ProductExtraEvent extends EditProductEvent {
  final bool? gift;
  final bool? extra;

  const ProductExtraEvent({this.gift, this.extra});
}

/// load product for gift and required
class LoadProductListEvent extends EditProductEvent {
  final String marketId;
  LoadProductListEvent({required this.marketId});
}

class ChangeProductGiftAndRequiredEvent extends EditProductEvent {
  final ThemeProductModel? selectedProductGift;
  final ThemeProductModel? selectedProductExtra;

  const ChangeProductGiftAndRequiredEvent({
    this.selectedProductGift,
    this.selectedProductExtra,
  });
}

class UpdatePublishStatusEvent extends EditProductEvent {
  final PublishStatusEnum publishStatus;

  const UpdatePublishStatusEvent({required this.publishStatus});
}

class ResetDataEvent extends EditProductEvent {
  const ResetDataEvent();
}

class UpdateProductDetailEvent extends EditProductEvent {
  final String? productName;
  final String? productDescription;
  final String? productTechnicalDescription;

  const UpdateProductDetailEvent({
    this.productName,
    this.productDescription,
    this.productTechnicalDescription,
  });
}

class UpdateCategoryImageEvent extends EditProductEvent {
  final List<String> selectedCategoryImages;
  final List<XFile>? selectedCategoryImageFiles;

  const UpdateCategoryImageEvent({
    required this.selectedCategoryImages,
    required this.selectedCategoryImageFiles,
  });
}
