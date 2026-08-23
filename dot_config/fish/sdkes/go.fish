set -gx GOPROXY "https://goproxy.cn,direct"
set -gx GOPATH $HOME/WorkSpace/Development/program-party/golang
set -gx GOBIN $GOPATH/bin
fish_add_path $GOPATH/bin
