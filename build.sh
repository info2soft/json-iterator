#!/bin/bash
set -e
set -x

if [ ! -d /tmp/build-golang/src/github.com/info2soft/reflect2 ]; then
    mkdir -p /tmp/build-golang/src/github.com/info2soft/reflect2
    ln -s $PWD /tmp/build-golang/src/github.com/info2soft/reflect2
fi
export GOPATH=/tmp/build-golang
go get -u github.com/golang/dep/cmd/dep
cd /tmp/build-golang/src/github.com/info2soft/reflect2
exec $GOPATH/bin/dep ensure -update
