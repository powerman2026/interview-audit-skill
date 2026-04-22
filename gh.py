#!/usr/bin/env python3
"""
GitHub API 轮询客户端 — 技术面试官辅助 Skill 专用

用法:
  python3 gh.py <github_api_url>
  python3 gh.py repos/octocat/Hello-World                        # 自动补全 api.github.com/ 前缀
  python3 gh.py users/octocat/repos
  python3 gh.py users/octocat/repos --raw                        # 原始 JSON
  python3 gh.py repos/xxx/yyy/contributors --summary              # 只输出 login + contributions

特点:
- 从同目录 tokens.json 读取多个 Personal Access Token
- 遇到 403/429/401 自动换下一个 token 重试
- 首次试匿名，失败再用 token（节省 quota）
- 不依赖第三方包（urllib 标准库）
"""
import json
import os
import random
import sys
import urllib.error
import urllib.request
from pathlib import Path

SCRIPT_DIR = Path(__file__).resolve().parent
TOKENS_FILE = SCRIPT_DIR / "tokens.json"
API_BASE = "https://api.github.com/"
TIMEOUT = 20


def load_tokens():
    if not TOKENS_FILE.exists():
        return []
    try:
        with open(TOKENS_FILE, "r", encoding="utf-8") as f:
            data = json.load(f)
        tokens = data.get("tokens", []) if isinstance(data, dict) else data
        return [t for t in tokens if isinstance(t, str) and t.startswith(("ghp_", "github_pat_"))]
    except (json.JSONDecodeError, OSError) as e:
        print(f"[WARN] failed to load tokens.json: {e}", file=sys.stderr)
        return []


def normalize_url(url):
    if url.startswith(("http://", "https://")):
        return url
    return API_BASE + url.lstrip("/")


def fetch(url, token=None):
    req = urllib.request.Request(url)
    req.add_header("Accept", "application/vnd.github+json")
    req.add_header("User-Agent", "mianshi-skill/1.0")
    if token:
        req.add_header("Authorization", f"token {token}")
    try:
        with urllib.request.urlopen(req, timeout=TIMEOUT) as resp:
            return resp.status, resp.read().decode("utf-8"), dict(resp.headers)
    except urllib.error.HTTPError as e:
        body = ""
        try:
            body = e.read().decode("utf-8")
        except Exception:
            pass
        return e.code, body, dict(e.headers or {})
    except Exception as e:
        return 0, f"{type(e).__name__}: {e}", {}


def call_with_rotation(url):
    """先匿名，失败则轮询 token。返回 (status, body)。"""
    tokens = load_tokens()

    # 1. 先试匿名
    status, body, headers = fetch(url)
    if status == 200:
        return status, body, headers, "anonymous"
    if status not in (403, 429, 401):
        return status, body, headers, "anonymous"

    # 2. 轮询 token
    random.shuffle(tokens)
    tried = 0
    for t in tokens:
        tried += 1
        status, body, headers = fetch(url, token=t)
        if status == 200:
            return status, body, headers, f"token[{tried}]"
        if status in (403, 429, 401):
            continue
        return status, body, headers, f"token[{tried}]"

    return status, body, headers, f"exhausted ({tried} tokens)"


