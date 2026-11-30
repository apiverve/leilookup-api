/// Response models for the LEI Lookup API.

/// API Response wrapper.
class LeilookupResponse {
  final String status;
  final dynamic error;
  final LeilookupData? data;

  /// Set only when the current plan locks one or more fields; null otherwise.
  final PremiumInfo? premium;

  LeilookupResponse({
    required this.status,
    this.error,
    this.data,
    this.premium,
  });

  factory LeilookupResponse.fromJson(Map<String, dynamic> json) => LeilookupResponse(
    status: json['status'] as String? ?? '',
    error: json['error'],
    data: json['data'] != null ? LeilookupData.fromJson(json['data']) : null,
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

/// Response data for the LEI Lookup API.

class LeilookupData {
  String? lei;
  String? legalName;
  String? legalNameLanguage;
  List<dynamic>? otherNames;
  List<dynamic>? transliteratedNames;
  String? entityStatus;
  String? entityCategory;
  dynamic entitySubCategory;
  LeilookupDataLegalform? legalForm;
  String? jurisdiction;
  String? creationDate;
  dynamic expiration;
  dynamic successor;
  LeilookupDataLegaladdress? legalAddress;
  LeilookupDataHeadquartersaddress? headquartersAddress;
  LeilookupDataRegistrationauthority? registrationAuthority;
  LeilookupDataRegistration? registration;
  LeilookupDataDirectparent? directParent;
  LeilookupDataUltimateparent? ultimateParent;
  dynamic fundManager;
  dynamic umbrellaFund;
  dynamic masterFund;
  dynamic headOffice;
  LeilookupDataChildcounts? childCounts;
  String? dataAsOf;

  LeilookupData({
    this.lei,
    this.legalName,
    this.legalNameLanguage,
    this.otherNames,
    this.transliteratedNames,
    this.entityStatus,
    this.entityCategory,
    this.entitySubCategory,
    this.legalForm,
    this.jurisdiction,
    this.creationDate,
    this.expiration,
    this.successor,
    this.legalAddress,
    this.headquartersAddress,
    this.registrationAuthority,
    this.registration,
    this.directParent,
    this.ultimateParent,
    this.fundManager,
    this.umbrellaFund,
    this.masterFund,
    this.headOffice,
    this.childCounts,
    this.dataAsOf,
  });

  factory LeilookupData.fromJson(Map<String, dynamic> json) => LeilookupData(
      lei: json['lei'],
      legalName: json['legalName'],
      legalNameLanguage: json['legalNameLanguage'],
      otherNames: (json['otherNames'] as List?)?.cast<dynamic>(),
      transliteratedNames: (json['transliteratedNames'] as List?)?.cast<dynamic>(),
      entityStatus: json['entityStatus'],
      entityCategory: json['entityCategory'],
      entitySubCategory: json['entitySubCategory'],
      legalForm: json['legalForm'] != null ? LeilookupDataLegalform.fromJson(json['legalForm']) : null,
      jurisdiction: json['jurisdiction'],
      creationDate: json['creationDate'],
      expiration: json['expiration'],
      successor: json['successor'],
      legalAddress: json['legalAddress'] != null ? LeilookupDataLegaladdress.fromJson(json['legalAddress']) : null,
      headquartersAddress: json['headquartersAddress'] != null ? LeilookupDataHeadquartersaddress.fromJson(json['headquartersAddress']) : null,
      registrationAuthority: json['registrationAuthority'] != null ? LeilookupDataRegistrationauthority.fromJson(json['registrationAuthority']) : null,
      registration: json['registration'] != null ? LeilookupDataRegistration.fromJson(json['registration']) : null,
      directParent: json['directParent'] != null ? LeilookupDataDirectparent.fromJson(json['directParent']) : null,
      ultimateParent: json['ultimateParent'] != null ? LeilookupDataUltimateparent.fromJson(json['ultimateParent']) : null,
      fundManager: json['fundManager'],
      umbrellaFund: json['umbrellaFund'],
      masterFund: json['masterFund'],
      headOffice: json['headOffice'],
      childCounts: json['childCounts'] != null ? LeilookupDataChildcounts.fromJson(json['childCounts']) : null,
      dataAsOf: json['dataAsOf'],
    );
}

class LeilookupDataLegalform {
  String? code;
  dynamic other;

  LeilookupDataLegalform({
    this.code,
    this.other,
  });

  factory LeilookupDataLegalform.fromJson(Map<String, dynamic> json) => LeilookupDataLegalform(
      code: json['code'],
      other: json['other'],
    );
}

class LeilookupDataLegaladdress {
  List<String>? addressLines;
  dynamic addressNumber;
  dynamic addressNumberWithinBuilding;
  dynamic mailRouting;
  String? city;
  String? region;
  String? postalCode;
  String? country;

  LeilookupDataLegaladdress({
    this.addressLines,
    this.addressNumber,
    this.addressNumberWithinBuilding,
    this.mailRouting,
    this.city,
    this.region,
    this.postalCode,
    this.country,
  });

  factory LeilookupDataLegaladdress.fromJson(Map<String, dynamic> json) => LeilookupDataLegaladdress(
      addressLines: (json['addressLines'] as List?)?.cast<String>(),
      addressNumber: json['addressNumber'],
      addressNumberWithinBuilding: json['addressNumberWithinBuilding'],
      mailRouting: json['mailRouting'],
      city: json['city'],
      region: json['region'],
      postalCode: json['postalCode'],
      country: json['country'],
    );
}

class LeilookupDataHeadquartersaddress {
  List<String>? addressLines;
  dynamic addressNumber;
  dynamic addressNumberWithinBuilding;
  dynamic mailRouting;
  String? city;
  String? region;
  String? postalCode;
  String? country;

  LeilookupDataHeadquartersaddress({
    this.addressLines,
    this.addressNumber,
    this.addressNumberWithinBuilding,
    this.mailRouting,
    this.city,
    this.region,
    this.postalCode,
    this.country,
  });

  factory LeilookupDataHeadquartersaddress.fromJson(Map<String, dynamic> json) => LeilookupDataHeadquartersaddress(
      addressLines: (json['addressLines'] as List?)?.cast<String>(),
      addressNumber: json['addressNumber'],
      addressNumberWithinBuilding: json['addressNumberWithinBuilding'],
      mailRouting: json['mailRouting'],
      city: json['city'],
      region: json['region'],
      postalCode: json['postalCode'],
      country: json['country'],
    );
}

class LeilookupDataRegistrationauthority {
  String? id;
  dynamic otherId;
  String? entityId;

  LeilookupDataRegistrationauthority({
    this.id,
    this.otherId,
    this.entityId,
  });

  factory LeilookupDataRegistrationauthority.fromJson(Map<String, dynamic> json) => LeilookupDataRegistrationauthority(
      id: json['id'],
      otherId: json['otherId'],
      entityId: json['entityId'],
    );
}

class LeilookupDataRegistration {
  String? status;
  String? initialRegistrationDate;
  String? lastUpdateDate;
  String? nextRenewalDate;
  String? managingLou;
  String? validationSources;
  String? conformityFlag;

  LeilookupDataRegistration({
    this.status,
    this.initialRegistrationDate,
    this.lastUpdateDate,
    this.nextRenewalDate,
    this.managingLou,
    this.validationSources,
    this.conformityFlag,
  });

  factory LeilookupDataRegistration.fromJson(Map<String, dynamic> json) => LeilookupDataRegistration(
      status: json['status'],
      initialRegistrationDate: json['initialRegistrationDate'],
      lastUpdateDate: json['lastUpdateDate'],
      nextRenewalDate: json['nextRenewalDate'],
      managingLou: json['managingLou'],
      validationSources: json['validationSources'],
      conformityFlag: json['conformityFlag'],
    );
}

class LeilookupDataDirectparent {
  String? lei;
  String? legalName;
  String? country;
  String? relationshipStatus;
  String? startDate;

  LeilookupDataDirectparent({
    this.lei,
    this.legalName,
    this.country,
    this.relationshipStatus,
    this.startDate,
  });

  factory LeilookupDataDirectparent.fromJson(Map<String, dynamic> json) => LeilookupDataDirectparent(
      lei: json['lei'],
      legalName: json['legalName'],
      country: json['country'],
      relationshipStatus: json['relationshipStatus'],
      startDate: json['startDate'],
    );
}

class LeilookupDataUltimateparent {
  String? lei;
  String? legalName;
  String? country;
  String? relationshipStatus;
  String? startDate;

  LeilookupDataUltimateparent({
    this.lei,
    this.legalName,
    this.country,
    this.relationshipStatus,
    this.startDate,
  });

  factory LeilookupDataUltimateparent.fromJson(Map<String, dynamic> json) => LeilookupDataUltimateparent(
      lei: json['lei'],
      legalName: json['legalName'],
      country: json['country'],
      relationshipStatus: json['relationshipStatus'],
      startDate: json['startDate'],
    );
}

class LeilookupDataChildcounts {
  num? directChildren;
  num? ultimateChildren;
  num? managedFunds;
  num? subFunds;
  num? feederFunds;
  num? branches;

  LeilookupDataChildcounts({
    this.directChildren,
    this.ultimateChildren,
    this.managedFunds,
    this.subFunds,
    this.feederFunds,
    this.branches,
  });

  factory LeilookupDataChildcounts.fromJson(Map<String, dynamic> json) => LeilookupDataChildcounts(
      directChildren: json['directChildren'],
      ultimateChildren: json['ultimateChildren'],
      managedFunds: json['managedFunds'],
      subFunds: json['subFunds'],
      feederFunds: json['feederFunds'],
      branches: json['branches'],
    );
}

class LeilookupRequest {
  String? lei;

  LeilookupRequest({
    this.lei,
  });

  Map<String, dynamic> toJson() => {
      if (lei != null) 'lei': lei,
    };
}
