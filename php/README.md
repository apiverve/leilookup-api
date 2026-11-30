# LEI Lookup API - PHP Package

LEI Lookup returns the GLEIF record for any of the 3.5 million Legal Entity Identifiers: legal name, legal form, jurisdiction, registered and headquarters address, registration authority ID, entity and registration status and renewal date, plus direct and ultimate parents, fund managers and branch head offices. Search by the start of a legal name to find an entity's LEI.

## Installation

Install via Composer:

```bash
composer require apiverve/leilookup
```

## Getting Started

Get your API key at [APIVerve](https://apiverve.com)

### Basic Usage

```php
<?php

require_once 'vendor/autoload.php';

use APIVerve\Leilookup\Client;

// Initialize the client
$client = new Client('YOUR_API_KEY');

// Make a request
$response = $client->execute(['lei' => 'G5GSEF7VJP5I7OUK5573']);

// Print the response
print_r($response);
```


### Error Handling

```php
use APIVerve\Leilookup\Client;
use APIVerve\Leilookup\Exceptions\APIException;
use APIVerve\Leilookup\Exceptions\ValidationException;

try {
    $response = $client->execute(['lei' => 'G5GSEF7VJP5I7OUK5573']);
    print_r($response['data']);
} catch (ValidationException $e) {
    echo "Validation error: " . implode(', ', $e->getErrors());
} catch (APIException $e) {
    echo "API error: " . $e->getMessage();
    echo "Status code: " . $e->getStatusCode();
}
```

### Debug Mode

```php
// Enable debug logging
$client = new Client(
    apiKey: 'YOUR_API_KEY',
    debug: true
);
```

## Example Response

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

## Requirements

- PHP 7.4 or higher
- Guzzle HTTP client

## Documentation

For more information, visit the [API Documentation](https://docs.apiverve.com/ref/leilookup?utm_source=packagist&utm_medium=referral&utm_content=readme).

## Support

- Website: [https://apiverve.com/marketplace/leilookup?utm_source=php&utm_medium=referral&utm_content=readme](https://apiverve.com/marketplace/leilookup?utm_source=php&utm_medium=referral&utm_content=readme)
- Email: hello@apiverve.com

## License

This package is available under the [MIT License](LICENSE).
