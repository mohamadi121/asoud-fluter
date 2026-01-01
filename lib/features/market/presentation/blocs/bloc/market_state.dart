part of 'market_bloc.dart';

class MarketState {
  final CWSStatus status;
  final List<TemplateModel> templateList;
  final bool showTemplates;
  final bool isBookmarked;
  final bool isLiked;
  final int templateIndex;
  final String marketId;
  final String message;
  final Stats? stats;

  const MarketState({
    required this.status,
    required this.templateList,
    required this.showTemplates,
    required this.templateIndex,
    required this.marketId,
    required this.message,
    required this.isBookmarked,
    required this.isLiked,
    this.stats,
  });

  factory MarketState.initial() {
    return const MarketState(
      status: CWSStatus.initial,
      templateList: [],
      showTemplates: false,
      templateIndex: 0,
      marketId: '',
      message: "",
      isBookmarked: false,
      isLiked: false,
    );
  }

  MarketState copyWith({
    CWSStatus? status,
    List<TemplateModel>? templateList,
    bool? showTemplates,
    int? templateIndex,
    String? marketId,
    String? message,
    Stats? stats,
    bool? isBookmarked,
    bool? isLiked,
  }) {
    return MarketState(
      status: status ?? this.status,
      templateList: templateList ?? this.templateList,
      showTemplates: showTemplates ?? this.showTemplates,
      templateIndex: templateIndex ?? this.templateIndex,
      marketId: marketId ?? this.marketId,
      message: message ?? this.message,
      stats: stats ?? this.stats,
      isBookmarked: isBookmarked ?? this.isBookmarked,
      isLiked: isLiked ?? this.isLiked,
    );
  }
}
