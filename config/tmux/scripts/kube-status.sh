#!/usr/bin/env bash

# Print nothing unless the selected context has a reachable API server.
command -v kubectl >/dev/null 2>&1 || exit 0
context=$(kubectl config current-context 2>/dev/null) || exit 0
[ -n "$context" ] || exit 0

kubectl --context="$context" --request-timeout=2s get --raw=/version >/dev/null 2>&1 || exit 0
namespace=$(kubectl --context="$context" config view --minify \
    --output='jsonpath={.contexts[0].context.namespace}' 2>/dev/null) || exit 0

# Escape tmux's format marker in context/namespace names.
printf '%s:%s\n' "$context" "${namespace:-default}" | sed 's/#/##/g'
