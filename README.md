<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=bytbil-scraper"><img src="images/banner.png" alt="Bytbil Scraper API by Piloterr – scrape Bytbil data as JSON" width="100%"></a>
</p>

# Bytbil Scraper API

[![Discord](https://img.shields.io/badge/Discord-Join%20the%20community-5865F2?logo=discord&logoColor=white)](https://discord.gg/CFj3ph8aHU) [![Get API key](https://img.shields.io/badge/Piloterr-Get%20a%20free%20API%20key-111827)](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=bytbil-scraper) [![API docs](https://img.shields.io/badge/Docs-OpenAPI-0EA5E9)](https://app.piloterr.com/openapi) [![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

The **Piloterr Bytbil Scraper API** lets you extract public data from Bytbil as **clean, structured JSON** — no proxies, headless browsers or HTML parsing to maintain. Endpoints available in production:

- **Bytbil Ad API** — Read one Bytbil used-car ad from its URL, including price, mileage in km, specifications, seller, address and photos.
- **Bytbil Search API** — List used cars on Bytbil from a keyword or a search URL, with price, year, mileage, and place.

Use it for listing monitoring, price benchmarks, stock sourcing or market analytics on second-hand and vehicle marketplaces.

| Endpoint | Path | Credits | What you get |
|---|---|---|---|
| [Bytbil Ad API](#bytbil-ad-api) | `/v2/bytbil/ad` | 100 | Read one Bytbil used-car ad from its URL, including price, mileage in km, specifications, seller, address and photos. |
| [Bytbil Search API](#bytbil-search-api) | `/v2/bytbil/search` | 100 | List used cars on Bytbil from a keyword or a search URL, with price, year, mileage, and place. |

## Table of contents

- [How it works](#how-it-works)
- [Bytbil Ad API](#bytbil-ad-api)
- [Bytbil Search API](#bytbil-search-api)
- [Code examples in other languages](#code-examples-in-other-languages)
- [Practical use cases](#practical-use-cases)
- [Why Piloterr?](#why-piloterr)
- [FAQ](#faq)
- [Official SDKs](#official-sdks)
- [Related scrapers](#related-scrapers)
- [Support](#support)

## How it works

1. **Create a free Piloterr account** and copy your API key from the [dashboard](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=bytbil-scraper).
2. **Send a `GET` (or `POST`) request** to `https://api.piloterr.com/v2/...` with the header `x-api-key: YOUR_API_KEY`.
3. **Receive structured JSON** — Piloterr handles rendering, proxies, retries and parsing.

```bash
export PILOTERR_API_KEY="your-api-key"
pip install requests        # Python
# TypeScript: Node.js 18+ (native fetch), run with `npx tsx file.ts`
```

> Every endpoint accepts both `GET` (query string) and `POST` (JSON body with the same fields).

## Bytbil Ad API

Read one Bytbil used-car ad from its URL, including price, mileage in km, specifications, seller, address and photos.

`GET | POST https://api.piloterr.com/v2/bytbil/ad` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | Bytbil ad URL. It ends with the ad id. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/bytbil/ad",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "https://www.bytbil.com/kronobergs-lan/personbil-a4-avant-2-0-tdi-s-tronic-standard-auto-vinterdack-7822-19598375",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type BytbilAd = {
  id?: string;
  url?: string;
  fuel?: string;
  make?: string;
  name?: string;
  year?: number;
  color?: string;
  image?: string;
  model?: string;
  price?: number;
  images?: string[];
  gearbox?: string;
  location?: string;
  body_type?: string;
  attributes?: {
    name?: string;
    value?: string;
  }[];
  drivetrain?: string;
  mileage_km?: number;
  description?: string;
  seller_name?: string;
  registration?: string;
  price_display?: string;
};

const params = new URLSearchParams({
  "query": "https://www.bytbil.com/kronobergs-lan/personbil-a4-avant-2-0-tdi-s-tronic-standard-auto-vinterdack-7822-19598375",
});

const response = await fetch(`https://api.piloterr.com/v2/bytbil/ad?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as BytbilAd;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/bytbil/ad
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "https://www.bytbil.com/kronobergs-lan/personbil-a4-avant-2-0-tdi-s-tronic-standard-auto-vinterdack-7822-19598375"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "id": "19598375",
  "url": "https://www.bytbil.com/kronobergs-lan/personbil-a4-avant-2-0-tdi-s-tronic-standard-auto-vinterdack-7822-19598375",
  "fuel": "Diesel",
  "make": "Audi",
  "name": "Audi A4 Avant 2.0 TDI S Tronic Standard Auto Vinterdäck",
  "year": 2016,
  "color": "Silver",
  "image": "https://pro.bbcdn.io/4e/4e851a8b-a52e-83cf-3dac-000063f12155?rule=legacy-largest",
  "model": "A4",
  "price": 174800,
  "images": [
    "https://pro.bbcdn.io/4e/4e851a8b-a52e-83cf-3dac-000063f12155?rule=legacy-largest",
    "https://pro.bbcdn.io/da/daffb441-6090-f899-5e15-0000cee96d0e?rule=legacy-main"
  ],
  "gearbox": "Automatisk",
  "location": "Allbogatan 51, ALVESTA",
  "body_type": "Kombi",
  "attributes": [
    {
      "name": "Märke",
      "value": "Audi"
    },
    {
      "name": "Modell",
      "value": "A4"
    }
  ],
  "drivetrain": "2WD",
  "mileage_km": 139000,
  "description": "174 800 kr, 2016, 13 900 mil, Kombi, ABS-bromsar, ACC, Airbag förare",
  "seller_name": "example",
  "registration": "NEA988",
  "price_display": "174 800 kr"
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `id` | string | Ad id. |
| `url` | string | Ad URL. |
| `fuel` | string | Fuel, in Swedish. |
| `make` | string | Make. |
| `name` | string | Ad title. |
| `year` | integer | Model year. |
| `color` | string | Colour, in Swedish. |
| `image` | string | Main photo URL. |
| `model` | string | Model. |
| `price` | integer | Price in SEK, or null. |
| `images` | string[] | Photo URLs. |
| `gearbox` | string | Gearbox, in Swedish. |
| `location` | string | Seller address. |
| `body_type` | string | Body type, in Swedish. |
| `attributes[]` | object[] | Specification rows as name and value pairs. |
| `attributes[].name` | string |  |
| `attributes[].value` | string |  |
| `drivetrain` | string | Driven wheels. |
| `mileage_km` | integer | Mileage in kilometres. |
| `description` | string | Ad summary text. |
| `seller_name` | string | Seller name. |
| `registration` | string | Registration number. |
| `price_display` | string | Price as shown on the page. |

## Bytbil Search API

List used cars on Bytbil from a keyword or a search URL, with price, year, mileage, and place.

`GET | POST https://api.piloterr.com/v2/bytbil/search` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | Keyword or a Bytbil search URL, up to 500 characters. A keyword is searched as free text; a search URL is used as given, including its page number. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/bytbil/search",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "volvo v60",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type BytbilSearch = {
  results?: {
    id?: string;
    url?: string;
    name?: string;
    year?: number;
    image?: string;
    price?: number;
    location?: string;
    attributes?: {
      name?: string;
      value?: string;
    }[];
    mileage_km?: number;
    price_display?: string;
    published_label?: string;
  }[];
  pagination?: {
    next?: string;
    page?: number;
    per_page?: number;
    total_pages?: number;
    total_results?: number;
  };
};

const params = new URLSearchParams({
  "query": "volvo v60",
});

const response = await fetch(`https://api.piloterr.com/v2/bytbil/search?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as BytbilSearch;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/bytbil/search
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "volvo v60"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "results": [
    {
      "id": "19607829",
      "url": "https://www.bytbil.com/vastra-gotalands-lan/personbil-v60-recharge-t6-350hk-awd-navi-drag-varmare-sv-6429-19607829",
      "name": "Volvo V60 Recharge T6 350HK AWD / NAVI / DRAG / VÄRMARE / S&V",
      "year": 2024,
      "image": "https://pro.bbcdn.io/3c/3c1334be-7792-89bc-9ea0-000040940e73?rule=legacy-main",
      "price": 349900,
      "location": "FRISTAD",
      "attributes": [
        {}
      ],
      "mileage_km": 45380,
      "price_display": "349 900 kr",
      "published_label": "5 timmar"
    },
    {
      "id": "19608579",
      "url": "https://www.bytbil.com/stockholms-lan/personbil-v60-d2-manuell-120hk-2016-7127-19608579",
      "name": "Volvo V60 D2 Manuell, 120hk, 2016",
      "year": 2016,
      "image": null,
      "price": null,
      "location": "NORSBORG",
      "attributes": [],
      "mileage_km": 191000,
      "price_display": null,
      "published_label": "3 timmar"
    }
  ],
  "pagination": {
    "next": "https://www.bytbil.com/bil?OnlyNew=False&OnlyWarrantyProgram=False&OnlyEnvironmentFriendly=False&OnlyFourWheelDrive=False&OnlyReducedPric…",
    "page": 1,
    "per_page": 24,
    "total_pages": 108,
    "total_results": 2592
  }
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `results[]` | object[] | Cars on this page: id, name, url, price in SEK, price_display, attributes (price without VAT when shown), year, mileage_km, location, published_label and image. |
| `results[].id` | string |  |
| `results[].url` | string |  |
| `results[].name` | string |  |
| `results[].year` | integer |  |
| `results[].image` | string |  |
| `results[].price` | integer |  |
| `results[].location` | string |  |
| `results[].attributes[]` | object[] |  |
| `results[].mileage_km` | integer |  |
| `results[].price_display` | string |  |
| `results[].published_label` | string |  |
| `pagination` | object | page, per_page (cars returned on this page), total_results, total_pages and next, the URL of the following page. |
| `pagination.next` | string |  |
| `pagination.page` | integer |  |
| `pagination.per_page` | integer |  |
| `pagination.total_pages` | integer |  |
| `pagination.total_results` | integer |  |

## Code examples in other languages

Ready-to-run examples live in the [`examples/`](examples) folder. Each one reads your key from the `PILOTERR_API_KEY` environment variable.

| Language | Ad | Search |
|---|---|---|
| cURL (Bash) | [`ad`](examples/curl/ad.sh) | [`search`](examples/curl/search.sh) |
| PHP | [`ad`](examples/php/ad.php) | [`search`](examples/php/search.php) |
| C# | [`ad`](examples/csharp/Ad.cs) | [`search`](examples/csharp/Search.cs) |
| Go | [`ad`](examples/go/ad.go) | [`search`](examples/go/search.go) |
| Java | [`ad`](examples/java/AdExample.java) | [`search`](examples/java/SearchExample.java) |
| Ruby | [`ad`](examples/ruby/ad.rb) | [`search`](examples/ruby/search.rb) |
| Node.js | [`ad`](examples/nodejs/ad.mjs) | [`search`](examples/nodejs/search.mjs) |

## Practical use cases

- **Listing monitoring** — Get alerted when new ads matching your criteria are published.
- **Price benchmarks** — Compute market prices per model, category or location.
- **Sourcing** — Find stock, vehicles, parts or equipment faster than manual browsing.
- **Market analytics** — Measure supply, turnover and pricing trends over time.
- **Data products** — Feed valuation models and dashboards with structured listings.

## Why Piloterr?

- **No infrastructure** — no proxies, headless browsers or CAPTCHA solving to run yourself.
- **Structured JSON** — stable, documented fields instead of brittle HTML selectors.
- **Pay per request** — transparent credit cost per endpoint, failed requests are retried for you.
- **One API key, hundreds of sources** — Bytbil plus many other e-commerce, search and company data endpoints in the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=bytbil-scraper).
- **Any language** — plain HTTPS + JSON, with examples for Python, TypeScript, cURL, PHP, C#, Go, Java, Ruby and Node.js.
- **Run it over a list** — [Piloterr Dataflow](https://github.com/piloterr/dataflow) calls this API for every row of a CSV or a list, once or on a schedule, and returns the results as a file, an alert or a webhook.

## FAQ

### Is it legal to scrape Bytbil?

Collecting publicly available data is generally allowed in many jurisdictions, but rules depend on your country, the data you collect and how you use it. Avoid personal data unless you have a lawful basis, respect the website's terms where they apply, and get legal advice for your specific use case. This is not legal advice.

### Do I need proxies or a headless browser?

No. Piloterr handles rendering, proxy rotation and retries on its side. You only send an HTTPS request with your `x-api-key` header and receive JSON.

### How much does a request cost?

Credits per call: `/v2/bytbil/ad` **100**, `/v2/bytbil/search` **100**. See the [Piloterr website](https://www.piloterr.com?utm_source=github&utm_medium=referral&utm_campaign=bytbil-scraper) for plans.

### What data does the Bytbil API return?

Each endpoint returns structured JSON: **Bytbil Ad** — `id`, `url`, `fuel`, `make`, `name`, `year`; **Bytbil Search** — `results[]`, `results[].id`, `results[].url`, `results[].name`, `results[].year`, `results[].image`.

### Which languages are supported?

Any language that can make an HTTP request. This README shows Python and TypeScript; the [`examples/`](examples) folder contains cURL, PHP, C#, Go, Java, Ruby and Node.js.

## Official SDKs

Use Piloterr from your own language with a typed client:

| SDK | Package | Install |
| --- | --- | --- |
| Node.js | [`@piloterr/sdk`](https://www.npmjs.com/package/@piloterr/sdk) | `npm install @piloterr/sdk` |
| Python | [`piloterr`](https://pypi.org/project/piloterr/) | `pip install piloterr` |
| Go | [`piloterr-go`](https://pkg.go.dev/github.com/piloterr/piloterr-go) | `go get github.com/piloterr/piloterr-go` |
| .NET | [`Piloterr`](https://www.nuget.org/packages/Piloterr) | `dotnet add package Piloterr` |
| Ruby | [`piloterr`](https://rubygems.org/gems/piloterr) | `gem install piloterr` |
| PHP | [`piloterr/sdk`](https://packagist.org/packages/piloterr/sdk) | `composer require piloterr/sdk` |
| Java | [`piloterr-java`](https://github.com/piloterr/piloterr-java) | build from source, see its README |
| CLI | [`@piloterr/cli`](https://www.npmjs.com/package/@piloterr/cli) | `npm install -g @piloterr/cli` |
| MCP server | [`@piloterr/mcp`](https://www.npmjs.com/package/@piloterr/mcp) | `npx -y @piloterr/mcp` |

## Related scrapers

- [Agriaffaires Scraper API](https://github.com/piloterr/agriaffaires-scraper)
- [AllKeyShop Scraper API](https://github.com/piloterr/allkeyshop-scraper)
- [Amber Scraper API](https://github.com/piloterr/amberstudent-scraper)
- [Aqar Scraper API](https://github.com/piloterr/aqar-scraper)
- [Arabam Scraper API](https://github.com/piloterr/arabam-scraper)
- [Artnet Scraper API](https://github.com/piloterr/artnet-scraper)
- [All Piloterr scrapers on GitHub](https://github.com/piloterr)

## Support

- 💬 Join the [Piloterr Discord](https://discord.gg/CFj3ph8aHU) to ask questions and share what you build.
- 📚 Browse the [API reference (OpenAPI)](https://app.piloterr.com/openapi) and the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=bytbil-scraper).
- 🔑 [Get your API key](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=bytbil-scraper).

---

<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=bytbil-scraper">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="images/logo-dark.svg">
      <img src="images/logo.svg" alt="Piloterr" height="32">
    </picture>
  </a>
  <br>
  <sub>Built by <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=bytbil-scraper">Piloterr</a> — web scraping APIs for e-commerce, search, real estate and more, one API key.</sub>
</p>

<sub>Bytbil is a trademark of its respective owner. This repository is not affiliated with or endorsed by Bytbil. Examples are released under the MIT license.</sub>
