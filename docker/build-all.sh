#!/usr/bin/env bash
# Build all custom MCP tool server Docker images.
# Discovers folders automatically — each subfolder with a Dockerfile gets built as blocky-bits/mcp-<name>.
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

for dir in "${SCRIPT_DIR}"/*/; do
    [ -f "${dir}/Dockerfile" ] || continue
    name="$(basename "${dir}")"
    tag="blocky-bits/mcp-${name}"
    echo "=== Building ${tag} from ${name}/ ==="
    docker build -t "${tag}" "${dir}"
    echo ""
done

echo "All images built successfully."
docker images --filter "reference=blocky-bits/mcp-*" --format "table {{.Repository}}\t{{.Tag}}\t{{.Size}}"
