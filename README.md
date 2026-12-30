<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=straitstimes-scraper"><img src="images/banner.png" alt="The Straits Times Scraper API by Piloterr – scrape The Straits Times data as JSON" width="100%"></a>
</p>

# The Straits Times Scraper API

[![Discord](https://img.shields.io/badge/Discord-Join%20the%20community-5865F2?logo=discord&logoColor=white)](https://discord.gg/CFj3ph8aHU) [![Get API key](https://img.shields.io/badge/Piloterr-Get%20a%20free%20API%20key-111827)](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=straitstimes-scraper) [![API docs](https://img.shields.io/badge/Docs-OpenAPI-0EA5E9)](https://app.piloterr.com/openapi) [![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

The **Piloterr The Straits Times Scraper API** lets you extract public data from The Straits Times as **clean, structured JSON** — no proxies, headless browsers or HTML parsing to maintain. Endpoints available in production:

- **The Straits Times Article API** — Get the headline, summary, byline, dates, section, image and text of a story from The Straits Times of Singapore, from its URL.
- **The Straits Times Search API** — List stories from The Straits Times of Singapore: front page, a section URL or a headline filter, with titles, links and pictures.

Use it for media monitoring, news aggregation, sentiment analysis, market intelligence or grounding LLM answers with fresh articles.

| Endpoint | Path | Credits | What you get |
|---|---|---|---|
| [The Straits Times Article API](#the-straits-times-article-api) | `/v2/straitstimes/article` | 100 | Get the headline, summary, byline, dates, section, image and text of a story from The Straits Times of Singapore, from its URL. |
| [The Straits Times Search API](#the-straits-times-search-api) | `/v2/straitstimes/search` | 100 | List stories from The Straits Times of Singapore |

## Table of contents

- [How it works](#how-it-works)
- [The Straits Times Article API](#the-straits-times-article-api)
- [The Straits Times Search API](#the-straits-times-search-api)
- [Code examples in other languages](#code-examples-in-other-languages)
- [Practical use cases](#practical-use-cases)
- [Why Piloterr?](#why-piloterr)
- [FAQ](#faq)
- [Official SDKs](#official-sdks)
- [Related scrapers](#related-scrapers)
- [Support](#support)

## How it works

1. **Create a free Piloterr account** and copy your API key from the [dashboard](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=straitstimes-scraper).
2. **Send a `GET` (or `POST`) request** to `https://api.piloterr.com/v2/...` with the header `x-api-key: YOUR_API_KEY`.
3. **Receive structured JSON** — Piloterr handles rendering, proxies, retries and parsing.

```bash
export PILOTERR_API_KEY="your-api-key"
pip install requests        # Python
# TypeScript: Node.js 18+ (native fetch), run with `npx tsx file.ts`
```

> Every endpoint accepts both `GET` (query string) and `POST` (JSON body with the same fields).

## The Straits Times Article API

Get the headline, summary, byline, dates, section, image and text of a story from The Straits Times of Singapore, from its URL.

`GET | POST https://api.piloterr.com/v2/straitstimes/article` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | URL of a story on straitstimes.com, or its path. The url values returned by The Straits Times Search work as they are. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/straitstimes/article",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "https://www.straitstimes.com/business/us-goods-trade-deficit-hits-a-record-on-ai-led-imports-surge",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type TheStraitsTimesArticle = {
  url?: string;
  title?: string;
  authors?: string[];
  section?: string;
  image_url?: string;
  paragraphs?: string[];
  updated_at?: string;
  description?: string;
  published_at?: string;
};

const params = new URLSearchParams({
  "query": "https://www.straitstimes.com/business/us-goods-trade-deficit-hits-a-record-on-ai-led-imports-surge",
});

const response = await fetch(`https://api.piloterr.com/v2/straitstimes/article?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as TheStraitsTimesArticle;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/straitstimes/article
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "https://www.straitstimes.com/business/us-goods-trade-deficit-hits-a-record-on-ai-led-imports-surge"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "url": "https://www.straitstimes.com/asia/se-asia/malaysias-king-moves-to-end-political-crisis-orders-status-quo-after-audience-with-anwar",
  "title": "Malaysia’s king moves to end political crisis, orders status quo after audience with Anwar",
  "authors": [
    "example"
  ],
  "section": "Asia",
  "image_url": "https://cassette.sphdigital.com.sg/image/straitstimes/b09c31a4470bd76f86d80397259f586863c9e7eed87148f12469472709e04e6b",
  "paragraphs": [
    "KUALA LUMPUR – Prime Minister Anwar Ibrahim has said that Parliament will not be dissolved until the end of term, following an audience w…",
    "Their meeting at Istana Pasir Pelangi in Johor Bahru came after a week-long political crisis stemming from the Prime Minister’s move to o…"
  ],
  "updated_at": "2026-12-28T21:36:29+08:00",
  "description": "Malaysia’s king backs status quo as Anwar says Parliament will not be dissolved until the end of term amid political crisis. Read more at…",
  "published_at": "2026-12-28T17:15:00+08:00"
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `url` | string | URL of the story that was read. |
| `title` | string | Headline of the story. |
| `authors` | string[] | Names credited on the story. |
| `section` | string | Section the story belongs to. |
| `image_url` | string | URL of the main image. |
| `paragraphs` | string[] | Body text in reading order, one string per block. |
| `updated_at` | string | Date and time of the last update, ISO 8601. |
| `description` | string | Summary published with the story. |
| `published_at` | string | Publication date and time, ISO 8601. |

## The Straits Times Search API

List stories from The Straits Times of Singapore: front page, a section URL or a headline filter, with titles, links and pictures.

`GET | POST https://api.piloterr.com/v2/straitstimes/search` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | — | Words matched against front page headlines, or the URL of a straitstimes.com page. Leave empty to list the front page. |
| `page` | number | — | Page of the list, starting at 1, with 20 stories per page. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/straitstimes/search",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "cuba",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type TheStraitsTimesSearch = {
  results?: {
    url?: string;
    title?: string;
    image_url?: string;
  }[];
  pagination?: {
    next?: unknown;
    page?: number;
    per_page?: number;
    total_pages?: number;
    total_results?: number;
  };
};

const params = new URLSearchParams({
  "query": "cuba",
});

const response = await fetch(`https://api.piloterr.com/v2/straitstimes/search?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as TheStraitsTimesSearch;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/straitstimes/search
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "cuba"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "results": [
    {
      "url": "https://www.straitstimes.com/world/united-states/strike-on-cuba-completely-successful-trump",
      "title": "US launches long-threatened attack on Cuban military targets",
      "image_url": "https://cassette.sphdigital.com.sg/image/straitstimes/b3d45dfe31234123cdd56177fbf4f4ae52ea08d33e6f750a1f1a82ab1535b6f6"
    },
    {
      "url": "https://www.straitstimes.com/asia/se-asia/malaysias-king-moves-to-end-political-crisis-orders-status-quo-after-audience-with-anwar",
      "title": "Malaysia’s king moves to end political crisis, orders status quo after audience with Anwar",
      "image_url": "https://cassette.sphdigital.com.sg/image/straitstimes/a2548aad2513575a235fd16c15c64d57016679059922b29ad98a9e7fc0fbedb8"
    }
  ],
  "pagination": {
    "next": null,
    "page": 1,
    "per_page": 20,
    "total_pages": 2,
    "total_results": 40
  }
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `results[]` | object[] | Cards of this page: title, url and, when shown, image_url. |
| `results[].url` | string |  |
| `results[].title` | string |  |
| `results[].image_url` | string |  |
| `pagination` | object | page, per_page (cards returned), total_results, total_pages and next. next is always null; ask for the following page with page. |
| `pagination.next` | null |  |
| `pagination.page` | integer |  |
| `pagination.per_page` | integer |  |
| `pagination.total_pages` | integer |  |
| `pagination.total_results` | integer |  |

## Code examples in other languages

Ready-to-run examples live in the [`examples/`](examples) folder. Each one reads your key from the `PILOTERR_API_KEY` environment variable.

| Language | Article | Search |
|---|---|---|
| cURL (Bash) | [`article`](examples/curl/article.sh) | [`search`](examples/curl/search.sh) |
| PHP | [`article`](examples/php/article.php) | [`search`](examples/php/search.php) |
| C# | [`article`](examples/csharp/Article.cs) | [`search`](examples/csharp/Search.cs) |
| Go | [`article`](examples/go/article.go) | [`search`](examples/go/search.go) |
| Java | [`article`](examples/java/ArticleExample.java) | [`search`](examples/java/SearchExample.java) |
| Ruby | [`article`](examples/ruby/article.rb) | [`search`](examples/ruby/search.rb) |
| Node.js | [`article`](examples/nodejs/article.mjs) | [`search`](examples/nodejs/search.mjs) |

## Practical use cases

- **Media monitoring** — Track mentions of your brand, competitors or topics as soon as stories are published.
- **News aggregation** — Build feeds and digests from front pages, sections and keyword searches.
- **NLP & sentiment analysis** — Run classification, entity extraction or sentiment models on clean article text.
- **Market intelligence** — Follow sector news for research, alerts and reports.
- **LLM grounding** — Feed AI agents and RAG pipelines with fresh, structured articles.

## Why Piloterr?

- **No infrastructure** — no proxies, headless browsers or CAPTCHA solving to run yourself.
- **Structured JSON** — stable, documented fields instead of brittle HTML selectors.
- **Pay per request** — transparent credit cost per endpoint, failed requests are retried for you.
- **One API key, hundreds of sources** — The Straits Times plus many other e-commerce, search and company data endpoints in the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=straitstimes-scraper).
- **Any language** — plain HTTPS + JSON, with examples for Python, TypeScript, cURL, PHP, C#, Go, Java, Ruby and Node.js.
- **Run it over a list** — [Piloterr Dataflow](https://github.com/piloterr/dataflow) calls this API for every row of a CSV or a list, once or on a schedule, and returns the results as a file, an alert or a webhook.

## FAQ

### Is it legal to scrape The Straits Times?

Collecting publicly available data is generally allowed in many jurisdictions, but rules depend on your country, the data you collect and how you use it. Avoid personal data unless you have a lawful basis, respect the website's terms where they apply, and get legal advice for your specific use case. This is not legal advice. Article text is usually protected by copyright: monitoring headlines and links is common, but republishing full articles generally requires the publisher's permission.

### Do I need proxies or a headless browser?

No. Piloterr handles rendering, proxy rotation and retries on its side. You only send an HTTPS request with your `x-api-key` header and receive JSON.

### How much does a request cost?

Credits per call: `/v2/straitstimes/article` **100**, `/v2/straitstimes/search` **100**. See the [Piloterr website](https://www.piloterr.com?utm_source=github&utm_medium=referral&utm_campaign=straitstimes-scraper) for plans.

### What data does the The Straits Times API return?

Each endpoint returns structured JSON: **The Straits Times Article** — `url`, `title`, `authors`, `section`, `image_url`, `paragraphs`; **The Straits Times Search** — `results[]`, `results[].url`, `results[].title`, `results[].image_url`, `pagination`, `pagination.next`.

### How do I paginate The Straits Times results?

Use the `page` parameter and keep requesting while the response indicates more results.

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

- [20 Minutes Scraper API](https://github.com/piloterr/20minutes-scraper)
- [ABC News Australia Scraper API](https://github.com/piloterr/abcnetau-scraper)
- [Actu-Environnement Scraper API](https://github.com/piloterr/actuenvironnement-scraper)
- [Al Jazeera Scraper API](https://github.com/piloterr/aljazeera-scraper)
- [Al-Monitor Scraper API](https://github.com/piloterr/almonitor-scraper)
- [Ars Technica Scraper API](https://github.com/piloterr/arstechnica-scraper)
- [All Piloterr scrapers on GitHub](https://github.com/piloterr)

## Support

- 💬 Join the [Piloterr Discord](https://discord.gg/CFj3ph8aHU) to ask questions and share what you build.
- 📚 Browse the [API reference (OpenAPI)](https://app.piloterr.com/openapi) and the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=straitstimes-scraper).
- 🔑 [Get your API key](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=straitstimes-scraper).

---

<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=straitstimes-scraper">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="images/logo-dark.svg">
      <img src="images/logo.svg" alt="Piloterr" height="32">
    </picture>
  </a>
  <br>
  <sub>Built by <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=straitstimes-scraper">Piloterr</a> — web scraping APIs for e-commerce, search, real estate and more, one API key.</sub>
</p>

<sub>The Straits Times is a trademark of its respective owner. This repository is not affiliated with or endorsed by The Straits Times. Examples are released under the MIT license.</sub>
