class DenominationCountsModel {
  int? notes500;
  int? notes200;
  int? notes100;
  int? notes50;
  int? notes20;
  int? notes10;
  int? notes5;
  int? notes2;
  int? notes1;
  int? coins20;
  int? coins10;
  int? coins5;
  int? coins2;
  int? coins1;
  int? coins05;

  DenominationCountsModel({
    this.notes500,
    this.notes200,
    this.notes100,
    this.notes50,
    this.notes20,
    this.notes10,
    this.notes5,
    this.notes2,
    this.notes1,
    this.coins20,
    this.coins10,
    this.coins5,
    this.coins2,
    this.coins1,
    this.coins05,
  });

  DenominationCountsModel.fromJson(Map<String, dynamic> json) {
    notes500 = _readInt(json['notes_500']);
    notes200 = _readInt(json['notes_200']);
    notes100 = _readInt(json['notes_100']);
    notes50 = _readInt(json['notes_50']);
    notes20 = _readInt(json['notes_20']);
    notes10 = _readInt(json['notes_10']);
    notes5 = _readInt(json['notes_5']);
    notes2 = _readInt(json['notes_2']);
    notes1 = _readInt(json['notes_1']);
    coins20 = _readInt(json['coins_20']);
    coins10 = _readInt(json['coins_10']);
    coins5 = _readInt(json['coins_5']);
    coins2 = _readInt(json['coins_2']);
    coins1 = _readInt(json['coins_1']);
    coins05 = _readInt(json['coins_0_5']);
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'notes_500': notes500,
      'notes_200': notes200,
      'notes_100': notes100,
      'notes_50': notes50,
      'notes_20': notes20,
      'notes_10': notes10,
      'notes_5': notes5,
      'notes_2': notes2,
      'notes_1': notes1,
      'coins_20': coins20,
      'coins_10': coins10,
      'coins_5': coins5,
      'coins_2': coins2,
      'coins_1': coins1,
      'coins_0_5': coins05,
    };
  }
}

class AccountDenominationsModel {
  late int status;
  int? accountId;
  DenominationCountsModel? counts;
  int? totalPaise;
  int? transactionCount;
  int? classifiedTransactionCount;
  int? unclassifiedTransactionCount;
  int? partialDenominationTransactionCount;
  int? unclassifiedNetPaise;
  int? ledgerNetPaise;
  String? error;

  AccountDenominationsModel({
    required this.status,
    this.accountId,
    this.counts,
    this.totalPaise,
    this.transactionCount,
    this.classifiedTransactionCount,
    this.unclassifiedTransactionCount,
    this.partialDenominationTransactionCount,
    this.unclassifiedNetPaise,
    this.ledgerNetPaise,
    this.error,
  });

  AccountDenominationsModel.fromJson(Map<String, dynamic> json) {
    status = _readInt(json['status']) ?? -1;
    accountId = _readInt(json['account_id']);

    if (json['counts'] is Map<String, dynamic>) {
      counts = DenominationCountsModel.fromJson(
        json['counts'] as Map<String, dynamic>,
      );
    }

    totalPaise = _readInt(json['total_paise']);
    transactionCount = _readInt(json['transaction_count']);
    classifiedTransactionCount = _readInt(
      json['classified_transaction_count'],
    );
    unclassifiedTransactionCount = _readInt(
      json['unclassified_transaction_count'],
    );
    partialDenominationTransactionCount = _readInt(
      json['partial_denomination_transaction_count'],
    );
    unclassifiedNetPaise = _readInt(json['unclassified_net_paise']);
    ledgerNetPaise = _readInt(json['ledger_net_paise']);
    final dynamic errorValue = json['error'];
    error = errorValue is String ? errorValue : null;
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'status': status,
      'account_id': accountId,
      'counts': counts?.toJson(),
      'total_paise': totalPaise,
      'transaction_count': transactionCount,
      'classified_transaction_count': classifiedTransactionCount,
      'unclassified_transaction_count': unclassifiedTransactionCount,
      'partial_denomination_transaction_count':
          partialDenominationTransactionCount,
      'unclassified_net_paise': unclassifiedNetPaise,
      'ledger_net_paise': ledgerNetPaise,
      'error': error,
    };
  }
}

class AccountDenominationsWithExecutionStatusModel {
  late bool isOK;
  AccountDenominationsModel? data;
  String? error;

  AccountDenominationsWithExecutionStatusModel({
    required this.isOK,
    this.data,
    this.error,
  });

  AccountDenominationsWithExecutionStatusModel.fromJson(
    Map<String, dynamic> json,
  ) {
    isOK = json['isOK'] == true;
    if (json['data'] is Map<String, dynamic>) {
      data = AccountDenominationsModel.fromJson(
        json['data'] as Map<String, dynamic>,
      );
    }
    error = json['error'] as String?;
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'isOK': isOK,
      'data': data?.toJson(),
      'error': error,
    };
  }
}

int? _readInt(dynamic value) {
  if (value is int) {
    return value;
  }

  if (value is num) {
    return value.toInt();
  }

  if (value is String) {
    return int.tryParse(value);
  }

  return null;
}