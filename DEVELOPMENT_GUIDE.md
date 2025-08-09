# Common Messages Development Guide

This repository contains foundational protobuf message definitions that are shared across all services in the protobuf-multigit-poc project.

## ⚠️ Important Considerations

**Common messages are the foundation of inter-service communication.** Changes here affect ALL services that depend on them.

### Stability Requirements

1. **High Stability**: Common messages should be extremely stable
2. **Backwards Compatibility**: Breaking changes require coordination across ALL services
3. **Careful Evolution**: Consider the impact on every consuming service

## Message Types

### 1. Identifier (`identifier.proto`)

Standardized identifier formats used across all services:

```proto
message Identifier {
  IdentifierType type = 1;     // UUID, Numeric, String, etc.
  string value = 2;            // The actual ID value
  string scope = 3;            // Optional namespace
  IdentifierMetadata metadata = 4; // Creation time, version, etc.
}
```

**Use Cases:**
- Video IDs in media service
- User IDs across all services  
- Request tracking IDs
- Resource identification

### 2. Certification (`certification.proto`)

Verification and authority information:

```proto
message CertifiedBy {
  CertificationAuthority authority = 1;  // Who certified
  CertificationType type = 2;           // What kind of cert
  CertificationDetails details = 3;     // When, how long, etc.
  DigitalSignature signature = 4;       // Cryptographic proof
}
```

**Use Cases:**
- Timestamp accuracy certification
- Content authenticity verification
- Statistics accuracy guarantees
- API response validation

## Development Workflow

### 1. Local Development

```bash
# Make changes very carefully
vim proto/common/v1/identifier.proto

# Validate immediately
buf lint
buf breaking --against '.git#branch=main'

# Test impact on dependent services
cd ../protobuf-multigit-timestamp && buf generate
cd ../protobuf-multigit-media && buf generate
```

### 2. Impact Assessment

Before making ANY changes:

1. **List all dependent services**
2. **Assess backwards compatibility**  
3. **Plan coordinated updates if needed**
4. **Test with all consuming services**

### 3. Publishing Process

Common messages should be published BEFORE dependent services:

```bash
# 1. Publish common messages first
cd protobuf-multigit-central-registry
./scripts/publish.sh -s common -r ../protobuf-multigit-common -p proto -v v1.x.x

# 2. Update consuming services to use new common messages
# 3. Publish updated service APIs

# 4. Update UI applications to use new generated code
```

## Best Practices

### For Identifier Messages

1. **Always include metadata** when creating identifiers
2. **Use appropriate types** (UUID for global uniqueness, etc.)
3. **Include scope** for namespacing when relevant
4. **Populate creation timestamp** for auditability

```proto
// Good identifier usage
Identifier {
  type: IDENTIFIER_TYPE_UUID
  value: "550e8400-e29b-41d4-a716-446655440000"
  scope: "videos"
  metadata: {
    created_at: { seconds: 1691234567 }
    created_by: "media-service-v1.2"
    version: "1"
    display_name: "Sample Video ID"
    tags: ["content", "public"]
  }
}
```

### For Certification Messages

1. **Always include authority information**
2. **Set appropriate trust levels**
3. **Include expiration for time-sensitive certs**
4. **Provide evidence when available**

```proto
// Good certification usage
CertifiedBy {
  authority: {
    authority_id: { type: IDENTIFIER_TYPE_STRING, value: "timestamp-service" }
    name: "Internal Timestamp Service"
    type: AUTHORITY_TYPE_INTERNAL
    trust_level: TRUST_LEVEL_HIGH
  }
  type: CERTIFICATION_TYPE_AUTHENTICITY
  details: {
    issued_at: { seconds: 1691234567 }
    expires_at: { seconds: 1691321000 }
    level: "high-precision"
    standards: ["ISO-8601", "RFC-3339"]
  }
}
```

## Change Management

### Safe Changes (Backwards Compatible)
- Adding new enum values
- Adding optional fields
- Adding new message types
- Expanding documentation

### Dangerous Changes (Breaking)
- Removing fields
- Changing field types
- Removing enum values
- Changing field semantics

### Coordination Process

1. **Propose changes** via RFC document
2. **Get approval** from all service teams
3. **Create migration plan** for breaking changes
4. **Test thoroughly** with all dependencies
5. **Deploy in coordinated fashion**

## Testing Integration

Always test common message changes with all consuming services:

```bash
# Test timestamp service integration
cd ../protobuf-multigit-timestamp
buf generate
./build.sh

# Test media service integration  
cd ../protobuf-multigit-media
buf generate
./build.sh

# Test UI applications
cd ../protobuf-multigit-ui
buf generate
npm run build

cd ../protobuf-multigit-flutter
buf generate
flutter analyze
```

Remember: **Common messages are shared infrastructure.** Handle with care! 🚨
