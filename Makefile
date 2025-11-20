.PHONY: help install backup restore update clean test dry-run info all minimal

# Default target
.DEFAULT_GOAL := help

# Colors for output
CYAN := \033[0;36m
GREEN := \033[0;32m
YELLOW := \033[1;33m
RED := \033[0;31m
NC := \033[0m # No Color

help: ## Mostrar esta ajuda
	@echo "$(CYAN)╔═══════════════════════════════════════════════════════════╗$(NC)"
	@echo "$(CYAN)║         🔧 Dotfiles - Comandos Disponíveis 🔧            ║$(NC)"
	@echo "$(CYAN)╚═══════════════════════════════════════════════════════════╝$(NC)"
	@echo ""
	@grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) | \
		awk 'BEGIN {FS = ":.*?## "}; {printf "$(GREEN)%-15s$(NC) %s\n", $$1, $$2}'
	@echo ""
	@echo "$(YELLOW)Exemplos:$(NC)"
	@echo "  make install      - Instalação completa"
	@echo "  make dry-run      - Ver o que será instalado"
	@echo "  make backup       - Fazer backup das configs"
	@echo ""

install: ## Instalar tudo (programas, configs, extensões)
	@echo "$(GREEN)🚀 Iniciando instalação completa...$(NC)"
	@chmod +x install.sh
	@./install.sh

minimal: ## Instalação mínima (apenas essenciais)
	@echo "$(GREEN)⚡ Iniciando instalação mínima...$(NC)"
	@chmod +x install.sh
	@./install.sh --minimal

dry-run: ## Preview do que será instalado (sem fazer mudanças)
	@echo "$(CYAN)👀 Modo preview - nenhuma mudança será feita$(NC)"
	@chmod +x install.sh
	@./install.sh --dry-run

backup: ## Fazer backup das configurações atuais
	@echo "$(YELLOW)📦 Criando backup das configurações...$(NC)"
	@chmod +x scripts/backup.sh
	@./scripts/backup.sh

restore: ## Restaurar configurações do repositório
	@echo "$(GREEN)🔄 Restaurando configurações...$(NC)"
	@chmod +x scripts/restore.sh
	@./scripts/restore.sh

update: ## Atualizar sistema e dotfiles
	@echo "$(CYAN)⬆️  Atualizando sistema e dotfiles...$(NC)"
	@chmod +x scripts/update.sh
	@./scripts/update.sh

clean: ## Limpar arquivos temporários
	@echo "$(YELLOW)🧹 Limpando arquivos temporários...$(NC)"
	@find . -type f -name "*.tmp" -delete
	@find . -type f -name "*.log" -delete
	@find . -type f -name "*.cache" -delete
	@find . -type d -name "__pycache__" -exec rm -rf {} + 2>/dev/null || true
	@echo "$(GREEN)✅ Limpeza concluída!$(NC)"

test: ## Testar instalação e verificar configs
	@echo "$(CYAN)🧪 Testando instalação...$(NC)"
	@chmod +x scripts/verify.sh
	@./scripts/verify.sh

info: ## Mostrar informações do sistema
	@echo "$(CYAN)ℹ️  Informações do Sistema$(NC)"
	@chmod +x scripts/system-info.sh
	@./scripts/system-info.sh

vscode-extensions: ## Instalar extensões do VSCode
	@echo "$(GREEN)📦 Instalando extensões do VSCode...$(NC)"
	@chmod +x vscode/install-extensions.sh
	@./vscode/install-extensions.sh

sync-pull: ## Sincronizar do repositório remoto
	@echo "$(CYAN)⬇️  Sincronizando do GitHub...$(NC)"
	@git pull origin main
	@echo "$(GREEN)✅ Sincronização concluída!$(NC)"

sync-push: ## Enviar mudanças para o repositório remoto
	@echo "$(YELLOW)⬆️  Enviando mudanças para o GitHub...$(NC)"
	@git add .
	@git status
	@echo "$(YELLOW)Execute 'git commit -m \"mensagem\"' e 'git push' para enviar$(NC)"

all: clean backup install test ## Fazer tudo: backup, instalação e teste
	@echo "$(GREEN)✅ Processo completo finalizado!$(NC)"

# Targets auxiliares
.PHONY: check-root
check-root: ## Verificar se está rodando como root
	@if [ "$$(id -u)" -eq 0 ]; then \
		echo "$(RED)❌ Não execute como root/sudo!$(NC)"; \
		exit 1; \
	fi

.PHONY: check-git
check-git: ## Verificar se git está instalado
	@which git > /dev/null || (echo "$(RED)❌ Git não está instalado!$(NC)" && exit 1)

.PHONY: check-internet
check-internet: ## Verificar conexão com internet
	@ping -c 1 8.8.8.8 > /dev/null 2>&1 || (echo "$(RED)❌ Sem conexão com internet!$(NC)" && exit 1)

# Atalhos úteis
i: install ## Atalho para install
b: backup ## Atalho para backup
r: restore ## Atalho para restore
u: update ## Atalho para update
t: test ## Atalho para test
h: help ## Atalho para help
