#!/usr/bin/env bash
set -Eeuo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"

command -v git >/dev/null || { echo "ERROR: Git is required."; exit 1; }
command -v node >/dev/null || { echo "ERROR: Node.js 22.12+ is required."; exit 1; }
command -v npm >/dev/null || { echo "ERROR: npm is required."; exit 1; }

NODE_MAJOR="$(node -p 'Number(process.versions.node.split(".")[0])')"
if (( NODE_MAJOR < 22 )); then
  echo "ERROR: Node.js 22+ required. Current: $(node --version)"
  exit 1
fi

mkdir -p .tools/upstream
clone_or_update() {
  local repo="$1" dir="$2"
  if [[ -d "$dir/.git" ]]; then
    echo "Updating $repo"
    git -C "$dir" pull --ff-only
  else
    echo "Cloning $repo"
    git clone --depth 1 "https://github.com/$repo.git" "$dir"
  fi
}

echo "== 1/5: Install agent skills into this Codex project =="
npx -y skills add gongnyang/reelforge
npx -y skills add omkamal/animated-diagrams-skill
npx -y skills add AgentsORG/design-engineering
npx -y skills add alchaincyf/huashu-design
npx -y skills add nutllwhy/hyperframes-motion-library
npx -y skills add tugrawork-creator/saas-motion-kit
npx -y skills add AbubakrChan/product-launch-motion
npx -y skills add heygen-com/hyperframes

echo "== 2/5: Fetch source repositories and reusable libraries =="
clone_or_update "gongnyang/reelforge" ".tools/upstream/reelforge"
clone_or_update "gkurt/tegaki" ".tools/upstream/tegaki"
clone_or_update "omkamal/animated-diagrams-skill" ".tools/upstream/animated-diagrams-skill"
clone_or_update "AgentsORG/design-engineering" ".tools/upstream/design-engineering"
clone_or_update "alchaincyf/huashu-design" ".tools/upstream/huashu-design"
clone_or_update "nutllwhy/hyperframes-motion-library" ".tools/upstream/hyperframes-motion-library"
clone_or_update "tugrawork-creator/saas-motion-kit" ".tools/upstream/saas-motion-kit"
clone_or_update "AbubakrChan/product-launch-motion" ".tools/upstream/product-launch-motion"
clone_or_update "nateherkai/hyperframes-student-kit" ".tools/upstream/hyperframes-student-kit"

echo "== 3/5: Set up HyperFrames Student Kit =="
(
  cd .tools/upstream/hyperframes-student-kit
  npm ci
  npm run setup
  npm test
)

echo "== 4/5: Install handwriting animation package =="
npm install tegaki

echo "== 5/5: Check render prerequisites =="
if command -v ffmpeg >/dev/null; then
  echo "FFmpeg: $(ffmpeg -version | head -n 1)"
else
  echo "WARNING: FFmpeg not found. Install it with: brew install ffmpeg"
fi
if command -v ffprobe >/dev/null; then
  echo "ffprobe: available"
else
  echo "WARNING: ffprobe not found; install FFmpeg."
fi

echo
echo "DONE. Upstream source checkouts are in .tools/upstream (do not edit them directly)."
echo "HyperFrames CLI check: npx hyperframes doctor"
echo "OpenAI's HyperFrames plugin README points to heygen-com/hyperframes as the canonical skill source; those skills are installed above."
