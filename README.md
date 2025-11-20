# 🔧 Dotfiles - Setup de Desenvolvimento

Configurações de desenvolvimento para Ubuntu/WSL2, otimizadas para desenvolvimento backend com Python/Django.

> **Autora:** @imagalhaess
> **Sistema:** Ubuntu 24.04 LTS (WSL2)
> **Hardware:** Acer Nitro V 15 - Intel i5-6300HQ | RTX 4050 | 3.8GB RAM

---

## 🚀 Quickstart (5 minutos)

### Instalação Rápida

```bash
# Clone o repositório
git clone https://github.com/imagalhaess/isa_dotfiles.git ~/.dotfiles
cd ~/.dotfiles

# Execute a instalação básica
make install

# OU para preview antes de instalar
make dry-run
```

### O que será instalado?

✅ Programas essenciais (Git, Python, Node.js, Docker)
✅ Extensões VSCode
✅ Configurações de shell (Bash + aliases)
✅ Ferramentas CLI modernas (jq, fzf, tree, ripgrep)
✅ Fontes Nerd Fonts
✅ Symlinks para dotfiles

---

## 📦 Conteúdo do Repositório

```
.
├── README.md                    # Este arquivo
├── ANALYSIS.md                  # Análise completa do sistema
├── install.sh                   # Script de instalação Linux
├── install.ps1                  # Script de instalação Windows
├── Makefile                     # Comandos convenientes
├── .gitignore                   # Ignorar arquivos sensíveis
├── .clignore                    # Ignorar para Claude Code
│
├── vscode/                      # Configurações VSCode
│   ├── extensions.txt           # Lista de extensões
│   ├── settings.json            # Configurações
│   ├── keybindings.json         # Atalhos
│   ├── snippets/                # Snippets personalizados
│   └── install-extensions.sh   # Instalar extensões
│
├── shell/                       # Configurações Shell
│   ├── .bashrc                  # Bash config
│   ├── .bash_aliases            # Aliases
│   ├── aliases/                 # Aliases organizados
│   │   ├── git.sh               # Aliases Git
│   │   ├── docker.sh            # Aliases Docker
│   │   ├── django.sh            # Aliases Django
│   │   └── navigation.sh        # Navegação
│   └── starship.toml            # Prompt config
│
├── git/                         # Configurações Git
│   ├── .gitconfig               # Config global
│   ├── .gitignore_global        # Gitignore global
│   ├── .gitmessage              # Template de commit
│   └── hooks/                   # Git hooks
│
├── python/                      # Configurações Python
│   ├── requirements.txt         # Pacotes globais
│   ├── .pylintrc                # Pylint config
│   ├── pyproject.toml           # Poetry/Ruff config
│   └── .flake8                  # Flake8 config
│
├── node/                        # Configurações Node
│   ├── global-packages.txt      # Pacotes NPM globais
│   └── .npmrc                   # NPM config
│
├── docker/                      # Docker templates
│   ├── docker-compose-examples/ # Templates prontos
│   │   ├── postgres.yml         # PostgreSQL
│   │   ├── redis.yml            # Redis
│   │   └── django-full.yml      # Django stack completo
│   └── .dockerignore            # Dockerignore padrão
│
├── scripts/                     # Scripts úteis
│   ├── backup.sh                # Backup configs
│   ├── restore.sh               # Restaurar configs
│   ├── verify.sh                # Verificar instalação
│   ├── update.sh                # Atualizar sistema
│   └── system-info.sh           # Info do sistema
│
├── ssh/                         # SSH config
│   ├── config.example           # Exemplo de config
│   └── generate-keys.sh         # Gerar chaves
│
└── docs/                        # Documentação
    ├── SETUP.md                 # Setup detalhado
    ├── TOOLS.md                 # Lista de ferramentas
    ├── TROUBLESHOOTING.md       # Problemas comuns
    └── WORKFLOWS.md             # Workflows de dev
```

---

## 📋 Requisitos

### Linux/WSL2
- Ubuntu 20.04+ (ou Debian-based)
- Bash 5.0+
- Git 2.x
- Permissões sudo
- Conexão com internet

### Windows
- Windows 10/11
- PowerShell 5.1+ ou PowerShell Core 7+
- Permissões de Administrador
- WSL2 (será instalado se não existir)

---

## 🛠️ Instalação Detalhada

### 1. Clone o Repositório

```bash
cd ~
git clone https://github.com/imagalhaess/isa_dotfiles.git ~/.dotfiles
cd ~/.dotfiles
```

### 2. Escolha o Tipo de Instalação

#### Instalação Completa (Recomendado)
Instala tudo: programas, configs, extensões, fontes, etc.

```bash
./install.sh
```

#### Instalação Mínima
Apenas essenciais: Git, Bash configs, Python básico

```bash
./install.sh --minimal
```

#### Preview (Dry Run)
Veja o que será instalado sem fazer mudanças

```bash
./install.sh --dry-run
```

### 3. Configuração Pós-Instalação

```bash
# Recarregar shell
source ~/.bashrc

# Verificar instalação
make test

# Ver informações do sistema
make info
```

---

## 🎯 Casos de Uso

### Caso 1: Máquina Nova (Setup Completo)
```bash
git clone https://github.com/imagalhaess/isa_dotfiles.git ~/.dotfiles
cd ~/.dotfiles
./install.sh
```

### Caso 2: Sincronizar Entre Máquinas
```bash
cd ~/.dotfiles
git pull
make restore
```

### Caso 3: Backup Antes de Reinstalar
```bash
cd ~/.dotfiles
make backup
# Backup salvo em: ~/.dotfiles_backup_YYYY-MM-DD/
```

