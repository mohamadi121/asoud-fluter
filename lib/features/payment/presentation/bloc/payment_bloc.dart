import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:asood/core/http_client/api_status.dart';
import 'package:asood/features/payment/data/data_source/payment_api_service.dart';
import 'package:asood/features/payment/domain/models/payment_model.dart';

part 'payment_event.dart';
part 'payment_state.dart';

class PaymentBloc extends Bloc<PaymentEvent, PaymentState> {
  final PaymentApiService paymentApiService;

  PaymentBloc({required this.paymentApiService}) : super(PaymentInitial()) {
    on<CreatePayment>(_onCreatePayment);
    on<RedirectToPayment>(_onRedirectToPayment);
    on<VerifyPayment>(_onVerifyPayment);
    on<LoadPayments>(_onLoadPayments);
    on<LoadPaymentDetail>(_onLoadPaymentDetail);
  }

  Future<void> _onCreatePayment(
    CreatePayment event,
    Emitter<PaymentState> emit,
  ) async {
    emit(PaymentLoading());
    try {
      final result = await paymentApiService.createPayment(event.data);
      if (result is Success && result.response != null) {
        final data = result.response!;
        final payment = data.fold<PaymentModel>(
          (paymentData) =>
              PaymentModel.fromJson(paymentData as Map<String, dynamic>),
          (data) => PaymentModel.fromJson(data as Map<String, dynamic>),
        );

        emit(PaymentCreated(payment: payment));
      } else if (result is Failure) {
        emit(
          PaymentError(
            message:
                result.errorResponse?.toString() ?? 'Failed to create payment',
          ),
        );
      }
    } catch (e) {
      emit(PaymentError(message: e.toString()));
    }
  }

  Future<void> _onRedirectToPayment(
    RedirectToPayment event,
    Emitter<PaymentState> emit,
  ) async {
    emit(PaymentRedirecting());
    try {
      final result = await paymentApiService.redirectToPayment(event.data);
      if (result is Success && result.response != null) {
        final data = result.response!;
        String? redirectUrl = data.fold<String?>(
          (data) => data != null ? data['redirect_url']?.toString() : "",
          (_) => "",
        );

        emit(PaymentRedirectReady(redirectUrl: redirectUrl));
      } else if (result is Failure) {
        emit(
          PaymentError(
            message: result.errorResponse?.toString() ?? 'Failed to redirect',
          ),
        );
      }
    } catch (e) {
      emit(PaymentError(message: e.toString()));
    }
  }

  Future<void> _onVerifyPayment(
    VerifyPayment event,
    Emitter<PaymentState> emit,
  ) async {
    emit(PaymentVerifying());
    try {
      final result = await paymentApiService.verifyPayment(event.data);
      if (result is Success && result.response != null) {
        final data = result.response!;
        final payment = data.fold<PaymentModel>(
          (paymentData) =>
              PaymentModel.fromJson(paymentData as Map<String, dynamic>),
          (data) => PaymentModel.fromJson(data as Map<String, dynamic>),
        );
        emit(PaymentVerified(payment: payment));
      } else if (result is Failure) {
        emit(
          PaymentError(
            message:
                result.errorResponse?.toString() ??
                'Payment verification failed',
          ),
        );
      }
    } catch (e) {
      emit(PaymentError(message: e.toString()));
    }
  }

  Future<void> _onLoadPayments(
    LoadPayments event,
    Emitter<PaymentState> emit,
  ) async {
    emit(PaymentLoading());
    try {
      final result = await paymentApiService.getPayments();
      if (result is Success && result.response != null) {
        final data = result.response!;
        final payments = data.fold<List<PaymentModel>>(
          (data) => data != null ? [PaymentModel.fromJson(data)] : [],
          (item) =>
              item?.map((item) => PaymentModel.fromJson(item)).toList() ?? [],
        );
        emit(PaymentsLoaded(payments: payments));
      } else if (result is Failure) {
        emit(
          PaymentError(
            message:
                result.errorResponse?.toString() ?? 'Failed to load payments',
          ),
        );
      }
    } catch (e) {
      emit(PaymentError(message: e.toString()));
    }
  }

  Future<void> _onLoadPaymentDetail(
    LoadPaymentDetail event,
    Emitter<PaymentState> emit,
  ) async {
    emit(PaymentLoading());
    try {
      final result = await paymentApiService.getPaymentDetail(event.paymentId);
      if (result is Success && result.response != null) {
        final data = result.response!;
        final payment = data.fold<PaymentModel>(
          (paymentData) =>
              PaymentModel.fromJson(paymentData as Map<String, dynamic>),
          (data) => PaymentModel.fromJson(data as Map<String, dynamic>),
        );
        emit(PaymentDetailLoaded(payment: payment));
      } else if (result is Failure) {
        emit(
          PaymentError(
            message:
                result.errorResponse?.toString() ??
                'Failed to load payment detail',
          ),
        );
      }
    } catch (e) {
      emit(PaymentError(message: e.toString()));
    }
  }
}
