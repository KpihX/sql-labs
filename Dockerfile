# Dockerfile.lab — minimal: bash + procps (time) only
FROM postgres:17

RUN apt-get update && apt-get install -y --no-install-recommends \
    bash \
    procps

USER root
WORKDIR /labs

# RUN cat >> ~/.bashrc <<'EOF'
# History
# HISTFILE=/labs/.bash_history
# HISTSIZE=10000
# HISTFILESIZE=20000
# HISTCONTROL=ignoredups:erasedups
# shopt -s histappend
# PROMPT_COMMAND="history -a; history -n"

# Completion
# bind "set completion-ignore-case on"
# bind "set show-all-if-ambiguous on"
# bind "set menu-complete-display-prefix on"

# Arrow keys for history search
# bind '"\e[A": history-search-backward'
# bind '"\e[B": history-search-forward'

# Aliases
# alias pg='psql -U kpihx -d lab'
# EOF

# ENTRYPOINT ["bash"]
