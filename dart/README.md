# LEI Lookup API - Dart/Flutter Client

LEI Lookup returns the GLEIF record for any of the 3.5 million Legal Entity Identifiers: legal name, legal form, jurisdiction, registered and headquarters address, registration authority ID, entity and registration status and renewal date, plus direct and ultimate parents, fund managers and branch head offices. Search by the start of a legal name to find an entity's LEI.

[![pub package](https://img.shields.io/pub/v/apiverve_leilookup.svg)](https://pub.dev/packages/apiverve_leilookup)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)

This is the Dart/Flutter client for the [LEI Lookup API](https://apiverve.com/marketplace/leilookup?utm_source=dart&utm_medium=referral&utm_content=readme).

## Installation

Add this to your `pubspec.yaml`:

```yaml
dependencies:
  apiverve_leilookup: ^1.2.7
```

Then run:

```bash
dart pub get
# or for Flutter
flutter pub get
```

## Usage

```dart
import 'package:apiverve_leilookup/apiverve_leilookup.dart';

void main() async {
  final client = LeilookupClient('YOUR_API_KEY');

  try {
    final response = await client.execute({
      'lei': 'G5GSEF7VJP5I7OUK5573'
    });

    print('Status: ${response.status}');
    print('Data: ${response.data}');
  } catch (e) {
    print('Error: $e');
  }
}
```

## Response

```json
{
  "status": "ok",
  "error": null,
  "data": {
    "lei": "G5GSEF7VJP5I7OUK5573",
    "legalName": "BARCLAYS BANK PLC",
    "legalNameLanguage": "en",
    "otherNames": [],
    "transliteratedNames": [],
    "entityStatus": "ACTIVE",
    "entityCategory": "GENERAL",
    "entitySubCategory": null,
    "legalForm": {
      "code": "B6ES",
      "other": null
    },
    "jurisdiction": "GB",
    "creationDate": "1971-10-04",
    "expiration": null,
    "successor": null,
    "legalAddress": {
      "addressLines": [
        "1 CHURCHILL PLACE"
      ],
      "addressNumber": null,
      "addressNumberWithinBuilding": null,
      "mailRouting": null,
      "city": "LONDON",
      "region": "GB-LND",
      "postalCode": "E14 5HP",
      "country": "GB"
    },
    "headquartersAddress": {
      "addressLines": [
        "1 CHURCHILL PLACE"
      ],
      "addressNumber": null,
      "addressNumberWithinBuilding": null,
      "mailRouting": null,
      "city": "LONDON",
      "region": "GB-LND",
      "postalCode": "E14 5HP",
      "country": "GB"
    },
    "registrationAuthority": {
      "id": "RA000585",
      "otherId": null,
      "entityId": "01026167"
    },
    "registration": {
      "status": "ISSUED",
      "initialRegistrationDate": "2012-06-06",
      "lastUpdateDate": "2026-04-13",
      "nextRenewalDate": "2027-04-30",
      "managingLou": "213800WAVVOPS85N2205",
      "validationSources": "FULLY_CORROBORATED",
      "conformityFlag": "CONFORMING"
    },
    "directParent": {
      "lei": "213800LBQA1Y9L22JB70",
      "legalName": "BARCLAYS PLC",
      "country": "GB",
      "relationshipStatus": "ACTIVE",
      "startDate": "2024-01-01"
    },
    "ultimateParent": {
      "lei": "213800LBQA1Y9L22JB70",
      "legalName": "BARCLAYS PLC",
      "country": "GB",
      "relationshipStatus": "ACTIVE",
      "startDate": "2024-01-01"
    },
    "fundManager": null,
    "umbrellaFund": null,
    "masterFund": null,
    "headOffice": null,
    "childCounts": {
      "directChildren": 73,
      "ultimateChildren": 0,
      "managedFunds": 32,
      "subFunds": 0,
      "feederFunds": 0,
      "branches": 3
    },
    "dataAsOf": "2026-11-28"
  }
}
```

## API Reference

- **API Home:** [LEI Lookup API](https://apiverve.com/marketplace/leilookup?utm_source=dart&utm_medium=referral&utm_content=readme)
- **Documentation:** [docs.apiverve.com/ref/leilookup](https://docs.apiverve.com/ref/leilookup?utm_source=dart&utm_medium=referral&utm_content=readme)

## Authentication

All requests require an API key. Get yours at [apiverve.com](https://apiverve.com?utm_source=dart&utm_medium=referral&utm_content=readme).

## License

MIT License - see [LICENSE](LICENSE) for details.

---

Built with Dart for [APIVerve](https://apiverve.com?utm_source=dart&utm_medium=referral&utm_content=readme)
