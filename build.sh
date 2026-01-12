#!/bin/bash
set -e
set -x

if [ ! -d /tmp/build-golang/src/gitee.com/i2soft/json-iterator ]; then
    mkdir -p /tmp/build-golang/src/gitee.com/i2soft/json-iterator
    ln -s $PWD /tmp/build-golang/src/gitee.com/i2soft/json-iterator
fi
export GOPATH=/tmp/build-golang
go get -u github.com/golang/dep/cmd/dep
cd /tmp/build-golang/src/gitee.com/i2soft/json-iterator
exec $GOPATH/bin/dep ensure -update
