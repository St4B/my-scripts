#!/usr/bin/env bash

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TARGET_DIR="$HOME/bin"
SHELL_RC="$HOME/.zshrc"

# Ensure ~/bin exists and is in PATH
mkdir -p "$TARGET_DIR"
if ! grep -qF "$TARGET_DIR" "$SHELL_RC" 2>/dev/null; then
    echo "" >> "$SHELL_RC"
    echo "# my-scripts" >> "$SHELL_RC"
    echo "export PATH=\"$TARGET_DIR:\$PATH\"" >> "$SHELL_RC"
    echo "Added $TARGET_DIR to PATH in $SHELL_RC"
fi

# Collect scripts (exclude install.sh itself)
scripts=()
for file in "$SCRIPT_DIR"/*; do
    name="$(basename "$file")"
    [[ "$name" == "install.sh" ]] && continue
    [[ -f "$file" ]] || continue
    [[ "$name" == *.* ]] && continue
    scripts+=("$name")
done

if [[ ${#scripts[@]} -eq 0 ]]; then
    echo "No scripts found in $SCRIPT_DIR."
    exit 0
fi

echo ""
echo "Available scripts:"
for i in "${!scripts[@]}"; do
    dst="$TARGET_DIR/${scripts[$i]}"
    if [[ -L "$dst" ]]; then
        echo "  [$((i+1))] ${scripts[$i]}  (already installed)"
    else
        echo "  [$((i+1))] ${scripts[$i]}"
    fi
done
echo ""

selected=()
if [[ $# -gt 0 ]]; then
    input="$*"
else
    read -rp "Which to install? (names or numbers, 'a' for all, 'q' to quit): " input
fi

[[ "$input" == "q" ]] && exit 0

if [[ "$input" == "a" ]]; then
    selected=("${scripts[@]}")
else
    for token in $input; do
        if [[ "$token" =~ ^[0-9]+$ ]]; then
            idx=$((token - 1))
            if [[ $idx -ge 0 && $idx -lt ${#scripts[@]} ]]; then
                selected+=("${scripts[$idx]}")
            else
                echo "Skipping invalid number: $token"
            fi
        else
            if [[ " ${scripts[*]} " == *" $token "* ]]; then
                selected+=("$token")
            else
                echo "Skipping unknown script: $token"
            fi
        fi
    done
fi

if [[ ${#selected[@]} -eq 0 ]]; then
    echo "Nothing selected."
    exit 0
fi

echo ""
for name in "${selected[@]}"; do
    src="$SCRIPT_DIR/$name"
    dst="$TARGET_DIR/$name"
    chmod +x "$src"
    ln -sf "$src" "$dst"
    echo "Installed: $name → $dst"
done

echo ""
echo "Done. Run: source $SHELL_RC"
