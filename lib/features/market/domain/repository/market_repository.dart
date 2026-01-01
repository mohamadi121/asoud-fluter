abstract class MarketRepository {
  Future<dynamic> reportMarket(String marketId);
  Future<dynamic> likeMarket(String marketId);
  Future<dynamic> bookmarkMarket(String marketId);
  Future<dynamic> getMarketStats(String marketId);
  Future<dynamic> shareMarket(String marketId);
  Future<dynamic> viewMarket(String marketId);
}
