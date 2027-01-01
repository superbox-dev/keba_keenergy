#!/usr/bin/env bash

set -e

cd "$(dirname "$0")/.."

# New vulnerabilities come without a change of the code, so only those that an update of the lock file fixes fail,
# the others are warnings.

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

  # The upgraded lock file shows which vulnerabilities an update fixes, the lock file itself stays unchanged.
  cp uv.lock "$temp_dir/uv.lock"
  trap 'cp "$temp_dir/uv.lock" uv.lock; rm -rf "$temp_dir"' EXIT
  env -u UV_LOCKED -u UV_FROZEN uv lock --upgrade --quiet
  uv_audit "$temp_dir/upgraded.json"
  cp "$temp_dir/uv.lock" uv.lock

  local report='"\(.dependency.name) \(.dependency.version): \(.display_id) \(.summary) (\(.link))"'
  local unfixed
  local fixed

  unfixed="$(jq -r ".vulnerabilities[] | $report" "$temp_dir/upgraded.json")"
  fixed="$(
    jq -r --slurpfile upgraded "$temp_dir/upgraded.json" \
      "[\$upgraded[0].vulnerabilities[].id] as \$ids | .vulnerabilities[] | select(.id | IN(\$ids[]) | not) | $report" \
      "$temp_dir/current.json"
  )"

  annotate_lines warning "No fix available" "$unfixed"
  annotate_lines error "Fixed by an update of uv.lock" "$fixed"

  if [[ -n "$fixed" ]]; then
    exit 1
  fi
}

audit_npm() {
  cd "$directory"

  npm audit --omit=dev --audit-level=high --json > "$temp_dir/npm.json" || true

  if jq -e '.error' "$temp_dir/npm.json" > /dev/null; then
    echo "Error: $(jq -r '.error.summary' "$temp_dir/npm.json")" >&2
    exit 1
  fi

  # A fix outside of the version ranges of package.json is often a downgrade, so it is only a warning.
  local filter
  local unfixed
  local major
  local fixed

  filter="$(
    cat << 'JQ'
def urls: [.via[] | objects | .url] | unique | if length > 0 then " (\(join(", ")))" else "" end;
def fix: .fixAvailable | if type == "object" then "major" elif . then "lock" else "none" end;
.vulnerabilities[] | select((.severity == "high" or .severity == "critical") and fix == $kind)
| "\(.name): \(.severity)\(urls)"
  + if fix == "major" then ", only by \(.fixAvailable.name) \(.fixAvailable.version)" else "" end
JQ
  )"
  unfixed="$(jq -r --arg kind none "$filter" "$temp_dir/npm.json")"
  major="$(jq -r --arg kind major "$filter" "$temp_dir/npm.json")"
  fixed="$(jq -r --arg kind lock "$filter" "$temp_dir/npm.json")"

  annotate_lines warning "No fix available" "$unfixed"
  annotate_lines warning "No fix within package.json" "$major"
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
