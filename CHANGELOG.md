# Changelog

## 1.1.26

- Update the Go module lock for `github.com/cenkalti/backoff/v7` v7.1.5.
- Rebuild the Linux AMD64 and ARM64 extension archives.

## 1.1.25

- Update the Go module lock for `cloud.google.com/go/cloudsqlconn` v1.27.4.
- Rebuild the Linux AMD64 and ARM64 extension archives.

## 1.1.24

- Update the Go module lock for `cloud.google.com/go/secretmanager` v1.26.0, `github.com/cenkalti/backoff/v7` v7.1.0.
- Rebuild the Linux AMD64 and ARM64 extension archives.

## 1.1.23

- Build from MCP Toolbox v1.21.0 and preserve the reviewed connector patches and approved profiles.
- Update the Go module lock for `github.com/gabriel-vasile/mimetype` v1.4.17, `github.com/grpc-ecosystem/grpc-gateway/v2` v2.35.0, `google.golang.org/genai` v1.85.0.

## 1.1.22

- Update the reviewed Go module lock for `cloud.google.com/go/auth` v0.24.8, `cloud.google.com/go/cloudsqlconn` v1.27.3, `cloud.google.com/go/monitoring` v1.33.0, `cloud.google.com/go/sql` v0.9.0, `cloud.google.com/go/trace` v1.19.0, `golang.org/x/crypto` v0.62.0, `google.golang.org/genai` v1.83.0.
- Rebuild the Linux AMD64 and ARM64 extension archives with the pinned Go toolchain.

## 1.1.21 - 2026-12-15

- Rebuild both Linux runtime targets with Toolbox v1.20.0, Go 1.27.5, and the refreshed Go dependency lock.
- Update development PyYAML to 6.0.5.

## 1.1.20 - 2026-12-05

- Update the OpenTelemetry instrumentation and propagators and golang.org/x/crypto to v0.60.0 for both Linux runtime targets.

## 1.1.19 - 2026-12-04

- Update Toolbox to v1.19.0 and refresh OpenTelemetry, Cloud SQL Connector, GAX, and Gen AI dependencies for both Linux runtime targets.

## 1.1.18 - 2026-12-02

- Update the Toolbox enterprise certificate proxy dependency to v0.3.26 for both Linux runtime targets.

## 1.1.17 - 2026-12-01

- Update the Toolbox JWT dependency to v5.4.0 for both Linux runtime targets.

## 1.1.16 - 2026-11-30

- Update go-redis to v9.24.1 for both Linux runtime targets and retain Flow Steward's RESP reply limits.

## 1.1.15 - 2026-11-26

- Update go-redis to v9.24.0 and keep Flow Steward's RESP reply limits when clearing cached read errors.
- Update Google Cloud Auth to v0.24.5 and the Google API client to v0.317.0.
- Pin the Gorilla WebSocket fix for GHSA-w67g-5rqw-f597 in both Linux runtime targets.

## 1.1.14 - 2026-11-24

- Update the pinned Toolbox source to v1.18.0 and refresh the reviewed Linux AMD64 and ARM64 dependency locks.
- Update Cloud SQL Connector, Spanner, LZ4 and the OpenTelemetry Auto SDK in the build graph.
- Update development PyYAML to 6.0.4.

## 1.1.13 - 2026-11-21

- Refresh the reviewed Toolbox Go dependency lock and rebuild both Linux runtime targets.

## 1.1.12

- Enforce Dataset size and selected-column limits before dispatch.
- Bound native reply size, collection entries, and nesting before parsing.
- Check every resolved endpoint against the administrator network policy.
- Stage only reviewed release files without following symlinks.

## 1.1.11

- Rebuild Linux AMD64 and ARM64 native payloads with grpc-gateway v2.34.0 and its required indirect modules on the pinned Toolbox v1.17.0 and verified Go 1.27.4 baseline.
- Preserve the existing connector controls, approved profiles and dependency security fixes.

## 1.1.10

### Added

- Added a Support tab with links for reporting a problem, asking a question or requesting a feature in this extension's GitHub repository, and what to include in a report.

## 1.1.9

- Rebuild Linux AMD64 and ARM64 native payloads with google.golang.org/api v0.315.0 on the pinned Toolbox v1.17.0 and verified Go 1.27.4 baseline.
- Preserve the other selected dependency versions, connector controls and approved profiles; reject the superseded Google API module during package verification.


## 1.1.8

- Refresh Toolbox to v1.17.0 and the reviewed dependency lock; build both native targets in CI while preserving connector safety and profile restrictions.
