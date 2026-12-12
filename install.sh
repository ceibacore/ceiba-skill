#!/usr/bin/env bash
set -euo pipefail

usage() {
    echo "Uso: bash install.sh [auto|codex|copilot|claude|gemini|kimi|all] [--project RUTA]"
}

source_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/decision-orchestrator"
client=${1:-auto}
if (( $# )); then shift; fi
root=${HOME:?}
if [[ $client == --help ]]; then usage; exit 0; fi
if (( $# )); then
    if [[ $# != 2 || $1 != --project || ! -d $2 ]]; then usage >&2; exit 2; fi
    root=$(cd "$2" && pwd)
fi

shared=false
claude=false
case "$client" in
    auto)
        for name in codex copilot gemini kimi; do
            if command -v "$name" >/dev/null; then shared=true; fi
        done
        if command -v claude >/dev/null; then claude=true; fi
        if ! $shared && ! $claude; then
            echo "Sin clientes detectados en PATH. Indica un cliente o usa all." >&2
            exit 1
        fi ;;
    codex|copilot|gemini|kimi) shared=true ;;
    claude) claude=true ;;
    all) shared=true; claude=true ;;
    *) usage >&2; exit 2 ;;
esac

for file in SKILL.md references/{protocol,evaluation}.md assets/{system-context,development-rules,task-docs,decision-ledger}.template.md; do
    [[ -s "$source_dir/$file" ]] || { echo "Falta $file" >&2; exit 1; }
done

targets=()
if $shared; then targets+=("$root/.agents/skills/decision-orchestrator"); fi
if $claude; then targets+=("$root/.claude/skills/decision-orchestrator"); fi

for target in "${targets[@]}"; do
    if [[ -L $target ]] || { [[ -e $target ]] && ! diff -qr "$source_dir" "$target" >/dev/null; }; then
        echo "Destino existente o modificado. Revisa antes de reemplazar: $target" >&2
        exit 1
    fi
done

for target in "${targets[@]}"; do
    if [[ -d $target ]]; then
        echo "Ya instalada en $target"
        continue
    fi
    mkdir -p "$(dirname "$target")"
    mkdir "$target"
    cp -R "$source_dir/assets" "$source_dir/references" "$target/"
    cp "$source_dir/SKILL.md" "$target/"
    echo "Instalada en $target"
done
