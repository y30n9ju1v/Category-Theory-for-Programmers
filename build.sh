#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
INPUT_FILE="${ROOT_DIR}/index.adoc"
THEME_FILE="${ROOT_DIR}/theme/korean-pdf-theme.yml"
MATH_EXT="${ROOT_DIR}/scripts/pdf-math-extension.rb"

# Assemble font search path (macOS user + system + supplemental + asciidoctor-pdf bundled)
FONTS_DIRS=""
for d in \
  "${HOME}/Library/Fonts" \
  "/Library/Fonts" \
  "/System/Library/Fonts" \
  "/System/Library/Fonts/Supplemental" \
  "/usr/share/fonts" \
  "/usr/local/share/fonts"
do
  if [ -d "$d" ]; then
    FONTS_DIRS="${FONTS_DIRS:+${FONTS_DIRS};}${d}"
  fi
done
FONTS_DIRS="${FONTS_DIRS:+${FONTS_DIRS};}GEM_FONTS_DIR"

run_checked() {
  local label="$1"
  shift
  local log_file
  log_file="$(mktemp)"

  echo "==> ${label}"
  set +e
  "$@" 2>"${log_file}"
  local rc=$?
  set -e

  if [ -s "${log_file}" ]; then
    cat "${log_file}" >&2
  fi

  local failed=0
  if [ "${rc}" -ne 0 ]; then
    echo "FAIL: ${label} exited with code ${rc}" >&2
    failed=1
  fi
  if grep -qE '(^| )ERROR:' "${log_file}"; then
    echo "FAIL: ${label} logged one or more ERROR messages" >&2
    failed=1
  fi

  rm -f "${log_file}"
  if [ "${failed}" -ne 0 ]; then
    exit 1
  fi
}

build_html() {
  local out="${1:-${ROOT_DIR}/index.html}"
  run_checked "Building HTML -> ${out}" \
    asciidoctor \
      -o "${out}" \
      "${INPUT_FILE}"
}

build_pdf() {
  local out="${1:-${ROOT_DIR}/book.pdf}"
  run_checked "Building PDF -> ${out}" \
    asciidoctor-pdf \
      -r "${MATH_EXT}" \
      -a "pdf-theme=${THEME_FILE}" \
      -a "pdf-fontsdir=${FONTS_DIRS}" \
      -o "${out}" \
      "${INPUT_FILE}"
}

usage() {
  cat <<EOF
Usage: ./build.sh [all|html|pdf] [output_path]

Commands:
  all          Build both HTML (index.html) and PDF (book.pdf) [default]
  html [out]   Build HTML (default: index.html)
  pdf  [out]   Build PDF  (default: book.pdf)
EOF
}

cmd="${1:-all}"
case "${cmd}" in
  all)
    build_html "${ROOT_DIR}/index.html"
    build_pdf "${ROOT_DIR}/book.pdf"
    ;;
  html)
    build_html "${2:-${ROOT_DIR}/index.html}"
    ;;
  pdf)
    build_pdf "${2:-${ROOT_DIR}/book.pdf}"
    ;;
  -h|--help|help)
    usage
    ;;
  *)
    echo "Unknown command: ${cmd}" >&2
    usage >&2
    exit 2
    ;;
esac
