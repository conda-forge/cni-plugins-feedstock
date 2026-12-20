#!/usr/bin/env bash
set -euxo pipefail

export GOPATH="${SRC_DIR}/gopath"
export GOFLAGS="-modcacherw"

./build_linux.sh -trimpath \
    -ldflags "-X github.com/containernetworking/plugins/pkg/utils/buildversion.BuildVersion=v${PKG_VERSION}"

mkdir -p "${PREFIX}/lib/cni"
cp -av bin/* "${PREFIX}/lib/cni/"

go-licenses save ./plugins/... \
    --save_path=license-files \
    --ignore github.com/containernetworking/plugins
