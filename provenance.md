# Provenance

Generated on 2026-07-01.

## What Was Inspected

- Required Roberto lane skills: data automation and code QA.
- Discord automation skill and existing Discord read scripts.
- ORE Discord guild metadata and channel inventory.
- Sanitized Discord recent-message and historical search artifacts.
- Official ORE links channel message.
- `regolith-labs` GitHub repositories and IDLs.
- Public ORE API endpoint samples.
- Current public pages for ore.com, ore.supply, ore.fyi, Blockworks, market screeners, and community analytics links.

## Discord Handling

Raw Discord messages and attachments were not committed. Local private artifacts were kept outside this public repository during generation. Public docs include only source names, public URLs, channel coverage counts, and high-level notes like "mentioned in ORE Discord".

## Coverage Counts

| Item | Count |
| --- | --- |
| ORE guild channels inventoried | 62 |
| Text channels | 40 |
| Announcement channels | 3 |
| Forum channels | 6 |
| Recent source/link mention records kept locally | 516 |
| Historical search captures kept locally | 750 |
| Channels with source/link hits | 31 |

## Verification Notes

- ORE API endpoint shapes were sampled live on 2026-07-01.
- GitHub repo list and default branch metadata were checked with `gh`.
- Core IDL fields were parsed from local shallow clones of public `regolith-labs` repos.
- Links can be checked with `python3 scripts/check_links.py`.

## Known Gaps

- Discord search was intentionally bounded to avoid excessive requests. It was broad enough to discover the main public sources, not a full raw-message archive.
- Public API history depth is not guaranteed. For serious analytics, schedule archival pulls.
- Product-level sources such as refinORE, Smelted, Ruby, and MineMore/OREStack may have private datasets that should not be published.
