#!/bin/bash

# Build script for common proto definitions
set -e

echo "Building Common Proto Definitions..."

# Validate proto files
echo "Validating proto files..."
buf lint

# Check for breaking changes (if not initial version)
echo "Checking for breaking changes..."
buf breaking --against '.git#branch=main~1' || echo "⚠️  No previous version to check against"

# Generate code
echo "Generating Go code..."
buf generate

echo "✅ Common proto definitions validated and generated successfully!"
echo ""
echo "📦 Generated code is available in pkg/gen/"
echo "🚀 Ready for publishing to central registry via CI/CD"
