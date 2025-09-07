#!/usr/bin/env bash

CURRENT=$(uname -r)

echo "Kernel atual em uso: $CURRENT"
echo "---------------------------------"

# Pega todos os kernels instalados (core, cachyos-core, etc.)
KERNELS=( $(rpm -qa | grep -E 'kernel.*core' | sed 's/^kernel-.*core-//') )

i=1
for K in "${KERNELS[@]}"; do
    if [[ "$K" == "$CURRENT" ]]; then
        echo "[$i] $K  (em uso - NÃO pode remover)"
    else
        echo "[$i] $K"
    fi
    ((i++))
done

echo
read -p "Digite os números dos kernels para remover (ex: 2 3 5): " CHOICES

for C in $CHOICES; do
    IDX=$((C-1))
    K=${KERNELS[$IDX]}
    if [[ "$K" == "$CURRENT" ]]; then
        echo "⚠️  Não pode remover o kernel em uso: $K"
    else
        echo "Removendo pacotes do kernel $K..."
        sudo dnf remove -y "*$K*"
    fi
done

