#!/usr/bin/env bash

set -e

cd "$(dirname "$0")/.."

# New vulnerabilities come without a change of the code, so only those that an update of the lock file within the
# cooldown fixes fail, the others are warnings.

mode="${1:-}"
directory="${2:-.}"

if [[ "$mode" != "uv" && "$mode" != "npm" ]]; then
  echo "Usage: $0 uv | npm [<directory>]" >&2
  exit 1
fi

temp_dir="$(mktemp -d)"
trap 'rm -rf "$temp_dir"' EXIT

# Prints a GitHub Actions annotation in a workflow, a plain line otherwise.
annotate() {
  if [[ -n "$GITHUB_ACTIONS" ]]; then
    echo "::$1::$2"
  elif [[ "$1" == "error" ]]; then
    echo "Error: $2" >&2
  else
    echo "Warning: $2"
  fi
}

# Prints each line of $3 as an annotation of the level $1 with the prefix $2.
annotate_lines() {
  local line

  while read -r line; do
    if [[ -n "$line" ]]; then
      annotate "$1" "$2: $line"
    fi
  done <<< "$3"
}

# Writes the JSON report of uv audit to $1, exit code 1 only means that vulnerabilities were found.
uv_audit() {
  local status=0

  env -u UV_LOCKED uv audit --preview-features audit-command,json-output --frozen --output-format json > "$1" \
    || status=$?

  if [[ "$status" -gt 1 ]]; then
    exit "$status"
  fi
}

audit_uv() {
  uv_audit "$temp_dir/current.json"

  # The upgraded lock file shows which vulnerabilities an update within the cooldown (exclude-newer) fixes, the lock
  # file itself stays unchanged.
  cp uv.lock "$temp_dir/uv.lock"
  trap 'cp "$temp_dir/uv.lock" uv.lock; rm -rf "$temp_dir"' EXIT
  env -u UV_LOCKED -u UV_FROZEN uv lock --upgrade --quiet
  uv_audit "$temp_dir/upgraded.json"
  cp "$temp_dir/uv.lock" uv.lock

  local report='"\(.dependency.name) \(.dependency.version): \(.display_id) \(.summary) (\(.link))"'
  local unfixed
  local pending
  local fixed

  unfixed="$(jq -r ".vulnerabilities[] | select(.fix_versions == []) | $report" "$temp_dir/upgraded.json")"
  pending="$(
    jq -r ".vulnerabilities[] | select(.fix_versions != [])
      | $report + \", fixed in \(.fix_versions | join(\", \"))\"" "$temp_dir/upgraded.json"
  )"
  fixed="$(
    jq -r --slurpfile upgraded "$temp_dir/upgraded.json" \
      "[\$upgraded[0].vulnerabilities[].id] as \$ids | .vulnerabilities[] | select(.id | IN(\$ids[]) | not) | $report" \
      "$temp_dir/current.json"
  )"

  annotate_lines warning "No fix available" "$unfixed"
  annotate_lines warning "Fix not within the cooldown or the version constraints" "$pending"
  annotate_lines error "Fixed by an update of uv.lock" "$fixed"

  if [[ -n "$fixed" ]]; then
    exit 1
  fi
}

# Writes the JSON report of npm audit of the directory $2 to $1.
npm_audit() {
  (cd "$2" && npm audit --omit=dev --audit-level=high --json > "$1") || true

  if jq -e '.error' "$1" > /dev/null; then
    echo "Error: $(jq -r '.error.summary' "$1")" >&2
    exit 1
  fi
}

audit_npm() {
  cd "$directory"

  npm_audit "$temp_dir/current.json" .

  # A copy with the fixes of npm audit fix within package.json and the cooldown (min-release-age of .npmrc) shows
  # which vulnerabilities an update fixes.
  mkdir "$temp_dir/upgraded"
  cp package.json package-lock.json "$temp_dir/upgraded"

  if [[ -f .npmrc ]]; then
    cp .npmrc "$temp_dir/upgraded"
  fi

  (cd "$temp_dir/upgraded" && npm audit fix --package-lock-only --ignore-scripts --no-fund > /dev/null 2>&1) || true
  npm_audit "$temp_dir/upgraded.json" "$temp_dir/upgraded"

  local high='.vulnerabilities[] | select(.severity == "high" or .severity == "critical")'
  local urls='[.via[] | objects | .url] | unique | if length > 0 then " (\(join(", ")))" else "" end'
  local report="\"\\(.name): \\(.severity)\" + ($urls)"
  local unfixed
  local major
  local pending
  local fixed

  unfixed="$(jq -r "$high | select(.fixAvailable == false) | $report" "$temp_dir/upgraded.json")"
  # A fix outside of the version ranges of package.json is often a downgrade, so it is only a warning.
  major="$(
    jq -r "$high | select(.fixAvailable | type == \"object\")
      | $report + \", only fixed by \(.fixAvailable.name) \(.fixAvailable.version)\"" "$temp_dir/upgraded.json"
  )"
  pending="$(jq -r "$high | select(.fixAvailable == true) | $report" "$temp_dir/upgraded.json")"
  fixed="$(
    jq -r --slurpfile upgraded "$temp_dir/upgraded.json" \
      "[\$upgraded[0] | $high | .name] as \$names | $high | select(.name | IN(\$names[]) | not) | $report" \
      "$temp_dir/current.json"
  )"

  annotate_lines warning "No fix available" "$unfixed"
  annotate_lines warning "No fix within package.json" "$major"
  annotate_lines warning "Fix not within the cooldown" "$pending"
  annotate_lines error "Fixed by an update of package-lock.json" "$fixed"

  if [[ -n "$fixed" ]]; then
    exit 1
  fi
}

if [[ "$mode" == "uv" ]]; then
  audit_uv
else
  audit_npm
fi
