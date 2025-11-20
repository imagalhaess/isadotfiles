# Análise Completa do Sistema e Criação de Dotfiles

## Contexto
Sou desenvolvedora backend (Python/Django) e acabei de criar este repositório de dotfiles. Preciso que você faça uma análise COMPLETA do meu sistema Linux e crie uma estrutura de configuração reproduzível.

## Fase 1: ANÁLISE COMPLETA DO SISTEMA

Por favor, execute uma análise detalhada e me mostre um relatório com:

### 1. Sistema Operacional e Hardware
```bash
# Informações do sistema
uname -a
lsb_release -a
cat /etc/os-release
hostnamectl

# Hardware
lscpu | grep -E 'Model name|Socket|Core|Thread'
free -h
df -h
lspci | grep -i vga
```

### 2. VSCode - Extensões e Configurações
```bash
# Listar todas extensões
code --list-extensions --show-versions

# Localizar e ler configurações
cat ~/.config/Code/User/settings.json
cat ~/.config/Code/User/keybindings.json

# Listar snippets personalizados
ls -la ~/.config/Code/User/snippets/

# Verificar temas instalados
code --list-extensions | grep -i theme
```

### 3. Linguagens de Programação Instaladas
```bash
# Python
python3 --version
python --version 2>/dev/null || echo "Python 2 não instalado"
pip3 --version
pip list --format=freeze
which python3
which pip3

# Python tools
poetry --version 2>/dev/null || echo "Poetry não instalado"
pipenv --version 2>/dev/null || echo "Pipenv não instalado"
pyenv --version 2>/dev/null || echo "Pyenv não instalado"

# Node.js
node --version 2>/dev/null || echo "Node não instalado"
npm --version 2>/dev/null || echo "npm não instalado"
yarn --version 2>/dev/null || echo "Yarn não instalado"
pnpm --version 2>/dev/null || echo "pnpm não instalado"
nvm --version 2>/dev/null || echo "nvm não instalado"

# Outros
go version 2>/dev/null || echo "Go não instalado"
rustc --version 2>/dev/null || echo "Rust não instalado"
java -version 2>&1 | head -n 1 || echo "Java não instalado"
```

### 4. Ferramentas de Desenvolvimento
```bash
# Git
git --version
git config --list --global

# Docker
docker --version 2>/dev/null || echo "Docker não instalado"
docker-compose --version 2>/dev/null || echo "Docker Compose não instalado"
docker compose version 2>/dev/null || echo "Docker Compose V2 não instalado"
docker ps -a 2>/dev/null | head -n 5 || echo "Docker não rodando"
docker images 2>/dev/null | head -n 5 || echo "Sem imagens Docker"

# Kubernetes (se houver)
kubectl version --client 2>/dev/null || echo "kubectl não instalado"
minikube version 2>/dev/null || echo "Minikube não instalado"

# Databases
psql --version 2>/dev/null || echo "PostgreSQL client não instalado"
mysql --version 2>/dev/null || echo "MySQL client não instalado"
mongod --version 2>/dev/null || echo "MongoDB não instalado"
redis-cli --version 2>/dev/null || echo "Redis não instalado"
```

### 5. Aplicações GUI Instaladas
```bash
# Listar aplicações instaladas via diferentes gerenciadores
dpkg -l | grep -E 'postman|insomnia|dbeaver|discord|slack|spotify|chrome|firefox|obs|gimp|vlc|code|vscode'

# Snap
snap list 2>/dev/null || echo "Snap não disponível"

# Flatpak
flatpak list 2>/dev/null || echo "Flatpak não disponível"

# AppImage (localizar)
find ~ -name "*.AppImage" -type f 2>/dev/null

# Verificar aplicações específicas
which postman
which discord
which dbeaver
which chrome
which google-chrome
which firefox
which obs
which gimp
```

