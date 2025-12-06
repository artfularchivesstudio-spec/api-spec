#!/bin/bash
# 🦅 Generate Swift 6+ Client from OpenAPI Spec
# ✨ Creates async/await Swift Package for iOS apps

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT_DIR="$(dirname "$SCRIPT_DIR")"

echo "🔮 ✨ GENERATING SWIFT CLIENT AWAKENS!"
echo "📜 Source: openapi.yaml"
echo "📦 Output: generated/swift-client"

# Check if Docker is available
if command -v docker &> /dev/null; then
    echo "🐳 Using Docker for generation..."
    docker run --rm \
        -v "${ROOT_DIR}:/local" \
        openapitools/openapi-generator-cli:v7.10.0 generate \
        -i /local/openapi.yaml \
        -g swift6 \
        -o /local/generated/swift-client \
        --additional-properties=\
projectName=ArtfulAPI,\
useSPMFileStructure=true,\
responseAs=AsyncAwait,\
swiftPackagePath=.,\
library=alamofire
else
    # Fallback to npx
    echo "📦 Using npx for generation..."
    npx @openapitools/openapi-generator-cli generate \
        -i "${ROOT_DIR}/openapi.yaml" \
        -g swift6 \
        -o "${ROOT_DIR}/generated/swift-client" \
        --additional-properties=\
projectName=ArtfulAPI,\
useSPMFileStructure=true,\
responseAs=AsyncAwait,\
swiftPackagePath=.,\
library=alamofire
fi

echo "🎉 ✨ SWIFT CLIENT MASTERPIECE COMPLETE!"
echo "📱 Add to your iOS project:"
echo "   .package(path: \"../api-spec/generated/swift-client\")"
