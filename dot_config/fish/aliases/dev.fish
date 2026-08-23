# =============================================================================
# 开发与构建
# =============================================================================

# ~~~ 编译构建 ~~~
alias makes='make -j (math (nproc) / 2) $argv'
alias xargsp='xargs -P (math (nproc) / 2) $argv'

# ~~~ github-cli 相关 ~~~
alias gopen='gh browse'
alias lg='lazygit'

# ~~~ Mise 配置 ~~~
if not contains ~/.local/share/mise/shims $PATH
    fish_add_path ~/.local/share/mise/shims
end
if not functions -q mise
    mise activate fish | source
end

# ~~~ Node.js 工具 ~~~
# alias ni="npm install"
# alias nid="npm install --save-dev"
# alias nig="npm install -g"
# alias ns="npm start"
# alias nt="npm test"
# alias nr="npm run"
# alias npxl="npx --no-install"

alias yi="yarn install"
alias ya="yarn add"
alias yad="yarn add --dev"
alias yr="yarn remove"
alias ys="yarn start"
alias yt="yarn test"

alias pnpi="pnpm install"
alias pnpa="pnpm add"
alias pnpad="pnpm add -D"
alias pnps="pnpm start"
alias pnpt="pnpm test"

# ~~~ Go 工具 ~~~
alias gob="go build"
alias gor="go run"
alias got="go test"
alias gom="go mod"
alias gotidy="go mod tidy"
alias goi="go install"

# ~~~ Rust 工具 ~~~
alias cb="cargo build"
alias cr="cargo run"
alias ct="cargo test"
alias cc="cargo check"
alias ccl="cargo clean"
alias cu="cargo update"

# ~~~ Java/Maven ~~~
alias mvnc="mvn clean"
alias mvni="mvn install"
alias mvnp="mvn package"
alias mvnt="mvn test"
alias mvnci="mvn clean install"

# ~~~ Python 工具 ~~~
alias pipi="pip install"
alias pipid="pip install -e ."
alias pipr="pip uninstall"
alias pipl="pip list"
alias pipu="pip install --upgrade pip"
alias ruff_auto='ruff check --fix --exit-zero . && ruff format .'
alias pip_tsinghua_mirror='python3 -m pip install -i https://mirrors.tuna.tsinghua.edu.cn/pypi/web/simple'
alias uv_resync='rm -rf .venv uv.lock && bass uv pip sync --allow-empty-requirements <(cat /dev/null) && uv sync --upgrade'

# alias pyserver="python -m http.server 8000"
# alias pyv="python -m venv"

# ~~~ 数据库工具 ~~~
alias mongo-local="mongosh mongodb://localhost:27017"
alias redis-cli="redis-cli -h localhost"
alias mysql-local="mysql -u root -p"
alias pg-local="psql -U postgres"
