import 'depot_period.dart';
import 'parqet_json.dart';

enum DepotAssetType {
  security('security'),
  crypto('crypto'),
  commodity('commodity'),
  cash('cash'),
  custom('custom'),
  insurance('insurance'),
  p2p('p2p'),
  realEstate('real_estate');

  final String wire;

  const DepotAssetType(this.wire);

  static DepotAssetType fromWire(Object? value) => values.firstWhere(
    (t) => t.wire == value,
    orElse: () => DepotAssetType.custom,
  );
}

/// What a holding is, with securities split further. Parqet only reports
/// "security", so stock, ETF, ETC, fund and bond are told apart by the name.
enum DepotHoldingKind {
  stock,
  stockDividend,
  stockGrowth,
  etf,
  etfDistributing,
  etfAccumulating,

  /// Exchange-traded commodity or note: a debt security tracking gold, a
  /// commodity or crypto, not a fund.
  etc,
  fund,
  fundDistributing,
  fundAccumulating,
  bond,
  crypto,
  commodity,
  cash,
  insurance,
  p2p,
  realEstate,
  other;

  static final _etf = RegExp(r'\bETF\b', caseSensitive: false);
  static final _etc = RegExp(
    r'\b(ETC|ETN|ETP)\b|\b(Xetra|EUWAX)[- ]Gold\b|\bGold Bullion Securities\b'
    r'|\bPhysical (Swiss )?(Gold|Silver|Platinum|Palladium|Precious Metals?'
    r'|Bitcoin|Ethereum)\b',
    caseSensitive: false,
  );
  static final _fund = RegExp(
    r'\b(Fonds|Funds?|SICAV|UCITS|Investmentfonds)\b',
    caseSensitive: false,
  );
  static final _distributing = RegExp(
    r'\b(DIS|DIST|DISTRIBUTING|AUSSCH[ÜU]TTEND)\b|\(D\)|\b\d+D\b',
    caseSensitive: false,
  );
  static final _accumulating = RegExp(
    r'\b(ACC|ACCUMULATING|THESAURIEREND)\b|\(C\)|\b\d+C\b',
    caseSensitive: false,
  );

  static final _bond = RegExp(
    r'^\s*\d{1,2}(?:[.,]\d{1,4})?\s?%|\bAnl\.'
    r'|\b(Anleihen?|Bonds?|Notes?|MTN|FLR|Schuldverschreibung(en)?'
    r'|Pfandbriefe?|Obligation(en)?|Schatzanweisung(en)?|Treasury)\b',
    caseSensitive: false,
  );

  static bool _isDistributingFund(String name, double dividends) =>
      _distributing.hasMatch(name) ||
      (!_accumulating.hasMatch(name) && dividends > 0);

  /// Splits [stock], [etf] and [fund] into distributing/dividend and
  /// accumulating/growth variants for the overview allocation.
  DepotHoldingKind detailed({
    required String name,
    required double dividends,
  }) => switch (this) {
    stock => dividends > 0 ? stockDividend : stockGrowth,
    etf =>
      _isDistributingFund(name, dividends) ? etfDistributing : etfAccumulating,
    fund =>
      _isDistributingFund(name, dividends)
          ? fundDistributing
          : fundAccumulating,
    final other => other,
  };

  /// The kind [detailed] split this one from, itself otherwise.
  DepotHoldingKind get group => switch (this) {
    stockDividend || stockGrowth => stock,
    etfDistributing || etfAccumulating => etf,
    fundDistributing || fundAccumulating => fund,
    final other => other,
  };

  /// The [detailed] variant that pays out nothing.
  bool get isAccumulating =>
      this == stockGrowth ||
      this == etfAccumulating ||
      this == fundAccumulating;

  static DepotHoldingKind of(DepotAssetType type, String name) =>
      switch (type) {
        DepotAssetType.security =>
          _etc.hasMatch(name)
              ? etc
              : _etf.hasMatch(name)
              ? etf
              : _fund.hasMatch(name)
              ? fund
              : _bond.hasMatch(name)
              ? bond
              : stock,
        DepotAssetType.crypto => crypto,
        DepotAssetType.commodity => commodity,
        DepotAssetType.cash => cash,
        DepotAssetType.insurance => insurance,
        DepotAssetType.p2p => p2p,
        DepotAssetType.realEstate => realEstate,
        DepotAssetType.custom => other,
      };
}

class DepotHolding {
  final String id;
  final String portfolioId;
  final String name;
  final DepotAssetType assetType;
  final String? isin;
  final String? symbol;
  final String? logo;
  final double shares;
  final double purchasePrice;
  final double purchaseValue;
  final double currentPrice;
  final double currentValue;
  final bool isSold;
  final double unrealizedGain;

  /// Percent, as Parqet reports it.
  final double unrealizedReturn;
  final double realizedGain;
  final double dividends;
  final double fees;
  final double taxes;
  final double? xirr;
  final double? ttwror;
  final DateTime? earliestActivity;
  final DateTime? quoteAt;
  final String? quoteExchange;