### 6. CLI Tools e Utilitários
```bash
# Ferramentas de rede
curl --version | head -n 1
wget --version | head -n 1

# VPN
nordvpn --version 2>/dev/null || echo "NordVPN não instalado"
openvpn --version 2>/dev/null | head -n 1 || echo "OpenVPN não instalado"

# Claude Code
claude-code --version 2>/dev/null || echo "Claude Code não instalado"

# GitHub CLI
gh --version 2>/dev/null || echo "GitHub CLI não instalado"

# Outras CLIs úteis
jq --version 2>/dev/null || echo "jq não instalado"
htop --version 2>/dev/null || echo "htop não instalado"
tmux -V 2>/dev/null || echo "tmux não instalado"
tree --version 2>/dev/null || echo "tree não instalado"
fzf --version 2>/dev/null || echo "fzf não instalado"
ripgrep --version 2>/dev/null || echo "ripgrep não instalado"
bat --version 2>/dev/null || echo "bat não instalado"
```

### 7. Shell e Terminal
```bash
# Shell atual
echo $SHELL
$SHELL --version

# Zsh (se instalado)
zsh --version 2>/dev/null || echo "Zsh não instalado"
cat ~/.zshrc 2>/dev/null | head -n 50 || echo "Sem .zshrc"

# Bash
bash --version | head -n 1
cat ~/.bashrc | head -n 50
cat ~/.bash_aliases 2>/dev/null || echo "Sem .bash_aliases"

# Starship / Powerlevel10k
starship --version 2>/dev/null || echo "Starship não instalado"
cat ~/.config/starship.toml 2>/dev/null || echo "Sem config Starship"

# Oh My Zsh
ls -la ~/.oh-my-zsh 2>/dev/null || echo "Oh My Zsh não instalado"
```

### 8. Pacotes NPM Globais
```bash
npm list -g --depth=0 2>/dev/null || echo "npm não disponível"
```

### 9. Pacotes Python Globais
```bash
pip3 list --format=columns 2>/dev/null | head -n 30
```

### 10. Serviços e Daemons
```bash
# Systemd services ativos
systemctl list-units --type=service --state=running | grep -E 'docker|postgresql|mysql|mongodb|redis|nginx|apache'

# Verificar portas em uso
sudo ss -tulpn | grep LISTEN 2>/dev/null || ss -tulpn | grep LISTEN
```

### 11. Fontes Instaladas (para terminal)
```bash
# Fontes Nerd Fonts
fc-list | grep -i 'nerd\|fira\|jetbrains\|source\|hack' | cut -d: -f2 | sort -u

# Todas as fontes
fc-list | wc -l
```

### 12. Variáveis de Ambiente Importantes
```bash
# Sem expor senhas
echo "PATH: $PATH"
echo "EDITOR: $EDITOR"
echo "SHELL: $SHELL"
echo "LANG: $LANG"
echo "HOME: $HOME"
printenv | grep -E 'PYTHON|NODE|JAVA|GO|RUST|DOCKER|DATABASE' | grep -v -E 'PASSWORD|SECRET|TOKEN|KEY'
```

### 13. SSH Keys e Configs
```bash
ls -la ~/.ssh/
cat ~/.ssh/config 2>/dev/null || echo "Sem SSH config"
# NÃO mostrar as chaves privadas, apenas listar
```

### 14. Drivers e NVIDIA (para RTX 4050)
```bash
nvidia-smi 2>/dev/null || echo "Drivers NVIDIA não detectados"
lsmod | grep nvidia
```

---

## Fase 2: CRIAR ESTRUTURA DO REPOSITÓRIO

