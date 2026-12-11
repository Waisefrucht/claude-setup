#!/usr/bin/env bash
# Installs Claude Code skills, tools and settings. Safe to re-run; never fails the session.
HERE=$(cd "$(dirname "$0")" && pwd)
S="${CLAUDE_SKILLS_DIR:-$HOME/.claude/skills}"; T=$(mktemp -d); mkdir -p "$S"
get() { git clone -q --depth 1 "https://github.com/$1.git" "$T/$2" || echo "skip $1"; }

# --- Fremde Skills von GitHub ---
get JuliusBrussee/caveman cm
get ayghri/i-have-adhd adhd
get DietrichGebert/ponytail pt
get raccioly/markitdown-skill md
get mattpocock/skills mp
get vercel-labs/skills vs
get Ferousco-dev/anti-slop-design asd
get vercel-labs/agent-skills vas
get anthropics/financial-services fs
get himself65/finance-skills h65
get JoelLewis/finance_skills jl
get Jakeschincariol/founder-skill fo
get blader/napkin nk
get VoltAgent/awesome-design-md dm
get Graphify-Labs/graphify gf

cp -r "$T/cm/skills/caveman" "$T/adhd/skills/i-have-adhd" "$S/" 2>/dev/null
cp -r "$T"/pt/skills/ponytail* "$S/" 2>/dev/null
cp -r "$T/md/markitdown" "$T/vs/skills/find-skills" "$S/" 2>/dev/null
cp -r "$T/mp/skills/productivity/grill-me" "$T/mp/skills/productivity/grilling" "$S/" 2>/dev/null
cp -r "$T/asd/skills/anti-slop-design" "$T/vas/skills/web-design-guidelines" "$S/" 2>/dev/null
cp -r "$T"/fs/plugins/vertical-plugins/equity-research/skills/* "$S/" 2>/dev/null
cp -r "$T"/fo/skills/* "$S/" 2>/dev/null
mkdir -p "$S/napkin"; cp "$T/nk/SKILL.md" "$S/napkin/" 2>/dev/null
cp -r "$T/gf/skills/graphify" "$S/" 2>/dev/null

# himself65: earnings-preview kollidiert mit Anthropic -> yf-earnings-preview
for d in "$T"/h65/plugins/market-analysis/skills/*; do
  n=$(basename "$d"); [ "$n" = earnings-preview ] && n=yf-earnings-preview
  rm -rf "$S/$n"; cp -r "$d" "$S/$n"
done
sed -i 's/^name: earnings-preview$/name: yf-earnings-preview/' "$S/yf-earnings-preview/SKILL.md" 2>/dev/null

# Joel Lewis: Wealth + Core, mit Deutschland-Hinweis
cp -r "$T"/jl/plugins/wealth-management/skills/* "$T"/jl/plugins/core/skills/* "$S/" 2>/dev/null
N='> **Deutschland:** Bei Nutzern in Deutschland zuerst Skill `finanzen-de` laden; US-Steuer-/Rentenregeln nicht anwenden.'
for d in "$T"/jl/plugins/wealth-management/skills/*; do
  f="$S/$(basename "$d")/SKILL.md"
  awk -v t="$N" '{print} /^---$/ && ++n==2 {print ""; print t}' "$f" > "$f.n" && mv "$f.n" "$f"
done

# Design-Systeme für design-md
rm -rf "$S/design-md"; mkdir -p "$S/design-md"
cp -r "$T/dm/design-md" "$S/design-md/systems" 2>/dev/null

# --- Eigene Skills aus diesem Repo (überschreiben gleichnamige) ---
for d in "$HERE"/skills/*/; do n=$(basename "$d"); mkdir -p "$S/$n"; cp -r "$d." "$S/$n/"; done

rm -rf "$T"

# --- Tools ---
pip install -q "markitdown[all]" yfinance scipy graphifyy || echo "pip install failed"

# --- RTK (Rust Token Killer): kürzt Befehlsausgaben, Hook für Claude Code ---
RTK_VERSION=$(git ls-remote --tags --refs https://github.com/rtk-ai/rtk.git 'v*' | awk -F/ '{print $3}' | grep -E '^v[0-9]+\.[0-9]+\.[0-9]+$' | sort -V | tail -1)
if [ -n "$RTK_VERSION" ]; then
  curl -fsSL "https://raw.githubusercontent.com/rtk-ai/rtk/$RTK_VERSION/install.sh" | RTK_VERSION="$RTK_VERSION" sh || echo "rtk install failed"
  PATH="$HOME/.local/bin:$PATH" rtk init -g --auto-patch </dev/null || echo "rtk init failed"
fi

# --- Plugins (kostenlos): Playwright-Browser ---
if command -v claude >/dev/null 2>&1; then
  claude plugin marketplace add anthropics/claude-plugins-official >/dev/null 2>&1
  claude plugin install playwright@claude-plugins-official >/dev/null 2>&1 || echo "playwright plugin failed"
fi

# --- Einstellungen: Opus als Berater ---
python3 - <<'PY' || echo "settings failed"
import json, os
p = os.path.expanduser("~/.claude/settings.json")
d = json.load(open(p)) if os.path.exists(p) else {}
d["advisorModel"] = "opus"
os.makedirs(os.path.dirname(p), exist_ok=True)
json.dump(d, open(p, "w"), indent=2)
PY
true
