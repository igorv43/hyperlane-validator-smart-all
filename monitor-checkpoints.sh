#!/bin/bash
echo "Monitorando checkpoints do Sepolia..."
echo "Pressione Ctrl+C para parar"
echo ""

while true; do
    TIMESTAMP=$(date '+%Y-%m-%d %H:%M:%S')
    
    # Verificar checkpoint atual
    CHECKPOINT=$(docker logs hpl-validator-sepolia-testnet 2>&1 | grep "Latest checkpoint" | tail -1 | grep -oP 'index: \K[0-9]+')
    
    # Verificar se há novas mensagens
    NEW_LOGS=$(docker logs hpl-validator-sepolia-testnet 2>&1 | grep "Found log" | tail -1 | grep -oP 'num_logs: \K[0-9]+')
    
    echo "[$TIMESTAMP] Checkpoint Index: $CHECKPOINT | Novas mensagens: $NEW_LOGS"
    
    if [ "$NEW_LOGS" != "0" ] && [ ! -z "$NEW_LOGS" ]; then
        echo "✅ NOVA MENSAGEM DETECTADA! Novo checkpoint será gerado em breve."
    fi
    
    sleep 30
done