Baseado na análise acima, crie a seguinte estrutura NO DIRETÓRIO ATUAL:
```
.
├── README.md                       # Documentação principal com quickstart
├── ANALYSIS.md                     # Relatório completo da análise do sistema
├── install.sh                      # Script de instalação Linux
├── install.ps1                     # Script de instalação Windows (para o outro note)
├── Makefile                        # Comandos convenientes
├── .clignore                       # Ignorar para Claude Code
├── .gitignore                      # Ignorar para Git
│
├── vscode/
│   ├── README.md                   # Documentação das configs VSCode
│   ├── extensions.txt              # Lista de extensões
│   ├── settings.json               # Configurações
│   ├── keybindings.json            # Atalhos
│   ├── snippets/                   # Snippets personalizados
│   │   ├── python.json
│   │   ├── javascript.json
│   │   └── markdown.json
│   └── install-extensions.sh      # Script para instalar extensões
│
├── shell/
│   ├── README.md
│   ├── .bashrc                     # Bash config
│   ├── .zshrc                      # Zsh config (se usar)
│   ├── .bash_aliases               # Aliases
│   ├── .bash_profile
│   ├── .profile
│   ├── starship.toml               # Prompt config (se usar)
│   └── aliases/                    # Aliases organizados por categoria
│       ├── git.sh
│       ├── docker.sh
│       ├── django.sh
│       └── navigation.sh
│
├── git/
│   ├── README.md
│   ├── .gitconfig                  # Git config global
│   ├── .gitignore_global           # Gitignore global
│   ├── .gitmessage                 # Template de commit
│   └── hooks/                      # Git hooks úteis
│       └── pre-commit
│
├── python/
│   ├── README.md
│   ├── requirements.txt            # Pacotes Python globais
│   ├── .pylintrc                   # Pylint config
│   ├── .flake8                     # Flake8 config
│   ├── pyproject.toml              # Poetry/Ruff config
│   ├── .isort.cfg                  # isort config
│   └── setup.cfg                   # Setup tools config
│
├── node/
│   ├── README.md
│   ├── global-packages.txt         # Pacotes NPM globais
│   ├── .npmrc                      # NPM config
│   └── .yarnrc                     # Yarn config
│
├── docker/
│   ├── README.md
│   ├── docker-compose-examples/   # Templates úteis
│   │   ├── postgres.yml
│   │   ├── mysql.yml
│   │   ├── redis.yml
│   │   └── django-full.yml
│   └── .dockerignore               # Dockerignore padrão
│
├── apps/
│   ├── README.md                   # Como instalar cada app
│   ├── postman/                    # Configs Postman (se exportáveis)
│   ├── dbeaver/                    # Configs DBeaver
│   ├── discord/                    # Notas sobre Discord
│   └── installation-list.txt       # Lista de apps para instalar
│
├── fonts/
│   ├── README.md
│   └── install-fonts.sh            # Script para instalar fontes
│
├── terminal/
│   ├── README.md
│   └── themes/                     # Temas de terminal
│
├── scripts/
│   ├── README.md
│   ├── backup.sh                   # Backup das configs
│   ├── restore.sh                  # Restaurar configs
│   ├── verify.sh                   # Verificar instalação
│   ├── update.sh                   # Atualizar sistema
│   ├── install-nvidia.sh           # Instalar drivers NVIDIA
│   └── system-info.sh              # Mostrar info do sistema
│
├── ssh/
│   ├── README.md
│   ├── config.example              # SSH config (sem chaves privadas)
│   └── generate-keys.sh            # Script para gerar chaves
│
└── docs/
    ├── SETUP.md                    # Setup passo a passo
    ├── TOOLS.md                    # Lista de ferramentas e porquê
    ├── TROUBLESHOOTING.md          # Problemas comuns
    ├── CUSTOMIZATION.md            # Como customizar
    └── WORKFLOWS.md                # Workflows de desenvolvimento
```

---

## Fase 3: REQUISITOS ESPECÍFICOS

### Script install.sh deve:
1. Detectar distribuição Linux (Ubuntu/Debian/Arch/etc)
2. Atualizar sistema
3. Instalar programas essenciais:
   - VSCode
   - Docker & Docker Compose
   - Postman (ou Insomnia)
   - DBeaver
   - Discord
   - Chrome/Firefox
   - Git
   - Python 3.11+ com pip
   - Node.js LTS via NVM
   - Zsh + Oh My Zsh (opcional)
   - Fontes Nerd Fonts
   - Claude Code CLI
   - GitHub CLI
   - Drivers NVIDIA (RTX 4050)
   - NordVPN
4. Criar symlinks para dotfiles
5. Instalar extensões VSCode
6. Configurar Git
7. Gerar SSH keys (opcionalmente)
8. Instalar pacotes Python/Node globais
9. Ter modo --dry-run para preview
10. Ter modo --minimal para instalação básica
11. Fazer backup antes de sobrescrever
12. Validar instalação no final

### Script install.ps1 (Windows) deve:
1. Verificar se está rodando como Administrador
2. Instalar Winget (se não tiver)
3. Instalar Chocolatey (opcional)
4. Instalar WSL2
5. Instalar programas essenciais:
   - VSCode
   - Docker Desktop
   - Postman
   - DBeaver
   - Discord
   - Chrome/Firefox
   - Git for Windows
   - Windows Terminal
   - PowerToys
