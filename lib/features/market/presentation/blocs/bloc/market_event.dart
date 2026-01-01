part of 'market_bloc.dart';

sealed class MarketEvent {
  const MarketEvent();
}

class AddTemplateEvent extends MarketEvent {
  final String marketId;
  final int template;

  const AddTemplateEvent({required this.marketId, required this.template});
}

class ReportMarketEvent extends MarketEvent {
  final String marketId;
  const ReportMarketEvent({required this.marketId});
}

class LikeMarketEvent extends MarketEvent {
  final String marketId;
  const LikeMarketEvent({required this.marketId});
}

class BookmarkMarketEvent extends MarketEvent {
  final String marketId;
  const BookmarkMarketEvent({required this.marketId});
}

class ShareMarketEvent extends MarketEvent {
  final String marketId;
  const ShareMarketEvent({required this.marketId});
}

class StatsMarketEvent extends MarketEvent {
  final String marketId;
  const StatsMarketEvent(this.marketId);
}

class ViewMarketEvent extends MarketEvent {
  final String marketId;
  const ViewMarketEvent(this.marketId);
}

class ShowTemplatesEvent extends MarketEvent {
  final bool isShow;

  const ShowTemplatesEvent(this.isShow);
}

class ChangeTemplateEvent extends MarketEvent {
  final int template;

  const ChangeTemplateEvent(this.template);
}

class LoadTemplateEvent extends MarketEvent {
  final String marketId;

  const LoadTemplateEvent(this.marketId);
}

class RemoveTemplateEvent extends MarketEvent {
  final int index;

  const RemoveTemplateEvent(this.index);
}
