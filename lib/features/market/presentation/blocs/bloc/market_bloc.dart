import 'package:asood/core/http_client/api_status.dart';
import 'package:asood/features/auth/presentation/blocs/auth_bloc.dart';
import 'package:asood/features/create_workspace/data/model/marketstat_mode.dart';
import 'package:asood/features/create_workspace/domain/repository/create_market_repository.dart';
import 'package:asood/features/market/data/model/market_model.dart';
import 'package:asood/features/market/domain/repository/product_repository.dart';
import 'package:asood/locator.dart';
import 'package:bloc/bloc.dart';
import 'package:talker/talker.dart';

part 'market_event.dart';
part 'market_state.dart';

class MarketBloc extends Bloc<MarketEvent, MarketState> {
  final ProductRepository productRepository;
  final MarketRepository marketRepository;
  MarketBloc({required this.productRepository, required this.marketRepository})
    : super(MarketState.initial()) {
    on<MarketEvent>((event, emit) {});

    on<ReportMarketEvent>(_repotMarket);
    on<LikeMarketEvent>(_likeMarket);
    on<BookmarkMarketEvent>(_bookmarkMarket);
    on<ShareMarketEvent>(_sharearket);
    on<StatsMarketEvent>(_statsMarket);
    on<ViewMarketEvent>(_viewMarket);
    on<AddTemplateEvent>(_addTemplate);
    on<ChangeTemplateEvent>(_changeTemplate);
    on<LoadTemplateEvent>(_loadTemplate);
    on<RemoveTemplateEvent>(_removeTemplate);
    on<ShowTemplatesEvent>(_showTemplates);
  }

  _addTemplate(AddTemplateEvent event, Emitter<MarketState> emit) async {
    emit(state.copyWith(status: CWSStatus.loading));
    final Talker talker = locator<Talker>();
    try {
      final res = await productRepository.createMarketTheme(
        event.marketId,
        event.template,
      );

      if (res is Success) {
        /// لود تم وقتی سیو انجام شد
        await _loadTemplate(LoadTemplateEvent(event.marketId), emit);
        return;
      } else {
        emit(state.copyWith(status: CWSStatus.failure));
      }
    } catch (e) {
      emit(state.copyWith(status: CWSStatus.failure));
    } finally {
      emit(state.copyWith(status: CWSStatus.initial));
    }
    emit(state.copyWith(status: CWSStatus.initial));
  }

  _loadTemplate(LoadTemplateEvent event, Emitter<MarketState> emit) async {
    emit(state.copyWith(status: CWSStatus.loading));
    final Talker talker = locator<Talker>();
    try {
      final res = await productRepository.getMarketTheme(event.marketId);

      if (res is Success) {
        final templateList =
            res.response
                ?.asRight()
                ?.map((e) => TemplateModel.fromJson(e))
                .toList() ??
            [];
        talker.info("----------------------------------------");
        talker.info(templateList);
        emit(
          state.copyWith(
            status: CWSStatus.success,
            templateList: templateList,
            marketId: event.marketId,
            showTemplates: false,
          ),
        );
      } else {
        emit(state.copyWith(status: CWSStatus.failure));
      }
    } catch (e) {
      talker.info(e.toString());
      emit(state.copyWith(status: CWSStatus.failure));
    }
  }

  _changeTemplate(ChangeTemplateEvent event, Emitter<MarketState> emit) {
    emit(state.copyWith(templateIndex: event.template));
  }

  _removeTemplate(RemoveTemplateEvent event, Emitter<MarketState> emit) {
    state.templateList.removeAt(event.index);
    emit(state.copyWith(templateList: state.templateList));
  }

  _showTemplates(ShowTemplatesEvent event, Emitter<MarketState> emit) {
    emit(state.copyWith(showTemplates: event.isShow));
  }

  _repotMarket(ReportMarketEvent event, Emitter<MarketState> emit) async {
    try {
      var res = await marketRepository.reportMarket(event.marketId);
      if (res is Failure) {
        emit(
          state.copyWith(
            status: CWSStatus.failure,
            message: (res as Failure).errorResponse as String,
          ),
        );
      }
    } catch (e) {
      print("Error :${e.toString()}");
      emit(state.copyWith(status: CWSStatus.failure, message: e.toString()));
    }
  }

  _likeMarket(LikeMarketEvent event, Emitter<MarketState> emit) async {
    var res = await marketRepository.likeMarket(event.marketId);
    if (res is Success) {
      emit(
        state.copyWith(
          status: CWSStatus.success,
          message: res.message,
          isLiked: res.response?.asLeft()?["is_liked"] ?? false,
        ),
      );
    }
  }

  _bookmarkMarket(BookmarkMarketEvent event, Emitter<MarketState> emit) async {
    var res = await marketRepository.bookmarkMarket(event.marketId);
    if (res is Success) {
      emit(
        state.copyWith(
          status: CWSStatus.success,
          message: res.message,
          isBookmarked: res.response?.asLeft()?["is_bookmarked"],
        ),
      );
    }
  }

  _statsMarket(StatsMarketEvent event, Emitter<MarketState> emit) async {
    var resp = await marketRepository.getMarketStats(event.marketId);
    if (resp is Success) {
      emit(
        state.copyWith(
          status: CWSStatus.success,
          stats: Stats.fromJson(resp.response?.asLeft()?["data"]["stats"]),
        ),
      );
    }
  }

  _sharearket(ShareMarketEvent event, Emitter<MarketState> emit) {
    marketRepository.shareMarket(event.marketId);
  }

  _viewMarket(ViewMarketEvent event, Emitter<MarketState> emit) {
    marketRepository.viewMarket(event.marketId);
  }
}
