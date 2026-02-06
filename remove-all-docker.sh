#!/bin/bash

echo "=========================================="
echo "REMOVENDO TUDO DO DOCKER"
echo "=========================================="
echo ""

# Parar todos os containers
echo "1. Parando todos os containers..."
docker stop $(docker ps -aq) 2>/dev/null || echo "   Nenhum container para parar"

# Remover todos os containers
echo "2. Removendo todos os containers..."
docker rm $(docker ps -aq) 2>/dev/null || echo "   Nenhum container para remover"

# Remover todas as imagens
echo "3. Removendo todas as imagens..."
docker rmi $(docker images -q) 2>/dev/null || echo "   Nenhuma imagem para remover"

# Remover todos os volumes
echo "4. Removendo todos os volumes..."
docker volume rm $(docker volume ls -q) 2>/dev/null || echo "   Nenhum volume para remover"

# Remover todas as networks (exceto as padrão)
echo "5. Removendo todas as networks customizadas..."
docker network prune -f

# Limpar sistema (cache, build cache, etc)
echo "6. Limpando cache e sistema..."
docker system prune -a -f --volumes

echo ""
echo "=========================================="
echo "✅ LIMPEZA COMPLETA CONCLUÍDA!"
echo "=========================================="
echo ""
echo "Para verificar:"
echo "  docker ps -a    # Containers"
echo "  docker images   # Imagens"
echo "  docker volume ls # Volumes"
echo ""
