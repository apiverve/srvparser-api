/// Response models for the SRV Record Parser API.

/// API Response wrapper.
class SrvparserResponse {
  final String status;
  final dynamic error;
  final SrvparserData? data;

  /// Set only when the current plan locks one or more fields; null otherwise.
  final PremiumInfo? premium;

  SrvparserResponse({
    required this.status,
    this.error,
    this.data,
    this.premium,
  });

  factory SrvparserResponse.fromJson(Map<String, dynamic> json) => SrvparserResponse(
    status: json['status'] as String? ?? '',
    error: json['error'],
    data: json['data'] != null ? SrvparserData.fromJson(json['data']) : null,
    premium: json['premium'] != null ? PremiumInfo.fromJson(json['premium']) : null,
  );

  Map<String, dynamic> toJson() => {
    'status': status,
    if (error != null) 'error': error,
    if (data != null) 'data': data,
    if (premium != null) 'premium': premium!.toJson(),
  };
}

/// Describes fields the current plan does not unlock. Locked fields arrive as null
/// in [data], and [lockedFields] names them (nested ones use dot paths).
class PremiumInfo {
  final String? message;
  final String? upgradeUrl;
  final List<String>? lockedFields;

  PremiumInfo({this.message, this.upgradeUrl, this.lockedFields});

  factory PremiumInfo.fromJson(Map<String, dynamic> json) => PremiumInfo(
    message: json['message'] as String?,
    upgradeUrl: json['upgrade_url'] as String?,
    lockedFields: (json['locked_fields'] as List?)?.map((e) => e.toString()).toList(),
  );

  Map<String, dynamic> toJson() => {
    if (message != null) 'message': message,
    if (upgradeUrl != null) 'upgrade_url': upgradeUrl,
    if (lockedFields != null) 'locked_fields': lockedFields,
  };
}

/// Response data for the SRV Record Parser API.

class SrvparserData {
  String? rawRecord;
  SrvparserDataParsed? parsed;
  SrvparserDataServiceInfo? serviceInfo;
  SrvparserDataInterpretation? interpretation;
  bool? isValid;

  SrvparserData({
    this.rawRecord,
    this.parsed,
    this.serviceInfo,
    this.interpretation,
    this.isValid,
  });

  factory SrvparserData.fromJson(Map<String, dynamic> json) => SrvparserData(
      rawRecord: json['raw_record'],
      parsed: json['parsed'] != null ? SrvparserDataParsed.fromJson(json['parsed']) : null,
      serviceInfo: json['service_info'] != null ? SrvparserDataServiceInfo.fromJson(json['service_info']) : null,
      interpretation: json['interpretation'] != null ? SrvparserDataInterpretation.fromJson(json['interpretation']) : null,
      isValid: json['is_valid'],
    );
}

class SrvparserDataParsed {
  String? name;
  String? service;
  String? protocol;
  String? domain;
  num? ttl;
  String? classValue;
  num? priority;
  num? weight;
  num? port;
  String? target;

  SrvparserDataParsed({
    this.name,
    this.service,
    this.protocol,
    this.domain,
    this.ttl,
    this.classValue,
    this.priority,
    this.weight,
    this.port,
    this.target,
  });

  factory SrvparserDataParsed.fromJson(Map<String, dynamic> json) => SrvparserDataParsed(
      name: json['name'],
      service: json['service'],
      protocol: json['protocol'],
      domain: json['domain'],
      ttl: json['ttl'],
      classValue: json['class'],
      priority: json['priority'],
      weight: json['weight'],
      port: json['port'],
      target: json['target'],
    );
}

class SrvparserDataServiceInfo {
  String? name;
  String? description;
  num? defaultPort;

  SrvparserDataServiceInfo({
    this.name,
    this.description,
    this.defaultPort,
  });

  factory SrvparserDataServiceInfo.fromJson(Map<String, dynamic> json) => SrvparserDataServiceInfo(
      name: json['name'],
      description: json['description'],
      defaultPort: json['default_port'],
    );
}

class SrvparserDataInterpretation {
  String? priorityExplanation;
  String? weightExplanation;
  String? targetExplanation;

  SrvparserDataInterpretation({
    this.priorityExplanation,
    this.weightExplanation,
    this.targetExplanation,
  });

  factory SrvparserDataInterpretation.fromJson(Map<String, dynamic> json) => SrvparserDataInterpretation(
      priorityExplanation: json['priority_explanation'],
      weightExplanation: json['weight_explanation'],
      targetExplanation: json['target_explanation'],
    );
}

class SrvparserRequest {
  String record;

  SrvparserRequest({
    required this.record,
  });

  Map<String, dynamic> toJson() => {
      'record': record,
    };
}
