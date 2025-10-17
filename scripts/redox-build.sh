#!/bin/bash
set -euo pipefail

# Redox build, must be inside redox/cookbook

clone=false
if [[ "${1:-}" == "-c" ]]; then
    clone=true
fi

. "$(cd "$(dirname "${BASH_SOURCE[0]}")" >/dev/null 2>&1 && pwd)/shared.sh"


setup_paths_redox() {
    _root="$(repo_root)"
    _main_repo="${_root}/ungoogled-chromium"
    _build_dir="${COOKBOOK_BUILD}"
    _dl_cache="${_build_dir}/download_cache"
    _src_dir="${_build_dir}/src"
    _out_dir="${_src_dir}/out/Default"
    setup_arch

    mkdir -p "${_dl_cache}"
}

setup_paths_redox

# clean out/ directory before build
rm -rf "${_src_dir}/out" || true

fetch_sources "$clone"
apply_patches
apply_domsub
write_gn_args
fix_tool_downloading
setup_toolchain
gn_gen
maybe_build
