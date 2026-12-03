
#!/bin/sh

set -eu

MODE="${OPENCODE_MODE:-shell}"

case "$MODE" in

    shell)
        echo "Starting development shell..."
        if [ "$#" -gt 0 ]; then
            exec "$@"
        fi
        exec zsh -l
        ;;

    tui)
        if ! command -v opencode >/dev/null 2>&1; then
            echo "ERROR: OpenCode has not been installed."
            exit 127
        fi

        exec opencode "$@"
        ;;

    serve)
        if ! command -v opencode >/dev/null 2>&1; then
            echo "ERROR: OpenCode has not been installed."
            exit 127
        fi

        exec opencode serve \
            --hostname "${OPENCODE_HOST:-0.0.0.0}" \
            --port "${OPENCODE_PORT:-4096}" \
            "$@"
        ;;

    *)
        echo "Unknown OPENCODE_MODE: $MODE"
        echo "Available modes: shell, tui, serve"
        exit 1
        ;;
esac
