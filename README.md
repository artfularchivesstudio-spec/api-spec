# 🔮 Artful Archives API Specification

> **The single source of truth for all Artful Archives APIs**

This repository contains the OpenAPI 3.1 specification that defines the unified backend API for Artful Archives. It automatically generates type-safe clients for:

- 🐍 **Python** (Pydantic models for FastAPI)
- 🦅 **Swift 6+** (async/await client for iOS/iPad apps)
- 📜 **TypeScript** (optional, for web admin)

## 📚 Quick Start

### Using the Generated Swift Client (iOS App)

```swift
import ArtfulAPI

// Configure
ArtfulAPIAPI.basePath = "https://api.artfularchives.com/api/v1"
ArtfulAPIAPI.customHeaders = ["Authorization": "Bearer \(token)"]

// Analyze artwork image
let analysis = try await AIAPI.analyzeImage(image: imageData, context: "Mom's latest painting")

// Generate blog content
let blog = try await AIAPI.generateBlogContent(
    blogGenerationRequest: BlogGenerationRequest(analysis: analysis.analysis, locale: .en)
)

// Check audio staleness
let staleness = try await PostsAPI.checkStaleness(postId: postId)
```

### Using the Generated Python Models

```python
from artful_api.models import BlogPost, Translation, AudioAsset

# Type-safe models for FastAPI
@app.get("/posts/{post_id}", response_model=BlogPost)
async def get_post(post_id: str):
    ...
```

## 📁 Repository Structure

```
api-spec/
├── openapi.yaml           # 🎯 The OpenAPI specification
├── generated/
│   ├── swift-client/      # Swift Package (auto-generated)
│   └── python-models/     # Pydantic models (auto-generated)
├── scripts/
│   ├── generate-swift.sh
│   └── generate-python.sh
└── examples/
    └── usage.md
```

## 🔄 Regenerating Clients

When you update `openapi.yaml`, clients are automatically regenerated via GitHub Actions.

To regenerate manually:

```bash
# Swift 6+ client
./scripts/generate-swift.sh

# Python models
./scripts/generate-python.sh
```

## 🌐 API Endpoints

| Endpoint | Method | Description |
|----------|--------|-------------|
| `/ai/analyze-image` | POST | Analyze artwork with GPT-4 Vision |
| `/ai/generate-blog` | POST | Generate blog content from analysis |
| `/posts` | GET | List all blog posts |
| `/posts/{id}` | GET | Get post with translations |
| `/posts/{id}/audio` | POST | Generate audio for languages |
| `/posts/{id}/staleness` | GET | Check translation/audio staleness |
| `/languages` | GET | List supported languages |

## 🔗 Related Repositories

- [`backend-python`](https://github.com/artfularchivesstudio-spec/backend-python) - Production FastAPI backend
- [`backend-swift`](https://github.com/artfularchivesstudio-spec/backend-swift) - Local Vapor development
- [`vps`](https://github.com/artfularchivesstudio-spec/vps) - VPS orchestration (Strapi + Website)

---

*✨ Part of the Artful Archives ecosystem — where art meets AI magic*