### Caso 4: Setup Rápido em Servidor
```bash
git clone https://github.com/imagalhaess/isa_dotfiles.git ~/.dotfiles
cd ~/.dotfiles
./install.sh --minimal --no-gui
```

---

## ⌨️ Comandos Disponíveis (Makefile)

```bash
make help          # Mostrar todos os comandos
make install       # Instalação completa
make backup        # Backup das configs atuais
make restore       # Restaurar configs do repo
make update        # Atualizar sistema e dotfiles
make clean         # Limpar arquivos temporários
make test          # Testar instalação
make dry-run       # Preview do que será instalado
make info          # Mostrar informações do sistema
```

---

## 🐍 Desenvolvimento Python/Django

### Ferramentas Instaladas
- Python 3.12+
- Poetry (gerenciamento de dependências)
- Black (formatação)
- Ruff (linting rápido)
- Pytest (testes)

### Aliases Django Úteis

```bash
# Criados automaticamente em shell/aliases/django.sh
dj="python manage.py"
djrun="python manage.py runserver"
djmm="python manage.py makemigrations"
djm="python manage.py migrate"
djshell="python manage.py shell_plus"
djtest="python manage.py test"
```

### Docker Compose para Django

```bash
# Template pronto em docker/docker-compose-examples/django-full.yml
cd seu_projeto
cp ~/.dotfiles/docker/docker-compose-examples/django-full.yml docker-compose.yml
docker-compose up -d
```

---

## 🐋 Docker no WSL2

### Ativar Integração Docker Desktop com WSL2

1. Abra Docker Desktop no Windows
2. Settings → Resources → WSL Integration
3. Ative sua distribuição Ubuntu
4. Clique em "Apply & Restart"

```bash
# Verificar se funcionou
docker --version
docker ps
```

---

## 🔑 Configuração SSH

### Gerar Novas Chaves

```bash
cd ~/.dotfiles
./ssh/generate-keys.sh
```

### Usar Config SSH Personalizado

```bash
cp ssh/config.example ~/.ssh/config
# Edite ~/.ssh/config conforme necessário
```

---

## 🎨 Personalização

### Adicionar Seus Próprios Aliases

```bash
# Edite ou crie novos arquivos em:
nano ~/.dotfiles/shell/aliases/custom.sh

# Depois recarregue
source ~/.bashrc
```

### Adicionar Extensões VSCode

```bash
# Adicione à lista
echo "publisher.extension-name" >> vscode/extensions.txt

# Instale
./vscode/install-extensions.sh
```

### Customizar Prompt

```bash
# Edite o tema Starship (se instalado)
nano ~/.dotfiles/shell/starship.toml

# Ou customize o prompt Bash padrão
nano ~/.dotfiles/shell/.bashrc
```

---

## 🔄 Sincronização Entre Máquinas

### Na Máquina Original (fazer backup)
```bash
cd ~/.dotfiles
make backup
git add .
git commit -m "Update dotfiles"
git push
```

### Na Nova Máquina (sincronizar)
```bash
cd ~/.dotfiles
git pull
make restore
source ~/.bashrc
```

---

## 📚 Documentação Adicional

- [**ANALYSIS.md**](./ANALYSIS.md) - Análise completa do sistema atual
- [**docs/SETUP.md**](./docs/SETUP.md) - Guia de setup detalhado passo a passo
- [**docs/TOOLS.md**](./docs/TOOLS.md) - Lista de ferramentas e por que usar
- [**docs/TROUBLESHOOTING.md**](./docs/TROUBLESHOOTING.md) - Soluções para problemas comuns
- [**docs/WORKFLOWS.md**](./docs/WORKFLOWS.md) - Workflows de desenvolvimento

---

## ⚠️ Avisos de Segurança

### ❌ NUNCA commite:
- Senhas
- Tokens de API
- Chaves SSH privadas
- Arquivos `.env` com dados sensíveis
- Credenciais de banco de dados

### ✅ SEMPRE use:
- `.env.example` com placeholders
- Variáveis de ambiente para dados sensíveis
- `.gitignore` apropriado (já incluído)
- Git-crypt ou similar para dados sensíveis (se necessário)

---

## 🐛 Problemas Comuns

### Docker não funciona no WSL2
```bash
# Ative a integração no Docker Desktop
# Settings → Resources → WSL Integration → Ubuntu
```

### Extensões VSCode não instalam
```bash
# Instale manualmente
code --install-extension publisher.extension-name
```

### Aliases não funcionam
```bash
# Recarregue o shell
source ~/.bashrc

# Ou reinicie o terminal
```

### Permissão negada em scripts
```bash
# Adicione permissão de execução
chmod +x install.sh
chmod +x scripts/*.sh
```

---

## 🤝 Contribuindo

Este é um repositório pessoal, mas você pode:

1. Fazer fork para suas próprias configs
2. Abrir issues para sugestões
3. Submeter PRs para melhorias

---

## 📄 Licença

MIT License - Use livremente e customize como quiser!

---

## 🌟 Créditos

**Desenvolvido por:** [@imagalhaess](https://github.com/imagalhaess)
**Com auxílio de:** Claude Code (Anthropic)
**Inspirado em:** Diversos repositórios de dotfiles da comunidade

---

## 📞 Suporte

Encontrou algum problema? Tem sugestões?

- 📧 Email: isabelamagalhaes@canalmeio.com.br
- 🐛 Issues: [GitHub Issues](https://github.com/imagalhaess/isa_dotfiles/issues)
- 📖 Docs: Veja a pasta `docs/` para mais informações

---

**⭐ Se este repositório te ajudou, deixe uma estrela!**

*Última atualização: 2025-11-20*
