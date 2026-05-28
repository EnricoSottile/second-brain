---
title: "Search engines"
type: source
status: draft
updated: 2026-05-28
source_count: 1
source_path: "raw/Obsidian Vault/CRESCITA/CORSI/tryhackme/fundamentals/01/Search engines.md"
tags:
  - ingest-auto
related: []
---

# Search engines

## Summary

Auto-generated source note. Review and improve this summary.

## Key Points

- Shodan
- Let’s start with [Shodan](https://www.shodan.io/), a search engine for devices connected to the Internet. It allows you
- Censys
- At first glance, [Censys](https://search.censys.io/) appears similar to Shodan. However, Shodan focuses on Internet-conn
- VirusTotal

## Snippet

```text
Aside from Google and co


## Shodan

Let’s start with [Shodan](https://www.shodan.io/), a search engine for devices connected to the Internet. It allows you to search for specific types and versions of servers, networking equipment, industrial control systems, and IoT devices. You may want to see how many servers are still running Apache 2.4.1 and the distribution across countries. To find the answer, we can search for `apache 2.4.1`, which will return the list of servers with the string “apache 2.4.1” in their headers.

## Censys

At first glance, [Censys](https://search.censys.io/) appears similar to Shodan. However, Shodan focuses on Internet-connected devices and systems, such as serve
```

## Connections

- [[concepts/obsidian-as-source-stream]]

## Open Questions

- Which concepts or entities should this source update?
