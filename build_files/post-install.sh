#!/bin/bash

set ${SET_X:+-x} -eou pipefail
########################### UTILITY FUNCTIONS ##########################
trap '[[ $BASH_COMMAND != echo* ]] && [[ $BASH_COMMAND != log* ]] && echo "+ $BASH_COMMAND"' DEBUG
log() {
  echo "=== $* ==="
}
############################### SETTINGS ###############################
log "Update fonts"
fc-cache -f /usr/share/fonts #FIXME not sure if not a folder needs to be specified, gotta test
log "Enable systemd services"
systemctl enable sshd
systemctl enable pcscd
systemctl enable ydotool
