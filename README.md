# [LEI Lookup API](https://apiverve.com/marketplace/leilookup?utm_source&#x3D;github&amp;utm_medium&#x3D;referral&amp;utm_content&#x3D;readme)

LEI Lookup returns the GLEIF record for any of the 3.5 million Legal Entity Identifiers: legal name, legal form, jurisdiction, registered and headquarters address, registration authority ID, entity and registration status and renewal date, plus direct and ultimate parents, fund managers and branch head offices. Search by the start of a legal name to find an entity&#x27;s LEI.

The LEI Lookup API provides a simple, reliable way to integrate lei lookup functionality into your applications. Built for developers who need production-ready lei lookup capabilities without the complexity of building from scratch.

**[View API Details →](https://apiverve.com/marketplace/leilookup?utm_source&#x3D;github&amp;utm_medium&#x3D;referral&amp;utm_content&#x3D;readme)**

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)
[![API Status](https://img.shields.io/badge/Status-Active-green.svg)](https://apiverve.com/marketplace/leilookup?utm_source&#x3D;github&amp;utm_medium&#x3D;referral&amp;utm_content&#x3D;readme)
[![Method](https://img.shields.io/badge/Method-GET-blue.svg)](#)
[![Platform](https://img.shields.io/badge/Platform-Multi--Platform-orange.svg)](#installation)

**Available on:**
[![npm](https://img.shields.io/badge/npm-CB3837?style=flat&logo=npm&logoColor=white)](https://www.npmjs.com/package/@apiverve/leilookup)
[![NuGet](https://img.shields.io/badge/NuGet-004880?style=flat&logo=nuget&logoColor=white)](https://www.nuget.org/packages/APIVerve.API.LEILookup)
[![PyPI](https://img.shields.io/badge/PyPI-3776AB?style=flat&logo=python&logoColor=white)](https://pypi.org/project/apiverve-leilookup/)
[![RubyGems](https://img.shields.io/badge/RubyGems-E9573F?style=flat&logo=rubygems&logoColor=white)](https://rubygems.org/gems/apiverve_leilookup)
[![Packagist](https://img.shields.io/badge/Packagist-F28D1A?style=flat&logo=packagist&logoColor=white)](https://packagist.org/packages/apiverve/leilookup)
[![Go](https://img.shields.io/badge/Go-00ADD8?style=flat&logo=go&logoColor=white)](#-go)
[![Dart](https://img.shields.io/badge/Dart-0175C2?style=flat&logo=dart&logoColor=white)](https://pub.dev/packages/apiverve_leilookup)
[![JitPack](https://img.shields.io/badge/JitPack-2E7D32?style=flat&logo=android&logoColor=white)](#-android-jitpack)

---

## Quick Start

### Using JavaScript

```javascript
async function callLEILookupAPI() {
    try {
        const params = new URLSearchParams({
            lei: 'G5GSEF7VJP5I7OUK5573'
        });

        const response = await fetch(`https://api.apiverve.com/v1/leilookup?${params}`, {
            method: 'GET',
            headers: {
                'x-api-key': 'YOUR_API_KEY_HERE'
            }
        });

        const data = await response.json();
        console.log(data);
    } catch (error) {
        console.error('Error:', error);
    }
}

callLEILookupAPI();
```

### Using cURL

```bash
curl -X GET "https://api.apiverve.com/v1/leilookup?lei=G5GSEF7VJP5I7OUK5573" \
  -H "x-api-key: YOUR_API_KEY_HERE"
```

**Get your API key:** [https://apiverve.com](https://apiverve.com)

**📁 For more examples, see the [examples folder](./examples/)**

---

## Installation

Choose your preferred programming language:

### 📦 NPM (JavaScript/Node.js)

```bash
npm install @apiverve/leilookup
```

[**View NPM Package →**](https://www.npmjs.com/package/@apiverve/leilookup) | [**Package Code →**](./npm/)

---

### 🔷 NuGet (.NET/C#)

```bash
dotnet add package APIVerve.API.LEILookup
```

[**View NuGet Package →**](https://www.nuget.org/packages/APIVerve.API.LEILookup) | [**Package Code →**](./nuget/)

---

### 🐍 Python (PyPI)

```bash
pip install apiverve-leilookup
```

[**View PyPI Package →**](https://pypi.org/project/apiverve-leilookup/) | [**Package Code →**](./python/)

---

### 💎 Ruby (RubyGems)

```bash
gem install apiverve_leilookup
```

[**View RubyGems Package →**](https://rubygems.org/gems/apiverve_leilookup) | [**Package Code →**](./ruby/)

---

### 🐘 PHP (Packagist)

```bash
composer require apiverve/leilookup
```

[**View Packagist Package →**](https://packagist.org/packages/apiverve/leilookup) | [**Package Code →**](./php/)

---

### 🎯 Dart (pub.dev)

```bash
dart pub add apiverve_leilookup
```

[**View pub.dev Package →**](https://pub.dev/packages/apiverve_leilookup) | [**Package Code →**](./dart/)

---

### 🤖 Android (JitPack)

```gradle
implementation 'com.github.apiverve:leilookup-api:1.0.0'
```

[**Package Code →**](./android/)

---

### 🐹 Go

```bash
go get github.com/apiverve/leilookup-api/go
```

[**Package Code →**](./go/)

---

## Why Use This API?

| Feature | Benefit |
|---------|---------|
| **Multi-language SDKs** | Native packages for JavaScript, Python, C#, Go, and Android |
| **Simple Integration** | Single API key authentication, consistent response format |
| **Production Ready** | 99.9% uptime SLA, served from 24 global regions |
| **Comprehensive Docs** | Full examples, OpenAPI spec, and dedicated support |

---

## Documentation

- 🏠 **API Home:** [LEI Lookup API](https://apiverve.com/marketplace/leilookup?utm_source&#x3D;github&amp;utm_medium&#x3D;referral&amp;utm_content&#x3D;readme)
- 📚 **API Reference:** [docs.apiverve.com/ref/leilookup](https://docs.apiverve.com/ref/leilookup)
- 📖 **OpenAPI Spec:** [openapi.yaml](./openapi.yaml)
- 💡 **Examples:** [examples/](./examples/)

---

## What Can You Build?

The LEI Lookup API is commonly used for:

- **Web Applications** - Add lei lookup features to your frontend or backend
- **Mobile Apps** - Native SDKs for Android development
- **Automation** - Integrate with n8n, Zapier, or custom workflows
- **SaaS Products** - Enhance your product with lei lookup capabilities
- **Data Pipelines** - Process and analyze data at scale

---

## API Reference

### Authentication
All requests require an API key in the header:
```
x-api-key: YOUR_API_KEY_HERE
```

Get your API key: [https://apiverve.com](https://apiverve.com)

### Response Format

Every APIVerve endpoint returns the same envelope — check `status`, then read `data`:

```json
{
  "status": "ok",
  "error": null,
  "data": { ... }
}
```

### Example Response

A real response from the LEI Lookup API:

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

---

## Support & Community

- 🏠 **API Home**: [LEI Lookup API](https://apiverve.com/marketplace/leilookup?utm_source&#x3D;github&amp;utm_medium&#x3D;referral&amp;utm_content&#x3D;readme)
- 💬 **Support**: [https://apiverve.com/contact](https://apiverve.com/contact)
- 🐛 **Issues**: [GitHub Issues](../../issues)
- 📖 **Documentation**: [https://docs.apiverve.com](https://docs.apiverve.com)
- 🌐 **Website**: [https://apiverve.com](https://apiverve.com)

---

## Contributing

We welcome contributions! Please see [CONTRIBUTING.md](CONTRIBUTING.md) for guidelines.

---

## Security

For security concerns, please review our [Security Policy](SECURITY.md).

---

## License

This project is licensed under the **MIT License** - see the [LICENSE](LICENSE) file for details.

---

## Acknowledgments

Built with ❤️ by [APIVerve](https://apiverve.com)

Copyright © 2026 APIVerve. All rights reserved.
