# Protobuf Multi-Git Common Messages

This repository contains common, foundational protobuf message definitions that are shared across multiple services in the protobuf-multigit-poc project.

## Purpose

Common messages provide:
- **Standardized Types**: Consistent identifier and metadata formats
- **Shared Vocabularies**: Common enums and value types
- **Cross-Service Compatibility**: Ensures interoperability between services

## Repository Structure

- `proto/common/v1/` - Common message definitions
- `buf.yaml` - Buf configuration
- `buf.gen.yaml` - Code generation configuration
- `.github/workflows/` - CI/CD for publishing to central registry

## Common Messages

### Identifier (`proto/common/v1/identifier.proto`)
- Standardized identifier formats
- UUID, numeric, and string-based identifiers
- Scoped identifiers for different contexts

### Certification (`proto/common/v1/certification.proto`)
- Digital certification and verification metadata
- Authority information and trust chains
- Timestamp and validity period support

## Development Workflow

1. **Development**: Add common messages in `proto/common/v1/`
2. **Validation**: Use `buf lint` and `buf breaking` for quality checks
3. **Publishing**: CI/CD publishes to central registry when merged to main
4. **Consumption**: Other services import from central registry

## Usage by Services

Services import common messages:

```proto
import "common/v1/identifier.proto";
import "common/v1/certification.proto";
```

This ensures consistent identifier formats and certification metadata across all services.

## Versioning Strategy

- **Stable APIs**: Common messages should be very stable
- **Backwards Compatibility**: Changes must maintain compatibility
- **Careful Evolution**: Breaking changes require major version bumps
