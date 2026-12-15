#!/bin/sh
set -eu
sh /out/scripts/install-go-toolchain.sh /out/scripts/go-toolchain-selected.json
cp -a /upstream /src
cd /src
git apply /out/scripts/patches/0000-security-baseline.patch
printf '%s\n' '175c11d2d5f9b5c74e9564ebd7e3e570cc3dc23b42c93c3486a8e29f4fec5322  go.mod' '304e13609d6306f3b904584f3399d5ce1e22d499e407212f814e055e8de4df19  go.sum' | sha256sum -c -
sha256sum go.mod go.sum > /tmp/fs-module-lock
export GOFLAGS=-mod=readonly GOTOOLCHAIN=local GOMAXPROCS=2
test "$(go version | cut -d ' ' -f 3)" = go1.27.5
git apply /out/scripts/patches/0000-approved-prebuilt-profiles.patch
git apply /out/scripts/patches/0002-flowsteward-key-value-safety.patch
# Patch only this build's private Go module cache.
export GOMODCACHE=/tmp/fs-toolbox-gomod
fs_redis_dependency=github.com/redis/go-redis/v9
test "$(go list -m -f '{{.Version}}' "$fs_redis_dependency")" = v9.24.1
go mod download "$fs_redis_dependency"
fs_redis_driver=$(go list -m -f '{{.Dir}}' "$fs_redis_dependency")
(
 cd "$fs_redis_driver"
 printf '%s\n' '8e316b1c96788294bf97a600b12223603fcf164631498995c01b7c6f511b7edb  internal/proto/reader.go' | sha256sum -c -
 chmod u+w internal/proto internal/proto/reader.go
 git apply /out/scripts/patches/0003-flowsteward-resp-budget.patch
 GOWORK=off go test -p 1 ./internal/proto -run '^TestFlowSteward' -count=1
)
cat > cmd/internal/imports.go <<'IMPORTS'
package internal
import (
	_ "github.com/googleapis/mcp-toolbox/internal/sources/redis"
	_ "github.com/googleapis/mcp-toolbox/internal/tools/redis"
)
IMPORTS
# Literal registrations: no prompts/resources or unapproved database tools.
test "$(grep -c 'internal/' cmd/internal/imports.go)" = 2
go test -p 1 ./internal/sources/redis ./internal/tools/redis/... -count=1
export SOURCE_DATE_EPOCH=1796965535
for target in linux-amd64 linux-arm64; do
 arch=${target#linux-}
 mkdir -p /out/bin/$target
 CGO_ENABLED=0 GOOS=linux GOARCH=$arch go build -p 1 -trimpath -buildvcs=false -ldflags "-s -w -buildid= -X github.com/googleapis/mcp-toolbox/cmd.buildType=flowsteward.redis-valkey -X github.com/googleapis/mcp-toolbox/cmd.commitSha=a06773c5df4df550eec0bc52e43f3d336a70c5b5" -o /out/bin/$target/toolbox .
 chmod 0755 /out/bin/$target/toolbox
 echo "[PASS] $target $(stat -c %s /out/bin/$target/toolbox) bytes"
done
sha256sum -c /tmp/fs-module-lock
