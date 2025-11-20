#!/bin/bash
# Script para instalar extensões do VSCode
# Uso: ./install-extensions.sh

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
EXTENSIONS_FILE="$SCRIPT_DIR/extensions.txt"

# Colors
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m' # No Color

echo -e "${GREEN}📦 Instalando extensões do VSCode...${NC}"
echo ""

# Verificar se o VSCode está instalado
if ! command -v code &> /dev/null; then
    echo -e "${RED}❌ VSCode não está instalado ou 'code' não está no PATH${NC}"
    echo "Instale o VSCode ou adicione o comando 'code' ao PATH"
    exit 1
fi

# Verificar se o arquivo de extensões existe
if [ ! -f "$EXTENSIONS_FILE" ]; then
    echo -e "${RED}❌ Arquivo extensions.txt não encontrado: $EXTENSIONS_FILE${NC}"
    exit 1
fi

# Contar total de extensões (ignorar linhas vazias e comentários)
TOTAL=$(grep -v '^\s*#' "$EXTENSIONS_FILE" | grep -v '^\s*$' | wc -l)
CURRENT=0
INSTALLED=0
SKIPPED=0
FAILED=0

echo "Total de extensões para instalar: $TOTAL"
echo ""

# Ler arquivo e instalar extensões
while IFS= read -r extension || [ -n "$extension" ]; do
    # Ignorar linhas vazias e comentários
    if [[ -z "$extension" ]] || [[ "$extension" =~ ^[[:space:]]*# ]]; then
        continue
    fi

    # Remove espaços em branco
    extension=$(echo "$extension" | tr -d '[:space:]')

    ((CURRENT++))

    echo -e "${YELLOW}[$CURRENT/$TOTAL]${NC} Instalando: $extension"

    # Verificar se já está instalada
    if code --list-extensions | grep -qi "^$extension$"; then
        echo -e "  ${GREEN}✓${NC} Já instalada, pulando..."
        ((SKIPPED++))
    else
        # Tentar instalar
        if code --install-extension "$extension" --force > /dev/null 2>&1; then
            echo -e "  ${GREEN}✓${NC} Instalada com sucesso!"
            ((INSTALLED++))
        else
            echo -e "  ${RED}✗${NC} Falha ao instalar"
            ((FAILED++))
        fi
    fi

    echo ""
done < "$EXTENSIONS_FILE"

# Resumo
echo "═══════════════════════════════════════"
echo -e "${GREEN}✅ Instalação concluída!${NC}"
echo ""
echo "📊 Resumo:"
echo "  Total processadas: $CURRENT"
echo -e "  ${GREEN}Instaladas:${NC} $INSTALLED"
echo -e "  ${YELLOW}Já existiam:${NC} $SKIPPED"
if [ $FAILED -gt 0 ]; then
    echo -e "  ${RED}Falharam:${NC} $FAILED"
fi
echo ""

if [ $FAILED -gt 0 ]; then
    echo -e "${YELLOW}⚠️  Algumas extensões falharam. Tente instalá-las manualmente.${NC}"
    exit 1
fi

echo -e "${GREEN}🎉 Todas as extensões foram processadas com sucesso!${NC}"
echo ""
echo "💡 Dica: Reinicie o VSCode para garantir que todas as extensões estejam ativas."
