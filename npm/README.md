# LEI Lookup API

LEI Lookup returns the GLEIF record for any of the 3.5 million Legal Entity Identifiers: legal name, legal form, jurisdiction, registered and headquarters address, registration authority ID, entity and registration status and renewal date, plus direct and ultimate parents, fund managers and branch head offices. Search by the start of a legal name to find an entity's LEI.

[![npm version](https://img.shields.io/npm/v/@apiverve/leilookup.svg)](https://www.npmjs.com/package/@apiverve/leilookup)

This is a JavaScript wrapper for the [LEI Lookup API](https://apiverve.com/marketplace/leilookup?utm_source=npm&utm_medium=referral&utm_content=readme)

---

## Installation

Using npm:
```shell
npm install @apiverve/leilookup
```

Using yarn:
```shell
yarn add @apiverve/leilookup
```

---

## Configuration

Before using the LEI Lookup API client, you have to setup your account and obtain your API Key.
You can get it by signing up at [https://apiverve.com](https://apiverve.com?utm_source=npm&utm_medium=referral&utm_content=readme)

---

## Quick Start

[Get started with the Quick Start Guide](https://docs.apiverve.com/quickstart?utm_source=npm&utm_medium=referral&utm_content=readme)

The LEI Lookup API documentation is found here: [https://docs.apiverve.com/ref/leilookup](https://docs.apiverve.com/ref/leilookup?utm_source=npm&utm_medium=referral&utm_content=readme).
You can find parameters, example responses, and status codes documented here.

### Setup

```javascript
const leilookupAPI = require('@apiverve/leilookup');
const api = new leilookupAPI({
    api_key: '[YOUR_API_KEY]'
});
```

---

## Usage

---

### Perform Request

Using the API is simple. All you have to do is make a request. The API will return a response with the data you requested.

```javascript
var query = {
  lei: "G5GSEF7VJP5I7OUK5573"
};

api.execute(query, function (error, data) {
    if (error) {
        return console.error(error);
    } else {
        console.log(data);
    }
});
```

---

### Using Promises

You can also use promises to make requests. The API returns a promise that you can use to handle the response.

```javascript
var query = {
  lei: "G5GSEF7VJP5I7OUK5573"
};

api.execute(query)
    .then(data => {
        console.log(data);
    })
    .catch(error => {
        console.error(error);
    });
```

---

### Using Async/Await

You can also use async/await to make requests. The API returns a promise that you can use to handle the response.

```javascript
async function makeRequest() {
    var query = {
  lei: "G5GSEF7VJP5I7OUK5573"
};

    try {
        const data = await api.execute(query);
        console.log(data);
    } catch (error) {
        console.error(error);
    }
}
```

---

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

---

## Customer Support

Need any assistance? [Get in touch with Customer Support](https://apiverve.com/contact?utm_source=npm&utm_medium=referral&utm_content=readme).

---

## Updates

Stay up to date by following [@apiverveHQ](https://twitter.com/apiverveHQ) on Twitter.

---

## Legal

All usage of the APIVerve website, API, and services is subject to the [APIVerve Terms of Service](https://apiverve.com/terms?utm_source=npm&utm_medium=referral&utm_content=readme) and [Privacy Policy](https://apiverve.com/privacy?utm_source=npm&utm_medium=referral&utm_content=readme).

---

## License
Licensed under the MIT License (MIT)

Copyright (&copy;) 2026 APIVerve, and EvlarSoft LLC

Permission is hereby granted, free of charge, to any person obtaining a copy of this software and associated documentation files (the "Software"), to deal in the Software without restriction, including without limitation the rights to use, copy, modify, merge, publish, distribute, sublicense, and/or sell copies of the Software, and to permit persons to whom the Software is furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY, FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE SOFTWARE.
