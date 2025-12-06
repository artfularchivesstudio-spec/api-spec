#!/bin/bash
# 🐍 Generate Python Pydantic Models from OpenAPI Spec
# ✨ Creates type-safe models for FastAPI

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT_DIR="$(dirname "$SCRIPT_DIR")"

echo "🔮 ✨ GENERATING PYTHON MODELS AWAKENS!"
echo "📜 Source: openapi.yaml"
echo "📦 Output: generated/python-models"

# Check if Docker is available
if command -v docker &> /dev/null; then
    echo "🐳 Using Docker for generation..."
    docker run --rm \
        -v "${ROOT_DIR}:/local" \
        openapitools/openapi-generator-cli:v7.10.0 generate \
        -i /local/openapi.yaml \
        -g python-pydantic-v1 \
        -o /local/generated/python-models \
        --additional-properties=\
packageName=artful_api,\
projectName=artful-api-models,\
generateSourceCodeOnly=true
else
    # Fallback to npx
    echo "📦 Using npx for generation..."
    npx @openapitools/openapi-generator-cli generate \
        -i "${ROOT_DIR}/openapi.yaml" \
        -g python-pydantic-v1 \
        -o "${ROOT_DIR}/generated/python-models" \
        --additional-properties=\
packageName=artful_api,\
projectName=artful-api-models,\
generateSourceCodeOnly=true
fi

echo "🎉 ✨ PYTHON MODELS MASTERPIECE COMPLETE!"
echo "🐍 Install in your project:"
echo "   pip install -e ../api-spec/generated/python-models"
