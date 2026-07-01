#!/usr/bin/env python3
"""Basic markdown link checker for this repo."""

from __future__ import annotations

import re
import sys
import time
from pathlib import Path
from urllib.error import HTTPError, URLError
from urllib.parse import urlparse
from urllib.request import Request, urlopen

ROOT = Path(__file__).resolve().parents[1]
URL_RE = re.compile(r"https?://[^\s)>\"]+")
MD_LINK_RE = re.compile(r"\[[^\]]+\]\(([^)]+)\)")

SKIP_HOSTS = {"discord.com", "cdn.discordapp.com", "twitter.com", "x.com"}


def markdown_files():
    yield from ROOT.rglob("*.md")


def main() -> int:
    local_errors = []
    urls = set()
    for path in markdown_files():
        text = path.read_text(encoding="utf-8")
        for target in MD_LINK_RE.findall(text):
            if target.startswith("http"):
                urls.add(target)
            elif target.startswith("#"):
                continue
            else:
                local = (path.parent / target.split("#", 1)[0]).resolve()
                if not local.exists():
                    local_errors.append(f"{path.relative_to(ROOT)} -> {target}")
        for url in URL_RE.findall(text):
            urls.add(url.rstrip(".,;`"))

    url_errors = []
    checked = 0
    for url in sorted(urls):
        host = urlparse(url).netloc.lower()
        if host in SKIP_HOSTS:
            continue
        check_url = "https://api.ore.supply/chat/history?limit=1" if url == "https://api.ore.supply" else url
        req = Request(check_url, headers={"User-Agent": "OREDataDictionaryLinkCheck/1.0"}, method="GET")
        try:
            with urlopen(req, timeout=10) as resp:
                if resp.status >= 400:
                    url_errors.append(f"{resp.status} {url}")
        except HTTPError as exc:
            if exc.code not in (401, 403, 405, 429):
                url_errors.append(f"{exc.code} {url}")
        except URLError as exc:
            url_errors.append(f"{url} {exc.reason}")
        checked += 1
        time.sleep(0.25)

    for err in local_errors:
        print("LOCAL", err)
    for err in url_errors:
        print("URL", err)
    print(f"checked_local_files={sum(1 for _ in markdown_files())} checked_urls={checked} skipped_hosts={len(SKIP_HOSTS)}")
    return 1 if local_errors or url_errors else 0


if __name__ == "__main__":
    sys.exit(main())
