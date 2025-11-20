# VSCode Configurações

Configurações do Visual Studio Code otimizadas para desenvolvimento Python/Django.

## 📁 Arquivos

- **extensions.txt** - Lista de extensões recomendadas
- **settings.json** - Configurações do editor
- **keybindings.json** - Atalhos de teclado personalizados
- **snippets/** - Snippets de código personalizados
- **install-extensions.sh** - Script para instalar todas as extensões

## 🚀 Instalação

### Instalar Todas as Extensões

```bash
cd ~/.dotfiles/vscode
chmod +x install-extensions.sh
./install-extensions.sh
```

### Instalar Extensão Específica

```bash
code --install-extension publisher.extension-name
```

### Listar Extensões Instaladas

```bash
code --list-extensions
```

## ⚙️ Aplicar Configurações

### Linux/WSL

```bash
# Copiar settings.json
cp ~/.dotfiles/vscode/settings.json ~/.config/Code/User/settings.json

# Copiar keybindings.json
cp ~/.dotfiles/vscode/keybindings.json ~/.config/Code/User/keybindings.json

# Copiar snippets
cp -r ~/.dotfiles/vscode/snippets/* ~/.config/Code/User/snippets/
```

### Windows

```powershell
# Copiar settings.json
Copy-Item $env:USERPROFILE\.dotfiles\vscode\settings.json $env:APPDATA\Code\User\settings.json

# Copiar keybindings.json
Copy-Item $env:USERPROFILE\.dotfiles\vscode\keybindings.json $env:APPDATA\Code\User\keybindings.json

# Copiar snippets
Copy-Item -Recurse $env:USERPROFILE\.dotfiles\vscode\snippets\* $env:APPDATA\Code\User\snippets\
```

## 📦 Extensões Principais

### AI & Produtividade
- **Claude Code** - Assistente AI da Anthropic
- **GitHub Copilot** - Sugestões de código AI
- **GitHub Copilot Chat** - Chat AI no editor

### Python
- **Python** - Suporte completo Python
- **Pylance** - Language server rápido
- **Black Formatter** - Formatação automática
- **Ruff** - Linting super rápido
- **isort** - Organizar imports
- **autodocstring** - Gerar docstrings

### Django
- **Django** - Syntax highlight e snippets
- **Djaneiro** - Django snippets

### Docker
- **Docker** - Suporte para Docker e Docker Compose
- **Remote Containers** - Dev containers

### Git
- **GitLens** - Superpoderes para Git
- **Git Graph** - Visualizar histórico
- **Git History** - Ver histórico de arquivos

### Database
- **SQLTools** - Cliente SQL universal
- **Database Client** - Gerenciar bancos de dados

### Utilidades
- **EditorConfig** - Consistência de código
- **Path Intellisense** - Autocomplete de caminhos
- **IntelliCode** - AI-assisted IntelliSense
- **Code Spell Checker** - Verificar ortografia
- **TODO Tree** - Visualizar TODOs
- **Better Comments** - Comentários coloridos
- **Material Icon Theme** - Ícones bonitos
- **Material Theme** - Tema dark moderno

## 🎨 Tema e Fontes

### Tema Atual
- **Material Theme Darker High Contrast** - Tema dark com alto contraste

### Fontes Recomendadas
1. **JetBrains Mono** - Moderna, com ligatures
2. **Fira Code** - Popular, com ligatures
3. **Cascadia Code** - Microsoft, com ligatures

### Instalar Fontes (Linux/WSL)

```bash
# Ver script em fonts/install-fonts.sh
cd ~/.dotfiles
./fonts/install-fonts.sh
```

## ⌨️ Atalhos Principais

### Edição
- `Ctrl+Shift+F` - Formatar documento
- `Ctrl+Shift+I` - Organizar imports (Python)
- `Alt+Up/Down` - Mover linha
- `Ctrl+Shift+D` - Duplicar linha
- `Ctrl+/` - Comentar linha

### Navegação
- `Ctrl+P` - Abrir arquivo rápido
- `Ctrl+Shift+P` - Command Palette
- `Ctrl+\` - Dividir editor

### Terminal
- `` Ctrl+` `` - Toggle terminal
- `` Ctrl+Shift+` `` - Novo terminal

### Git
- `Ctrl+Shift+G` - Abrir Source Control

### Debug
- `F5` - Iniciar debug
- `Shift+F5` - Parar debug

## 📝 Snippets

### Python/Django Snippets

Todos os snippets estão em `snippets/python.json`:

- `djview` - Django function view
- `djcbv` - Django class-based view
- `djmodel` - Django model
- `djserializer` - Django REST serializer
- `djviewset` - Django REST viewset
- `djurl` - Django URL pattern
- `djtest` - Django test case
- `main` - Python main function
- `class` - Python class
- `docs` - Python docstring
- `tryexcept` - Try except block
- `async` - Async function
- `lc` - List comprehension
- `dc` - Dict comprehension

### Usar Snippets

1. Digite o prefixo (ex: `djmodel`)
2. Pressione `Tab` ou `Enter`
3. Preencha os placeholders

## 🔧 Configurações Importantes

### Python
- **Formatter**: Black (line-length 88)
- **Linter**: Ruff
- **Import organizer**: isort (profile black)
- **Type checking**: Pylance (basic)

### Editor
- **Auto Save**: Sim (delay 1s)
- **Format on Save**: Sim
- **Trim trailing whitespace**: Sim
- **Insert final newline**: Sim

### Django
- Templates HTML são reconhecidos como `django-html`
- Emmet funciona em templates Django
- Paths extras configurados para imports

## 🔄 Sincronização

### Exportar Configurações Atuais

```bash
# Linux/WSL
cp ~/.config/Code/User/settings.json ~/.dotfiles/vscode/settings.json
cp ~/.config/Code/User/keybindings.json ~/.dotfiles/vscode/keybindings.json
code --list-extensions > ~/.dotfiles/vscode/extensions.txt
```

### Importar Configurações

```bash
cd ~/.dotfiles
make vscode-extensions
```

## 🐛 Troubleshooting

### Extensões não instalam

```bash
# Verificar se code está no PATH
which code

# Tentar instalar manualmente
code --install-extension publisher.extension-name
```

### Configurações não aplicam

1. Verifique o caminho correto do User settings
2. Reinicie o VSCode
3. Verifique se não há erros no JSON (syntax)

### Python não encontra imports Django

Adicione em `.vscode/settings.json` do projeto:

```json
{
  "python.analysis.extraPaths": [
    "${workspaceFolder}"
  ]
}
```

### Black não formata

1. Instale Black no venv do projeto:
   ```bash
   pip install black
   ```
2. Verifique se o interpretador Python correto está selecionado
3. Reload window (Ctrl+Shift+P → "Reload Window")

## 💡 Dicas

1. **Recarregar janela** após instalar extensões: `Ctrl+Shift+P` → "Reload Window"
2. **Workspace settings** sobrescrevem user settings
3. Use `.editorconfig` para consistência entre editores
4. Configure Python interpreter por projeto
5. Use `.vscode/settings.json` para configs específicas do projeto

## 🌐 Recursos

- [VSCode Docs](https://code.visualstudio.com/docs)
- [Python em VSCode](https://code.visualstudio.com/docs/python/python-tutorial)
- [Django em VSCode](https://code.visualstudio.com/docs/python/tutorial-django)
- [VSCode Marketplace](https://marketplace.visualstudio.com/vscode)

---

*Última atualização: 2025-11-20*
