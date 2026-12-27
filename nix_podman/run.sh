#!/bin/sh
cd "$('dirname' -- "${0}")"

exec 'podman' 'run'                   \
    '-it' '--rm'                      \
    '-v' "$(realpath .):/work"        \
    'docker.io/nixos/nix:latest'      \
;

exit '0'
