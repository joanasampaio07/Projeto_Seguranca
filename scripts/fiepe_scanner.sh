#!/bin/bash
# ============================================================
# METATRON SCANNER - FIEPE Network Vulnerability Assessment
# Versão: 2.0 | Data: $(date '+%Y-%m-%d')
# ============================================================

# ─── CONFIGURAÇÕES E DEPENDÊNCIAS ────────────────────────────
DEPENDENCIES=("dig" "curl" "nmap" "openssl" "whatweb" "nikto")
DEFAULT_TARGETS=("fiepe.org.br" "ielpe.org.br" "pe.sesi.org.br")
TARGETS=("${@:-${DEFAULT_TARGETS[@]}}")

OUTPUT_DIR="./scans/metatron_fiepe_$(date +%Y%m%d_%H%M%S)"
mkdir -p "$OUTPUT_DIR"
REPORT="$OUTPUT_DIR/scan_report.txt"

# ─── FUNÇÕES AUXILIARES ──────────────────────────────────────
divider() {
    echo "" | tee -a "$REPORT"
    echo "═══════════════════════════════════════════════════════════════" | tee -a "$REPORT"
    echo "  $1" | tee -a "$REPORT"
    echo "═══════════════════════════════════════════════════════════════" | tee -a "$REPORT"
}

section() {
    echo "" | tee -a "$REPORT"
    echo "───────────────────────────────────────────────────" | tee -a "$REPORT"
    echo "  ▶ $1" | tee -a "$REPORT"
    echo "───────────────────────────────────────────────────" | tee -a "$REPORT"
}

check_deps() {
    echo "[*] Verificando dependências..."
    for dep in "${DEPENDENCIES[@]}"; do
        if ! command -v "$dep" &> /dev/null; then
            echo "  ❌ ERRO: '$dep' não encontrado. Por favor, instale-o antes de continuar."
            exit 1
        fi
    done
}

# ─── INÍCIO DO SCAN ──────────────────────────────────────────
check_deps

echo "╔══════════════════════════════════════════════════════════════╗" | tee "$REPORT"
echo "║   METATRON SECURITY SCANNER — FIEPE VULNERABILITY SCAN      ║" | tee -a "$REPORT"
echo "║   Data: $(date '+%d/%m/%Y %H:%M:%S')                                ║" | tee -a "$REPORT"
echo "╚══════════════════════════════════════════════════════════════╝" | tee -a "$REPORT"

for TARGET in "${TARGETS[@]}"; do

    divider "ALVO: $TARGET"

    # ─── 1. DNS LOOKUP ───────────────────────────────────────────────
    section "1. RESOLUÇÃO DNS — $TARGET"
    echo "[*] Resolvendo IPs..." | tee -a "$REPORT"
    IP=$(dig +short "$TARGET" | head -1)
    echo "    IP Principal: ${IP:-'NÃO RESOLVIDO'}" | tee -a "$REPORT"
    
    if [ -z "$IP" ]; then
        echo "  ⚠️  ALVO OFFLINE/NÃO RESOLVE — Pulando scans de rede." | tee -a "$REPORT"
        continue
    fi

    echo "" | tee -a "$REPORT"
    echo "[*] Registros MX, NS e TXT:" | tee -a "$REPORT"
    dig +short MX "$TARGET" | sed 's/^/    MX: /' | tee -a "$REPORT"
    dig +short NS "$TARGET" | sed 's/^/    NS: /' | tee -a "$REPORT"
    dig +short TXT "$TARGET" | sed 's/^/    TXT: /' | tee -a "$REPORT"

    # ─── 2. HTTP HEADERS ─────────────────────────────────────────────
    section "2. ANÁLISE DE HEADERS HTTP/HTTPS — $TARGET"
    echo "[*] Verificando cabeçalhos básicos..." | tee -a "$REPORT"
    curl -sI --max-time 10 -k "https://$TARGET" 2>&1 | head -15 | sed 's/^/    /' | tee -a "$REPORT"

    # ─── 3. NMAP PORT SCAN ───────────────────────────────────────────
    section "3. SCAN DE PORTAS — $TARGET ($IP)"
    echo "[*] Executando nmap (portas críticas + serviços)..." | tee -a "$REPORT"
    CRITICAL_PORTS="21,22,25,80,443,445,1433,3306,3389,5432,8080,8443"
    nmap -sV -T4 -p "$CRITICAL_PORTS" --open "$TARGET" -oN "$OUTPUT_DIR/nmap_${TARGET}.txt" 2>&1 | grep "open" | sed 's/^/    /' | tee -a "$REPORT"

    # ─── 4. SSL/TLS CHECK ────────────────────────────────────────────
    section "4. ANÁLISE SSL/TLS — $TARGET"
    echo "[*] Protocolos suportados:" | tee -a "$REPORT"
    for PROTO in tls1 tls1_1 tls1_2 tls1_3; do
        if echo | openssl s_client -connect "$TARGET:443" -"$PROTO" -servername "$TARGET" &>/dev/null; then
            echo "    ✅ $PROTO: HABILITADO" | tee -a "$REPORT"
        else
            echo "    ❌ $PROTO: DESABILITADO/ERRO" | tee -a "$REPORT"
        fi
    done

    # ─── 5. FINGERPRINTING WEB ───────────────────────────────────────
    section "5. FINGERPRINTING WEB (WhatWeb) — $TARGET"
    whatweb -a 3 "https://$TARGET" 2>&1 | sed 's/^/    /' | tee -a "$REPORT"

    # ─── 6. SECURITY HEADERS CHECK ───────────────────────────────────
    section "6. HEADERS DE SEGURANÇA — $TARGET"
    HEADERS_RAW=$(curl -sI --max-time 10 -k "https://$TARGET" 2>/dev/null)
    SECURITY_HEADERS=("Strict-Transport-Security" "Content-Security-Policy" "X-Frame-Options" "X-Content-Type-Options" "Referrer-Policy")
    for h in "${SECURITY_HEADERS[@]}"; do
        if echo "$HEADERS_RAW" | grep -iq "^$h:"; then
            echo "    ✅ $h: PRESENTE" | tee -a "$REPORT"
        else
            echo "    ❌ $h: AUSENTE" | tee -a "$REPORT"
        fi
    done

    # ─── 7. NIKTO SCAN ───────────────────────────────────────────────
    section "7. SCAN NIKTO (Vulnerabilidades Conhecidas) — $TARGET"
    echo "[*] Iniciando Nikto (modo rápido)..." | tee -a "$REPORT"
    nikto -h "https://$TARGET" -timeout 10 -maxtime 60 -nointeractive 2>&1 | grep -E "OSVDB|Server:|Target:" | sed 's/^/    /' | tee -a "$REPORT"

done

# ─── SUMÁRIO FINAL ───────────────────────────────────────────────────
divider "SUMÁRIO FINAL DO SCAN"
echo "Relatório completo salvo em: $REPORT" | tee -a "$REPORT"
echo "Arquivos nmap em: $OUTPUT_DIR" | tee -a "$REPORT"
echo "╔══════════════════════════════════════════════════════════════╗" | tee -a "$REPORT"
echo "║  SCAN CONCLUÍDO — $(date '+%d/%m/%Y %H:%M:%S')                      ║" | tee -a "$REPORT"
echo "╚══════════════════════════════════════════════════════════════╝" | tee -a "$REPORT"

