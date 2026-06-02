#!/usr/bin/env bash
set -euo pipefail

source_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
target_dir="${1:-./deployment}"

mkdir -p "$target_dir/config" "$target_dir/knowledge"

cp "$source_dir/assistant-profile.json" "$target_dir/config/assistant-profile.json"
cp "$source_dir/model-policy.json" "$target_dir/config/model-policy.json"
cp "$source_dir/platforms.example.json" "$target_dir/config/platforms.example.json"
if [[ ! -f "$target_dir/config/platforms.json" ]]; then
  cp "$source_dir/platforms.example.json" "$target_dir/config/platforms.json"
fi
cp "$source_dir/knowledge/"*.md "$target_dir/knowledge/"
mkdir -p "$target_dir/forms"
cp "$source_dir/forms/"*.md "$target_dir/forms/" 2>/dev/null || true

cat > "$target_dir/configure-ai.sh" <<'EOF'
#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
profile="$ROOT/config/assistant-profile.json"
model_policy="$ROOT/config/model-policy.json"
platforms="$ROOT/config/platforms.json"
env_file="$ROOT/.env"

need_python() {
  if ! command -v python3 >/dev/null 2>&1; then
    echo "configure-ai: python3 is required" >&2
    exit 1
  fi
}

prompt_default() {
  local label="$1"
  local default="$2"
  local value
  read -r -p "$label [$default]: " value
  printf '%s' "${value:-$default}"
}

need_python

assistant_name="$(prompt_default "助手名称" "大管家")"
business_type="$(prompt_default "业务类型" "课程社群")"
tone="$(prompt_default "回复语气" "稳重、简洁、亲切")"
operator_name="$(prompt_default "人工负责人" "")"
operator_contact="$(prompt_default "人工联系方式" "")"
qq_enabled="$(prompt_default "启用 QQ true/false" "true")"
web_enabled="$(prompt_default "启用 Web 客户端 true/false" "true")"
voice_enabled="$(prompt_default "启用语音 true/false" "true")"
voice_engine="$(prompt_default "语音引擎 edge/indextts2/custom" "edge")"

export CFG_ASSISTANT_NAME="$assistant_name"
export CFG_BUSINESS_TYPE="$business_type"
export CFG_TONE="$tone"
export CFG_OPERATOR_NAME="$operator_name"
export CFG_OPERATOR_CONTACT="$operator_contact"
export CFG_QQ_ENABLED="$qq_enabled"
export CFG_WEB_ENABLED="$web_enabled"
export CFG_VOICE_ENABLED="$voice_enabled"
export CFG_VOICE_ENGINE="$voice_engine"

python3 - "$profile" "$model_policy" "$platforms" <<'PY'
import json
import os
import pathlib
import sys

profile_path, model_path, platforms_path = map(pathlib.Path, sys.argv[1:])
assistant_name = os.environ["CFG_ASSISTANT_NAME"]
business_type = os.environ["CFG_BUSINESS_TYPE"]
tone = os.environ["CFG_TONE"]
qq_enabled = os.environ["CFG_QQ_ENABLED"].lower() == "true"
web_enabled = os.environ["CFG_WEB_ENABLED"].lower() == "true"
voice_enabled = os.environ["CFG_VOICE_ENABLED"].lower() == "true"
voice_engine = os.environ["CFG_VOICE_ENGINE"]

profile = json.loads(profile_path.read_text(encoding="utf-8"))
profile["assistant_name"] = assistant_name
profile["business_type"] = business_type
profile["tone"] = tone
profile_path.write_text(json.dumps(profile, ensure_ascii=False, indent=2) + "\\n", encoding="utf-8")

model = json.loads(model_path.read_text(encoding="utf-8"))
model.setdefault("voice", {})
model["voice"]["enabled"] = voice_enabled
model["voice"]["engine"] = voice_engine
model_path.write_text(json.dumps(model, ensure_ascii=False, indent=2) + "\\n", encoding="utf-8")

platforms = json.loads(platforms_path.read_text(encoding="utf-8"))
platforms.setdefault("qq", {})["enabled"] = qq_enabled
platforms.setdefault("web", {})["enabled"] = web_enabled
platforms_path.write_text(json.dumps(platforms, ensure_ascii=False, indent=2) + "\\n", encoding="utf-8")
PY

if [[ -f "$env_file" ]]; then
  python3 - "$env_file" <<'PY'
import os
import pathlib
import sys

path = pathlib.Path(sys.argv[1])
values = {
    "DAGUANJIA_ASSISTANT_NAME": os.environ["CFG_ASSISTANT_NAME"],
    "DAGUANJIA_OPERATOR_NAME": os.environ["CFG_OPERATOR_NAME"],
    "DAGUANJIA_OPERATOR_CONTACT": os.environ["CFG_OPERATOR_CONTACT"],
    "DAGUANJIA_ENABLE_QQ": os.environ["CFG_QQ_ENABLED"],
    "DAGUANJIA_ENABLE_WEBCHAT": os.environ["CFG_WEB_ENABLED"],
    "DAGUANJIA_VOICE_ENABLED": os.environ["CFG_VOICE_ENABLED"],
    "DAGUANJIA_VOICE_ENGINE": os.environ["CFG_VOICE_ENGINE"],
}
lines = path.read_text(encoding="utf-8").splitlines()
seen = set()
next_lines = []
for line in lines:
    if "=" in line and not line.lstrip().startswith("#"):
        key = line.split("=", 1)[0]
        if key in values:
            next_lines.append(f"{key}={values[key]}")
            seen.add(key)
            continue
    next_lines.append(line)
for key, value in values.items():
    if key not in seen:
        next_lines.append(f"{key}={value}")
path.write_text("\\n".join(next_lines) + "\\n", encoding="utf-8")
PY
fi

echo "configure-ai: updated assistant profile, model policy, platform config, and .env"
EOF
chmod +x "$target_dir/configure-ai.sh"

echo "AI config installed into: $target_dir"