  const DepotHolding({
    required this.id,
    required this.portfolioId,
    required this.name,
    required this.assetType,
    this.isin,
    this.symbol,
    this.logo,
    required this.shares,
    required this.purchasePrice,
    required this.purchaseValue,
    required this.currentPrice,
    required this.currentValue,
    required this.isSold,
    required this.unrealizedGain,
    required this.unrealizedReturn,
    required this.realizedGain,
    required this.dividends,
    required this.fees,
    required this.taxes,
    this.xirr,
    this.ttwror,
    this.earliestActivity,
    this.quoteAt,
    this.quoteExchange,
  });

  double get totalGain => unrealizedGain + realizedGain + dividends;

  DepotHoldingKind get kind => DepotHoldingKind.of(assetType, name);

  static final _coupon = RegExp(r'^\s*(\d{1,2}(?:[.,]\d{1,4})?)\s?%');
  static final _maturity = RegExp(r'\((?:(\d{4})|\d{2}/(\d{2}))\)\s*$');

  /// Coupon rate in percent, as the name prints it ("4,375% ...").
  double? get couponRate {
    final match = _coupon.firstMatch(name);
    return match == null
        ? null
        : double.tryParse(match.group(1)!.replaceAll(',', '.'));
  }

  /// From "(2045)" or the "(15/45)" term of a WM-style bond name.
  int? get maturityYear {
    final match = _maturity.firstMatch(name);
    if (match == null) return null;
    final full = match.group(1);
    return full != null ? int.parse(full) : 2000 + int.parse(match.group(2)!);
  }

  /// ISIN or crypto symbol, whichever identifies the asset.
  String? get identifier => isin ?? symbol;

  String get key => DepotHoldingPerformance.keyOf(portfolioId, id);

  factory DepotHolding.fromJson(String portfolioId, Map<String, dynamic> json) {
    final asset = ParqetJson.object(json['asset']);
    final position = ParqetJson.object(json['position']);
    final performance = ParqetJson.object(json['performance']);
    final unrealized = ParqetJson.inInterval(performance, 'unrealizedGains');
    final kpis = ParqetJson.inInterval(performance, 'kpis');
    final nickname = json['nickname'] as String?;
    final quote = ParqetJson.object(json['quote']);
    return DepotHolding(
      id: json['id'] as String,
      portfolioId: portfolioId,
      name: (nickname?.isNotEmpty ?? false)
          ? nickname!
          : asset['name'] as String? ?? asset['symbol'] as String? ?? '',
      assetType: DepotAssetType.fromWire(asset['type']),
      isin: asset['isin'] as String?,
      symbol: asset['symbol'] as String?,
      logo: json['logo'] as String?,
      shares: ParqetJson.number(position['shares']),
      purchasePrice: ParqetJson.number(position['purchasePrice']),
      purchaseValue: ParqetJson.number(position['purchaseValue']),
      currentPrice: ParqetJson.number(position['currentPrice']),
      currentValue: ParqetJson.number(position['currentValue']),
      isSold: position['isSold'] == true,
      unrealizedGain: ParqetJson.number(unrealized['gainNet']),
      unrealizedReturn: ParqetJson.number(unrealized['returnNet']),
      realizedGain: ParqetJson.number(
        ParqetJson.inInterval(performance, 'realizedGains')['gainNet'],
      ),
      dividends: ParqetJson.number(
        ParqetJson.inInterval(performance, 'dividends')['gainNet'],
      ),
      fees: ParqetJson.number(
        ParqetJson.inInterval(performance, 'fees')['fees'],
      ),
      taxes: ParqetJson.number(
        ParqetJson.inInterval(performance, 'taxes')['taxes'],
      ),
      xirr: ParqetJson.numberOrNull(kpis['xirr']),
      ttwror: ParqetJson.numberOrNull(kpis['ttwror']),
      earliestActivity: ParqetJson.date(json['earliestActivityDate']),
      quoteAt: ParqetJson.date(quote['datetime']),
      quoteExchange: quote['exchange'] as String?,
    );
  }

  factory DepotHolding.fromMap(Map<String, Object?> map) => DepotHolding(
    id: map['id'] as String,
    portfolioId: map['portfolio_id'] as String,
    name: map['name'] as String,
    assetType: DepotAssetType.fromWire(map['asset_type']),
    isin: map['isin'] as String?,
    symbol: map['symbol'] as String?,
    logo: map['logo'] as String?,
    shares: map['shares'] as double,
    purchasePrice: map['purchase_price'] as double,
    purchaseValue: map['purchase_value'] as double,
    currentPrice: map['current_price'] as double,
    currentValue: map['current_value'] as double,
    isSold: map['is_sold'] == 1,
    unrealizedGain: map['unrealized_gain'] as double,
    unrealizedReturn: map['unrealized_return'] as double,
    realizedGain: map['realized_gain'] as double,
    dividends: map['dividends'] as double,
    fees: map['fees'] as double,
    taxes: map['taxes'] as double,
    xirr: map['xirr'] as double?,
    ttwror: map['ttwror'] as double?,
    earliestActivity: ParqetJson.fromEpoch(map['earliest_activity']),
    quoteAt: ParqetJson.fromEpoch(map['quote_at']),
    quoteExchange: map['quote_exchange'] as String?,
  );

