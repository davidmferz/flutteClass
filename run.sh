#!/bin/bash

# Script para ejecutar Flutter en el emulador de iPhone con hot reload interactivo

echo "🚀 Iniciando Flutter en iPhone 15 Pro (iOS 26.2)..."
echo ""

# Verificar que el simulador esté corriendo
if ! xcrun simctl list devices booted | grep -q "98AA279D-C1DA-473F-AA95-40A61F0330D3"; then
    echo "📱 Iniciando simulador de iPhone..."
    xcrun simctl boot 98AA279D-C1DA-473F-AA95-40A61F0330D3
    open -a Simulator
    sleep 3
fi

# Ejecutar Flutter de forma interactiva
flutter run -d 98AA279D-C1DA-473F-AA95-40A61F0330D3
