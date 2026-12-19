# ┌───┐ ┌───┐ ┌───┐ ┌───┐ ┌───┐
# │ H │ │ E │ │ T │ │ F │ │ S │
# └───┘ └───┘ └───┘ └───┘ └───┘
# ===========================================================
# HETFS LTD. - DevTools Fish Abbreviations
# https://github.com/hetfs/archdotfiles
# ===========================================================

# ===========================================================
# Git
# ===========================================================

abbr --add g git
abbr --add gi 'git init'
abbr --add gc 'git clone'

abbr --add ga 'git add .'
abbr --add gap 'git add -p'

abbr --add gb 'git branch'
abbr --add gba 'git branch --all'
abbr --add gbd 'git branch -d'

abbr --add gco 'git checkout'
abbr --add gcob 'git checkout -b'
abbr --add gmain 'git switch main'
abbr --add gdev 'git switch develop'

abbr --add gcm 'git commit -m'
abbr --add gcs 'git commit -S -m'
abbr --add gca 'git commit --amend --no-edit'
abbr --add gcan 'git commit --amend --no-edit --no-verify'

abbr --add gundo 'git reset --soft HEAD~1'

abbr --add gd 'git diff'
abbr --add gds 'git diff --staged'
abbr --add gdt 'git difftool'
abbr --add gdc 'git difftool --cached'

abbr --add gf 'git fetch'
abbr --add gfa 'git fetch --all --prune'

abbr --add gl 'git pull'
abbr --add glr 'git pull --rebase'

abbr --add gm 'git merge'
abbr --add gmf 'git merge --ff-only'

abbr --add gp 'git push'
abbr --add gpo 'git push origin'
abbr --add gpt 'git push --tags'

abbr --add gpr 'gh pr create'
abbr --add gprv 'gh pr view --web'
abbr --add gprc 'gh pr checkout'

abbr --add gr 'git rebase -i'
abbr --add gra 'git rebase --abort'
abbr --add grc 'git rebase --continue'
abbr --add grs 'git rebase --skip'

abbr --add gs 'git status --short --branch'

abbr --add gst 'git stash'
abbr --add gsa 'git stash apply'
abbr --add gsp 'git stash pop'
abbr --add gsl 'git stash list'

abbr --add gt 'git tag'
abbr --add gta 'git tag -a'
abbr --add gtd 'git tag -d'

abbr --add gg 'git log --oneline --graph --decorate'
abbr --add ggg 'git log --oneline --graph --decorate --show-signature'
abbr --add gls 'git log --stat --oneline'

abbr --add gprev 'git show HEAD~1'
abbr --add gsha 'git rev-parse HEAD'
abbr --add gshort 'git rev-parse --short HEAD'

abbr --add gsync 'git fetch origin main && git rebase origin/main'
abbr --add gprune 'git remote prune origin'

# Destructive Git shortcuts are intentionally excluded.
# Review commands before using reset --hard, clean, force-push,
# branch deletion, or history rewriting.

# ===========================================================
# Docker and Compose
# ===========================================================

abbr --add d docker
abbr --add dc 'docker compose'

abbr --add dcb 'docker compose build'
abbr --add dcd 'docker compose down'
abbr --add dcu 'docker compose up --detach'
abbr --add dcr 'docker compose run'
abbr --add dcl 'docker compose logs'

abbr --add dps 'docker ps'
abbr --add dpsa 'docker ps --all'
abbr --add di 'docker images'
abbr --add dnet 'docker network ls'

# Destructive Docker cleanup shortcuts are intentionally excluded.

# ===========================================================
# Kubernetes
# ===========================================================

abbr --add k kubectl
abbr --add kctx kubectx
abbr --add kns kubens

abbr --add kgp 'kubectl get pods'
abbr --add kgd 'kubectl get deployments'
abbr --add kgs 'kubectl get services'

abbr --add kl 'kubectl logs --follow'
abbr --add ke 'kubectl exec --stdin --tty'
abbr --add kd 'kubectl describe'
abbr --add kr 'kubectl rollout restart'

# ===========================================================
# Python
# ===========================================================

abbr --add vn 'python3 -m venv .venv'
abbr --add psa 'source .venv/bin/activate.fish'
abbr --add pd deactivate

# ===========================================================
# Poetry
# ===========================================================

abbr --add p poetry
abbr --add pa 'poetry add'
abbr --add pad 'poetry add --group dev'
abbr --add pr 'poetry run'
abbr --add pi 'poetry install'
abbr --add psh 'poetry shell'
abbr --add pu 'poetry update'
abbr --add pb 'poetry build'
abbr --add pp 'poetry publish'

# ===========================================================
# Editors
# ===========================================================

abbr --add vi nvim
abbr --add vim nvim
abbr --add v nvim

abbr --add neogit 'nvim +Neogit'

# Neovim configuration is managed by hetfs/nvim-config.
abbr --add vimc 'nvim ~/.config/nvim/init.lua'
abbr --add nvrc 'nvim ~/.config/nvim'

# ===========================================================
# System Utilities
# ===========================================================

abbr --add cls clear
abbr --add c clear

abbr --add reload 'source ~/.config/fish/config.fish'
abbr --add src 'source ~/.config/fish/config.fish'

abbr --add path 'printf "%s\n" $PATH'

# ===========================================================
# eza
# ===========================================================

if command -q eza
    abbr --add ll 'eza --long --git'
    abbr --add la 'eza --long --all --git'
    abbr --add lt 'eza --tree --git-ignore --icons'
    abbr --add l 'eza --icons'
end
