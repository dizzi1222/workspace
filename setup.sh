#!/bin/bash

# Definir colores
ROJO=$(tput setaf 1)
VERDE=$(tput setaf 2)
AMARILLO=$(tput setaf 3)
AZUL=$(tput setaf 4)
MAGENTA=$(tput setaf 5)
CYAN=$(tput setaf 6)
BLANCO=$(tput setaf 7)
RESET=$(tput sgr0)

# Raíz absoluta del workspace. Con `./setup.sh`, "$(dirname "$0")" vale "." y los
# `cd` de abajo volvían a la carpeta actual (el último submódulo), no a la raíz.
WORKSPACE_DIR="$(cd "$(dirname "$0")" && pwd)"
cd "$WORKSPACE_DIR"

echo "${VERDE}🚀 Configurando workspace...${RESET}"
echo ""

echo "${AZUL}Paso 1: Clonando repositorios...${RESET}"
# Verificar submodules
git submodule update --init --recursive
rm -rf Librezam retro-portfolio kimu-underground portfolio-terminal-dhardi GLAZE-WM-make-windows-pretty-main-dizzi

# Recuperar cada submódulo
git submodule update --init --recursive Librezam
git submodule update --init --recursive retro-portfolio
git submodule update --init --recursive GLAZE-WM-make-windows-pretty-main-dizzi
git submodule update --init --recursive kimu-underground
git submodule update --init --recursive portfolio-terminal-dhardi
git submodule update --init --recursive PCE-Agencia
git submodule update --init --recursive portafolio-eric-godtier
git submodule update --init --recursive jscamp
git submodule update --init --recursive dhardi.dev
git submodule update --init --recursive opencode-discord-rpc
git submodule update --init --recursive codex-discord-presence
git submodule update --init --recursive MultiPresence
git submodule update --init --recursive dbtui.nvim
git submodule update --init --recursive neocursor.nvim
git submodule update --init --recursive opencode.nvim
git submodule update --init --recursive dataimpulse-mcp
git submodule update --init --recursive dhardi-laravel
git submodule update --init --recursive premid-activities
git submodule update --init --recursive dotfiles-wsl-dizzi
git submodule update --init --recursive cazar-presas
git submodule update --init --recursive appointment-os
git submodule update --init --recursive corsario
git submodule update --init --recursive arquitectura-wp-claude-demo
git submodule update --init --recursive cronica
git submodule update --init --recursive subastas-wp-demo
git submodule update --init --recursive ventas-online-wp-demo
git submodule update --init --recursive webs-leadgen-demo

echo ""
echo "${AMARILLO}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${RESET}"
echo "${ROJO}Paso 2 [TEORÍA]: BORRAR PERMANENTEMENTE los submódulos...${RESET}"
echo "${AMARILLO}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${RESET}"
echo ""
echo "${CYAN}Script completo para eliminarlos definitivamente:${RESET}"
echo "  ${MAGENTA}git submodule deinit -f Librezam${RESET}"
echo "  ${MAGENTA}git rm -f Librezam${RESET}"
echo "  ${MAGENTA}rm -rf .git/modules/Librezam${RESET}"
echo "  ${CYAN}Lo mismo con el resto...${RESET}"
echo ""

echo "${AMARILLO}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${RESET}"
echo "${ROJO}Paso 3 [TEORÍA]: Agregar un nuevo submodule...${RESET}"
echo "${AMARILLO}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${RESET}"
echo ""
echo "  ${MAGENTA}git submodule add https://el-repo-en-cuestion${RESET}"
echo ""

echo "${AMARILLO}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${RESET}"
echo "${AZUL}Paso 4: Corrigiendo el branch main...${RESET}"
echo "${AMARILLO}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${RESET}"
echo ""

cd ./Librezam/ && git checkout main
cd ../GLAZE-WM-make-windows-pretty-main-dizzi/ && git checkout main
cd ../retro-portfolio/ && git checkout master
cd ../kimu-underground/ && git checkout master
cd ../portfolio-terminal-dhardi/ && git checkout main
cd ../FCTicService.github.6c-Diego-05/ && git checkout main
cd ../REACT-Diego-Dizzi-Dashboard/ && git checkout main
cd ../Proyecto-App-MCSD/ && git checkout main
cd ../PCE-Agencia/ && git checkout main
cd ../proyeccion-astral/ && git checkout main
cd ../portafolio-eric-godtier/ && git checkout main
cd ../jscamp/ && git checkout main
cd ../dhardi.dev/ && git checkout main
cd ../opencode-discord-rpc/ && git checkout main
cd ../codex-discord-presence/ && git checkout main
cd ../MultiPresence/ && git checkout main
cd ../dbtui.nvim/ && git checkout main
cd ../neocursor.nvim/ && git checkout main
cd ../opencode.nvim/ && git checkout main
cd ../dataimpulse-mcp/ && git checkout main
cd ../premid-activities/ && git checkout main
cd ../dotfiles-wsl-dizzi/ && git checkout main
cd ../cazar-presas/ && git checkout main
cd ../appointment-os/ && git checkout main
cd ../corsario/ && git checkout main
cd ../arquitectura-wp-claude-demo/ && git checkout main
cd ../cronica/ && git checkout main
cd ../subastas-wp-demo/ && git checkout main
cd ../ventas-online-wp-demo/ && git checkout main
cd ../webs-leadgen-demo/ && git checkout main

# Volver a la raíz del workspace
cd "$WORKSPACE_DIR"

echo ""
echo "${AMARILLO}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${RESET}"
echo "${AZUL}Paso 6: Configurando pusheo simultáneo de workspace...${RESET}"
echo "${AMARILLO}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${RESET}"
echo ""

