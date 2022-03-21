export EDITOR=vim

# shell
alias ll="ls -lah"

# node
alias kn="killall -9 node"
if [ -d "$HOME/.nvm" ]; then
  export NVM_DIR="$HOME/.nvm"
  [ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"  # This loads nvm
  [ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"  # This loads nvm bash_completion
fi

# docker / colima
if [ -d "$HOME/.colima" ]; then
  export DOCKER_HOST="unix://$HOME/.colima/docker.sock"
fi

# golang shortcuts
alias gotest="go test './...'"

# increase node heap
export NODE_OPTIONS="--max-old-space-size=4096"

# git aliases
alias gs="git status"
alias gcom="git checkout master"
alias gcod="git checkout development"
alias gco="git checkout"
function gpull() {
  git pull --ff-only origin `git rev-parse --abbrev-ref HEAD`
}

function gpush() {
  git push origin `git rev-parse --abbrev-ref HEAD`
}

# fds stuff

## ssh
alias fonix="ssh unixscrna01.factset.com -a -x -t screen -dRR -U -O"

## lima
alias lima_us="ssh fx-devel.factset.com -a -x -t \"/home/fds/svc_lima/bin/lima_token ccasola fds | /home/fds/svc_lima/bin/morph_token fds_demo_us 406427 dev\""
alias copy_lima_us="lima_us | pbcopy"

## mash docker
function mash() {
  docker login docker.artifactory.factset.com
  docker pull docker.artifactory.factset.com/pubci/mashos:latest
  docker container run -it --rm  --privileged -u root \
   -v mash_shared:/home/host-shared/ \
   -v mash_storage:/home/mashter \
   --tmpfs /tmp \
   --tmpfs /run \
   -v /sys/fs/cgroup:/sys/fs/cgroup:ro \
   docker.artifactory.factset.com/pubci/mashos:latest
}
