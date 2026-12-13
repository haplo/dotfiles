# Firejail profile for hermes-desktop
# Description: 
# This file is overwritten after every install/update
# Persistent local customizations
include hermes-desktop.local
# Persistent global definitions
include globals.local

noblacklist ${HOME}/.config/Hermes
noblacklist ${HOME}/.hermes

include disable-common.inc
include disable-devel.inc
include disable-exec.inc
include disable-interpreters.inc
include disable-programs.inc
include disable-write-mnt.inc
include disable-xdg.inc

mkdir ${HOME}/.config/Hermes
mkdir ${HOME}/.hermes
whitelist ${HOME}/.config/Hermes
whitelist ${HOME}/.hermes

apparmor
caps.drop all
ipc-namespace
machine-id
netfilter
no3d
nodvd
nogroups
noinput
nonewprivs
noroot
notv
nou2f
novideo
protocol unix,inet,inet6
seccomp

private-etc @network,@tls-ca,@x11

# Redirect
include electron-common.profile
