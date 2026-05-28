---
title: "SSO scratchpad"
type: source
status: draft
updated: 2026-05-28
source_count: 1
source_path: "raw/Obsidian Vault/LAVORO/what./ASA/SSO/SSO scratchpad.md"
tags:
  - ingest-auto
related: []
---

# SSO scratchpad

## Summary

Auto-generated source note. Review and improve this summary.

## Key Points

- https://auth0.com/
- laravel passport (custom)
- using login with existing user, payload to app
- "picture": "https://s.gravatar.com/avatar/18c629091552dab9a5980e940baee4e1?s=480&r=pg&d=https%3A%2F%2Fcdn.auth0.com%2Fav
- "picture": "https://s.gravatar.com/avatar/5d8401a3b94aec22b48f788278a70192?s=480&r=pg&d=https%3A%2F%2Fcdn.auth0.com%2Fav

## Snippet

```text
look into oauth by okta
- https://auth0.com/
- laravel passport (custom)



test user for registration

	enrico+asa@what.digital
	dH;~>5zw_R;8Z;h

test user for implementation
	enrico+testuser@what.digital
	Pass1234!


using login with existing user, payload to app

```
{
  "sub": "auth0|66f2ae6713878c2ea066a3cc",
  "nickname": "enrico+testuser",
  "name": "enrico+testuser@what.digital",
  "picture": "https://s.gravatar.com/avatar/18c629091552dab9a5980e940baee4e1?s=480&r=pg&d=https%3A%2F%2Fcdn.auth0.com%2Favatars%2Fen.png",
  "updated_at": "2024-09-24T12:20:17.149Z"
}
```

new user creation on the fly
	enrico+test2@gmail.com
	Pass1234!

```
{
  "sub": "auth0|66f2aec513878c2ea066a43e",
  "ni
```

## Connections

- [[concepts/obsidian-as-source-stream]]

## Open Questions

- Which concepts or entities should this source update?