  Map<String, Object?> toMap() => {
    'id': id,
    'portfolio_id': portfolioId,
    'name': name,
    'asset_type': assetType.wire,
    'isin': isin,
    'symbol': symbol,
    'logo': logo,
    'shares': shares,
    'purchase_price': purchasePrice,
    'purchase_value': purchaseValue,
    'current_price': currentPrice,
    'current_value': currentValue,
    'is_sold': isSold ? 1 : 0,
    'unrealized_gain': unrealizedGain,
    'unrealized_return': unrealizedReturn,
    'realized_gain': realizedGain,
    'dividends': dividends,
    'fees': fees,
    'taxes': taxes,
    'xirr': xirr,
    'ttwror': ttwror,
    'earliest_activity': earliestActivity?.millisecondsSinceEpoch,
    'quote_at': quoteAt?.millisecondsSinceEpoch,
    'quote_exchange': quoteExchange,
  };
}

/// How one holding did within one period.
class DepotHoldingPerformance {
  final String portfolioId;
  final String holdingId;
  final DepotPeriod period;

  /// Unrealized and realized gains plus dividends, net, within the period.
  final double gain;

  /// [gain] in percent of the money at stake, so both always share a sign;
  /// null when there is no base, e.g. for a position closed before the period.
  final double? returnPercent;

  /// Quote at the start of the period; for today, the previous close.
  final double? startPrice;

  const DepotHoldingPerformance({
    required this.portfolioId,
    required this.holdingId,
    required this.period,
    required this.gain,
    this.returnPercent,
    this.startPrice,
  });

  static String keyOf(String portfolioId, String holdingId) =>
      '$portfolioId/$holdingId';

  String get key => keyOf(portfolioId, holdingId);

  factory DepotHoldingPerformance.fromJson(
    String portfolioId,
    DepotPeriod period,
    Map<String, dynamic> json,
  ) {
    final performance = ParqetJson.object(json['performance']);
    final unrealized = ParqetJson.inInterval(performance, 'unrealizedGains');
    final gain =
        ParqetJson.number(unrealized['gainNet']) +
        ParqetJson.number(
          ParqetJson.inInterval(performance, 'realizedGains')['gainNet'],
        ) +
        ParqetJson.number(
          ParqetJson.inInterval(performance, 'dividends')['gainNet'],
        );
    // Not TTWROR, which can be positive on a loss. Base: value at the period
    // start, or the cost basis for a position opened within it (always Max).
    final startValue = ParqetJson.number(
      ParqetJson.object(performance['valuation'])['atIntervalStart'],
    );
    final base = startValue > 0
        ? startValue
        : ParqetJson.number(
            ParqetJson.object(json['position'])['purchaseValue'],
          );
    return DepotHoldingPerformance(
      portfolioId: portfolioId,
      holdingId: json['id'] as String,
      period: period,
      gain: gain,
      returnPercent: base > 0 ? gain / base * 100 : null,
      startPrice: ParqetJson.numberOrNull(
        ParqetJson.object(json['startQuote'])['price'],
      ),
    );
  }

  factory DepotHoldingPerformance.fromMap(Map<String, Object?> map) =>
      DepotHoldingPerformance(
        portfolioId: map['portfolio_id'] as String,
        holdingId: map['holding_id'] as String,
        period: DepotPeriod.fromWire(map['period']),
        gain: map['gain'] as double,
        returnPercent: map['return_percent'] as double?,
        startPrice: map['start_price'] as double?,
      );

  Map<String, Object?> toMap() => {
    'portfolio_id': portfolioId,
    'holding_id': holdingId,
    'period': period.wire,
    'gain': gain,
    'return_percent': returnPercent,
    'start_price': startPrice,
  };
}

class DepotHoldingOrder {
  final String portfolioId;
  final String holdingId;
  final int position;

  const DepotHoldingOrder({
    required this.portfolioId,
    required this.holdingId,
    required this.position,
  });

  String get key => DepotHoldingPerformance.keyOf(portfolioId, holdingId);

  factory DepotHoldingOrder.fromMap(Map<String, Object?> map) =>
      DepotHoldingOrder(
        portfolioId: map['portfolio_id'] as String,
        holdingId: map['holding_id'] as String,
        position: map['position'] as int,
      );

  Map<String, Object?> toMap() => {
    'portfolio_id': portfolioId,
    'holding_id': holdingId,
    'position': position,
  };
}