def summarize(body, url):
    """根据 url 类型输出精简摘要。"""
    try:
        data = json.loads(body)
    except json.JSONDecodeError:
        print(body)
        return

    if "/contributors" in url:
        if isinstance(data, list):
            total = sum(c.get("contributions", 0) for c in data)
            print(f"Total contributions: {total}")
            for c in data[:20]:
                pct = (c.get("contributions", 0) / total * 100) if total else 0
                print(f"  {c['login']:30s} {c.get('contributions'):5d} ({pct:5.1f}%)")
        else:
            print(json.dumps(data, ensure_ascii=False, indent=2))
    elif "/commits" in url:
        if isinstance(data, list):
            print(f"Total commits shown: {len(data)}")
            authors = {}
            for c in data:
                a = (c.get("commit", {}).get("author", {}) or {}).get("name", "?")
                authors[a] = authors.get(a, 0) + 1
                date = (c.get("commit", {}).get("author", {}) or {}).get("date", "")[:10]
                msg = (c.get("commit", {}).get("message", "") or "").split("\n")[0][:80]
                print(f"  {a:25s} | {date} | {msg}")
            print("\n[Author distribution]")
            for a, n in sorted(authors.items(), key=lambda x: -x[1]):
                print(f"  {a:25s}: {n}")
        else:
            print(json.dumps(data, ensure_ascii=False, indent=2))
    elif "/repos" in url and "/contents" not in url and isinstance(data, list):
        print(f"Total repos: {len(data)}")
        for r in data:
            fork = "FORK" if r.get("fork") else "orig"
            print(
                f"  {r['name']:40s} [{fork}] {r.get('language') or '-':15s} "
                f"stars={r.get('stargazers_count',0):5d} "
                f"updated={r.get('updated_at','')[:10]} "
                f"| {(r.get('description') or '')[:60]}"
            )
    elif isinstance(data, dict) and data.get("id") and data.get("full_name"):
        # 单个 repo
        print(f"Repo: {data['full_name']}")
        print(f"  fork:       {data.get('fork')}")
        print(f"  owner.type: {data.get('owner',{}).get('type')}")
        print(f"  created:    {data.get('created_at','')[:10]}")
        print(f"  pushed:     {data.get('pushed_at','')[:10]}")
        print(f"  stars:      {data.get('stargazers_count')}")
        print(f"  forks:      {data.get('forks_count')}")
        print(f"  size KB:    {data.get('size')}")
        print(f"  language:   {data.get('language')}")
        print(f"  desc:       {data.get('description')}")
    elif isinstance(data, dict) and data.get("login"):
        # 单个 user
        print(f"User: {data['login']}")
        print(f"  name:       {data.get('name')}")
        print(f"  bio:        {data.get('bio')}")
        print(f"  company:    {data.get('company')}")
        print(f"  location:   {data.get('location')}")
        print(f"  email:      {data.get('email')}")
        print(f"  blog:       {data.get('blog')}")
        print(f"  public_repos: {data.get('public_repos')}")
        print(f"  followers:  {data.get('followers')}")
        print(f"  following:  {data.get('following')}")
        print(f"  created:    {data.get('created_at','')[:10]}")
    else:
        print(json.dumps(data, ensure_ascii=False, indent=2)[:3000])


def check_tokens():
    """逐个测试 tokens.json 里的 token 有效性。"""
    tokens = load_tokens()
    if not tokens:
        print("tokens.json 为空或不存在。单次面试核查用匿名模式(60 次/小时)即可。")
        print(f"如需加 token，编辑: {TOKENS_FILE}")
        return
    print(f"Total tokens: {len(tokens)}")
    valid = 0
    for i, t in enumerate(tokens):
        req = urllib.request.Request("https://api.github.com/user")
        req.add_header("Authorization", f"token {t}")
        req.add_header("User-Agent", "mianshi-skill/1.0")
        try:
            with urllib.request.urlopen(req, timeout=10) as r:
                data = json.loads(r.read())
                print(f"  ✓ Token[{i:2d}] VALID  user={data.get('login')}")
                valid += 1
        except urllib.error.HTTPError as e:
            print(f"  ✗ Token[{i:2d}] {e.code} {e.reason}")
        except Exception as e:
            print(f"  ✗ Token[{i:2d}] ERR - {e}")
    print(f"\n=== Summary: {valid} valid / {len(tokens) - valid} invalid ===")


def main():
    if len(sys.argv) < 2:
        print(__doc__)
        sys.exit(1)

    if sys.argv[1] in ("--check-tokens", "-c"):
        check_tokens()
        return

    url = normalize_url(sys.argv[1])
    mode = "summary"
    if "--raw" in sys.argv:
        mode = "raw"
    elif "--summary" in sys.argv:
        mode = "summary"

    status, body, headers, used = call_with_rotation(url)

    print(f"# HTTP {status} via {used}", file=sys.stderr)
    rl_remain = headers.get("X-RateLimit-Remaining") or headers.get("x-ratelimit-remaining")
    rl_limit = headers.get("X-RateLimit-Limit") or headers.get("x-ratelimit-limit")
    if rl_remain is not None:
        print(f"# RateLimit: {rl_remain}/{rl_limit}", file=sys.stderr)

    if status != 200:
        print(body[:500])
        sys.exit(1)

    if mode == "raw":
        print(body)
    else:
        summarize(body, url)


if __name__ == "__main__":
    main()
