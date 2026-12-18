import 'package:account_ledger_library/models/account_denominations_model.dart';

String? formatAccountDenominations(AccountDenominationsModel model) {
  final DenominationCountsModel? counts = model.counts;
  final int? totalPaise = model.totalPaise;
  final int? transactionCount = model.transactionCount;
  final int? classifiedCount = model.classifiedTransactionCount;
  final int? partialCount = model.partialDenominationTransactionCount;
  final int? unclassifiedCount = model.unclassifiedTransactionCount;
  final int? unclassifiedNetPaise = model.unclassifiedNetPaise;
  final int? ledgerNetPaise = model.ledgerNetPaise;

  if (counts == null ||
      totalPaise == null ||
      transactionCount == null ||
      classifiedCount == null ||
      partialCount == null ||
      unclassifiedCount == null ||
      unclassifiedNetPaise == null ||
      ledgerNetPaise == null) {
    return null;
  }

  final List<_DenominationRow> rows = <_DenominationRow>[
    _DenominationRow('₹500 note', 50000, counts.notes500),
    _DenominationRow('₹200 note', 20000, counts.notes200),
    _DenominationRow('₹100 note', 10000, counts.notes100),
    _DenominationRow('₹50 note', 5000, counts.notes50),
    _DenominationRow('₹20 note', 2000, counts.notes20),
    _DenominationRow('₹10 note', 1000, counts.notes10),
    _DenominationRow('₹5 note', 500, counts.notes5),
    _DenominationRow('₹2 note', 200, counts.notes2),
    _DenominationRow('₹1 note', 100, counts.notes1),
    _DenominationRow('₹20 coin', 2000, counts.coins20),
    _DenominationRow('₹10 coin', 1000, counts.coins10),
    _DenominationRow('₹5 coin', 500, counts.coins5),
    _DenominationRow('₹2 coin', 200, counts.coins2),
    _DenominationRow('₹1 coin', 100, counts.coins1),
    _DenominationRow('₹0.50 coin', 50, counts.coins05),
  ];

  if (rows.any((_DenominationRow row) => row.count == null)) {
    return null;
  }

  final List<String> lines = <String>[];
  bool hasNegativeCount = false;

  for (final _DenominationRow row in rows) {
    final int count = row.count!;

    if (count < 0) {
      hasNegativeCount = true;
    }

    lines.add(
      '${row.label} x $count = ${_formatPaise(count * row.paiseValue)}',
    );
  }

  lines.add('Total: ${_formatPaise(totalPaise)}');
  lines.add(
    'Transactions: $transactionCount (classified: $classifiedCount, partial: $partialCount, unclassified: $unclassifiedCount)',
  );
  lines.add('Unclassified net: ${_formatPaise(unclassifiedNetPaise)}');
  lines.add('Ledger net: ${_formatPaise(ledgerNetPaise)}');

  if (unclassifiedCount > 0 || partialCount > 0) {
    lines.add(
      'Warning: $unclassifiedCount unclassified and $partialCount partial transactions; unclassified net ${_formatPaise(unclassifiedNetPaise)}',
    );
  }

  if (ledgerNetPaise != totalPaise) {
    lines.add(
      'Warning: ledger net ${_formatPaise(ledgerNetPaise)} does not match denomination total ${_formatPaise(totalPaise)}',
    );
  }

  if (hasNegativeCount) {
    lines.add('Warning: one or more denomination counts are negative');
  }

  return lines.join('\n');
}

String _formatPaise(int paise) {
  final int absolutePaise = paise < 0 ? -paise : paise;
  final String sign = paise < 0 ? '-' : '';
  final String paiseText = (absolutePaise % 100).toString().padLeft(2, '0');
  final String rupeeText = _groupDigits(absolutePaise ~/ 100);
  return '$sign₹$rupeeText.$paiseText';
}

String _groupDigits(int value) {
  final String digits = value.toString();
  final StringBuffer buffer = StringBuffer();

  for (int i = 0; i < digits.length; i++) {
    if (i > 0 && (digits.length - i) % 3 == 0) {
      buffer.write(',');
    }

    buffer.write(digits[i]);
  }

  return buffer.toString();
}

class _DenominationRow {
  final String label;
  final int paiseValue;
  final int? count;

  const _DenominationRow(this.label, this.paiseValue, this.count);
}