6. Configurar PowerShell profile
7. Instalar extensões VSCode
8. Configurar Git
9. Ter modo -WhatIf para preview
10. Fazer backup antes de sobrescrever

### Documentação deve incluir:
- Quickstart de 5 minutos
- Instalação completa passo a passo
- Como usar cada script
- Troubleshooting de problemas comuns
- Como adicionar novas configurações
- Como sincronizar entre máquinas
- Explicação de cada ferramenta/por que usar
- Guia de migração entre máquinas
- Como contribuir com o repositório

### Segurança:
- NÃO incluir senhas, tokens, chaves privadas
- Usar variáveis de ambiente para dados sensíveis
- Incluir .env.example com variáveis necessárias
- Adicionar .gitignore apropriado
- Avisos claros sobre o que não commitar
- Documentar como usar git-crypt ou similar para dados sensíveis

---

## Fase 4: ARQUIVOS ESPECIAIS

### Makefile
Crie um Makefile com comandos úteis:
```makefile
.PHONY: help install backup restore update clean test

help:              ## Mostrar esta ajuda
install:           ## Instalar tudo
backup:            ## Fazer backup das configs atuais
restore:           ## Restaurar configs do repo
update:            ## Atualizar sistema e dotfiles
clean:             ## Limpar arquivos temporários
test:              ## Testar instalação
dry-run:           ## Preview do que será instalado
```

### .gitignore
Incluir:
- Arquivos com senhas/tokens
- Backups locais
- Logs
- Cache
- .env (mas incluir .env.example)

### .clignore
Para Claude Code ignorar:
- node_modules/
- .venv/
- __pycache__/
- *.log
- .env

---

## Output Esperado

**PASSO 1:** Me mostre um relatório resumido da análise (principais achados)

**PASSO 2:** Pergunte se há algo específico que eu queira adicionar/remover

**PASSO 3:** Crie TODOS os arquivos na estrutura acima

**PASSO 4:** Me mostre um resumo do que foi criado e próximos passos

---

## Informações Adicionais

### Meu workflow típico:
- Desenvolvimento Django/Python
- Uso Docker para databases
- Testo APIs com Postman
- Gerencio bancos com DBeaver
- Comunico via Discord
- Deploy em servidores Linux
- Git/GitHub para versionamento
- VSCode como editor principal
- Terminal como ferramenta primária

### Preferências (se não detectar automaticamente):
- Shell: Bash ou Zsh (o que estiver instalado)
- Tema VSCode: Dark+ ou Material Theme
- Python formatter: Black
- Python linter: Ruff ou Flake8
- Node version manager: NVM
- Package manager Python: Poetry > Pipenv > venv
- Git merge strategy: rebase

### Hardware do notebook:
- Modelo: Acer Nitro V 15 (ANV15)
- CPU: Intel i5
- GPU: NVIDIA RTX 4050
- RAM: (detectar)
- Storage: (detectar)

### Casos de uso:
1. **Instalação em máquina nova**: Script completo
2. **Sincronização entre máquinas**: Apenas dotfiles
3. **Backup antes de reinstalar**: Exportar configs atuais
4. **Setup rápido em servidor**: Versão minimal sem GUI

---

## Comandos de Follow-up Úteis

Após a criação inicial, posso pedir:
```markdown
"Teste o script install.sh em modo dry-run"
"Adicione mais aliases úteis para Django"
"Crie um script para fazer backup automático semanal"
"Adicione suporte para Arch Linux no install.sh"
"Documente como usar cada ferramenta instalada"
"Crie um guia de troubleshooting para NVIDIA"
"Adicione template de docker-compose para projeto Django completo"
"Crie script para setup de novo projeto Django"
"Adicione pre-commit hooks para Python"
```

---

## Validação Final

Antes de finalizar, valide:
- [ ] Todos os scripts têm permissão de execução
- [ ] README.md tem quickstart claro
- [ ] Scripts têm --help
- [ ] .gitignore protege dados sensíveis
- [ ] Documentação está completa
- [ ] Scripts foram testados em dry-run
- [ ] Estrutura de pastas está organizada
- [ ] Comentários explicam cada seção

---

**COMECE PELA FASE 1: Execute a análise completa e me mostre os resultados!**