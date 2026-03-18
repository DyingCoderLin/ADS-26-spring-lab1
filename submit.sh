#!/usr/bin/env bash
set -euo pipefail

if [ $# -lt 1 ]; then
    echo "Usage: ./submit.sh <student_id>"
    echo "Example: ./submit.sh 523030910000"
    exit 1
fi

STUDENT_ID="$1"
ZIP_NAME="lab1_${STUDENT_ID}.zip"

# Files students must submit (图库、数据加载与 Skill)
REQUIRED_FILES=(
    graph/graph_db.py
    data/load_graph_json.py
    skills/graph_query_skills.py
)

for f in "${REQUIRED_FILES[@]}"; do
    if [ ! -f "$f" ]; then
        echo "Error: required file '$f' not found."
        exit 1
    fi
done

if [ ! -f "report.md" ]; then
    echo "Warning: report.md not found. Make sure to include it before final submission."
fi

rm -f "$ZIP_NAME"

zip "$ZIP_NAME" \
    graph/graph_db.py \
    data/load_graph_json.py \
    skills/graph_query_skills.py \
    report.md \
    2>/dev/null || true

if [ -f "$ZIP_NAME" ]; then
    echo "Successfully created $ZIP_NAME"
    echo "Contents:"
    unzip -l "$ZIP_NAME"
else
    echo "Error: failed to create zip file."
    exit 1
fi