git remote set-url origin https://github.com/dizzi1222/workspace.git
git remote set-url --add --push origin https://github.com/dizzi1222/workspace.git
git remote set-url --add --push origin https://github.com/dhardi007/workspace.git
git config submodule.recurse true

echo ""
echo "${AMARILLO}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${RESET}"
echo "${CYAN}Compilando plugin opencode-discord-rpc...${RESET}"
echo "${AMARILLO}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${RESET}"
echo ""

if [ -d "opencode-discord-rpc" ]; then
  cd opencode-discord-rpc
  npm install
  npm run build
  cd ..
fi

echo ""
echo "${AMARILLO}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${RESET}"
echo "${CYAN}Instalando dependencias de dhardi-laravel (portfolio Laravel)...${RESET}"
echo ""

# Submódulo: ya viene clonado por el paso 1. Solo se preparan sus dependencias,
# porque `php artisan serve` y `npm run dev` no funcionan sin ellas.
if [ -d "dhardi-laravel" ]; then
  cd dhardi-laravel
  composer install --no-interaction --quiet
  npm install --silent

  if [ ! -f .env ]; then
    cp .env.example .env
    php artisan key:generate
  fi

  if [ ! -f database/database.sqlite ]; then
    touch database/database.sqlite
  fi

  php artisan migrate --seed --force --quiet
  cd ..
fi

echo ""
echo "${AMARILLO}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${RESET}"
echo "${CYAN}Instalando dependencias de appointment-os (Laravel for Go + PostgreSQL)...${RESET}"
echo ""

# Submódulo privado: si no hay acceso al repo, el paso 1 no lo clona y esto se salta.
# La BD (scripts/db.sh, podman) y las migraciones se dejan para el arranque manual.
if [ -d "appointment-os" ] && [ -f "appointment-os/go.mod" ]; then
  cd appointment-os
  npm install --silent
  go mod download
  if [ ! -f .env ]; then
    cp .env.example .env
    echo "  ⚠️ appointment-os: .env creado desde .env.example; genera APP_KEY con 'laravel key:generate'"
  fi
  cd "$WORKSPACE_DIR"
fi

echo ""
echo "${AMARILLO}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${RESET}"
echo "${CYAN}Instalando dependencias de corsario (Next.js + MDX)...${RESET}"
echo ""

# Submódulo privado: si no hay acceso al repo, el paso 1 no lo clona y esto se salta.
if [ -d "corsario" ] && [ -f "corsario/package.json" ]; then
  cd corsario
  npm install --silent
  cd "$WORKSPACE_DIR"
fi

echo ""
echo "${AMARILLO}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${RESET}"
echo "${CYAN}Instalando dependencias de dataimpulse-mcp (MCP proxy)...${RESET}"
echo ""

if [ -d "dataimpulse-mcp" ]; then
  cd dataimpulse-mcp
  npm install
  cd ..
fi

echo ""
echo "${AMARILLO}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${RESET}"
echo "${CYAN}Instalando premid-activities (PreMiD: Exercism, Mimo, CodeCrafters, CryptoZombies, Speedrun Ethereum) + servicio systemd...${RESET}"
echo ""

# Fork de PreMiD/Activities. El servicio premid-dev deja premid-serve.mjs (versión ligera de
# `pmd dev`) sirviendo las actividades de su ExecStart: al activar "Activity Developer" en la
# extensión se cargan solas (PreMiD lo apaga en cada arranque del navegador). El instalador es
# compartido con bazzite-install.sh.
if [ -d "premid-activities" ] && command -v systemctl >/dev/null 2>&1; then
  bash systemd/premid-dev-install.sh
fi

echo ""
echo "${AMARILLO}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${RESET}"
echo "${AZUL}Paso 5: Configurando repos independientes (ptd-talento)...${RESET}"
echo "${AMARILLO}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${RESET}"
echo ""

# Volver a la raiz del workspace
cd "$WORKSPACE_DIR"

# ptd-talento-back
if [ -d "ptd-talento-back/.git" ]; then
  cd ptd-talento-back
  git checkout dev
  git remote set-url origin https://github.com/Cincinnatus-Institute-of-Craftsmanship/ptd-talento-back.git
  git remote set-url dizzi1222 https://github.com/dizzi1222/ptd-talento-back.git 2>/dev/null ||
    git remote add dizzi1222 https://github.com/dizzi1222/ptd-talento-back.git
  cd "$OLDPWD"
else
  echo "${ROJO}⚠ ptd-talento-back no existe, clonando...${RESET}"
  gh auth switch
  git clone https://github.com/Cincinnatus-Institute-of-Craftsmanship/ptd-talento-back.git
  cd ptd-talento-back && git checkout dev
  git remote add dizzi1222 https://github.com/dizzi1222/ptd-talento-back.git
  cd ..
fi

# ptd-talento-front
if [ -d "ptd-talento-front/.git" ]; then
  cd ptd-talento-front
  git checkout dev
  git remote set-url origin https://github.com/Cincinnatus-Institute-of-Craftsmanship/ptd-talento-front.git
  git remote set-url dizzi1222 https://github.com/dizzi1222/ptd-talento-front.git 2>/dev/null ||
    git remote add dizzi1222 https://github.com/dizzi1222/ptd-talento-front.git
  cd "$OLDPWD"
else
  echo "${ROJO}⚠ ptd-talento-front no existe, clonando...${RESET}"
  git clone https://github.com/Cincinnatus-Institute-of-Craftsmanship/ptd-talento-front.git
  cd ptd-talento-front && git checkout dev
  git remote add dizzi1222 https://github.com/dizzi1222/ptd-talento-front.git
  cd ..
  gh auth switch
fi


