#!/bin/bash

# ==========================================
# DROID | BUILD 1.0
# ==========================================

# DROID ASCII BANNER
echo ""
echo "       ██████╗ ██████╗  ██████╗ ██╗██████╗ "
echo "       ██╔══██╗██╔══██╗██╔═══██╗██║██╔══██╗"
echo "       ██║  ██║██████╔╝██║   ██║██║██║  ██║"
echo "       ██║  ██║██╔══██╗██║   ██║██║██║  ██║"
echo "       ██████╔╝██║  ██║╚██████╔╝██║██████╔╝"
echo "       ╚═════╝ ╚═╝  ╚═╝ ╚═════╝ ╚═╝╚═════╝ "
echo ""
echo "                    BUILD 1.0"
echo "                     by Arjun"
echo ""

# ARGUMENT VALIDATION
if [[ "$#" -ne 3 ]]
then
    echo "[ERROR] Invalid number of arguments."
    echo "Usage: $0 <IP_ADDRESS> <START_PORT> <END_PORT>"
    exit 1
fi

# INPUT VARIABLES
ip="$1"
start_port="$2"
end_port="$3"

# PORT INPUT VALIDATION
if [[ ! "$start_port" =~ ^[0-9]+$ ]]
then
    echo "[ERROR] Invalid starting port. Numeric input required."
    exit 1
fi

if [[ ! "$end_port" =~ ^[0-9]+$ ]]
then
    echo "[ERROR] Invalid ending port. Numeric input required."
    exit 1
fi

# PORT RANGE VALIDATION
if [[ "$((10#$start_port))" -lt 1 ]]
then
    echo "[ERROR] Starting port must be at least 1."
    exit 1
fi

if [[ "$((10#$end_port))" -gt 65535 ]]
then
    echo "[ERROR] Ending port must not exceed 65535."
    exit 1
fi

if [[ "$((10#$start_port))" -gt "$((10#$end_port))" ]]
then
    echo "[ERROR] Starting port cannot exceed ending port."
    exit 1
fi

# IPv4 FORMAT VALIDATION
if [[ ! "$ip" =~ ^[0-9]+\.[0-9]+\.[0-9]+\.[0-9]+$ ]]
then
    echo "[ERROR] Invalid IPv4 address format."
    exit 1
fi

# EXTRACTING IP OCTETS
IFS='.' read -r oct1 oct2 oct3 oct4 <<< "$ip"
octets=("$oct1" "$oct2" "$oct3" "$oct4")

# VALIDATING IP OCTETS
for octet in "${octets[@]}"
do
    if [[ "$((10#$octet))" -lt 0 || "$((10#$octet))" -gt 255 ]]
    then
        echo "[ERROR] Invalid IPv4 address. Octets must be between 0 and 255."
        exit 1
    fi
done

# SCAN CONFIGURATION
echo "--------------------------------------------------"
echo "                 SCAN CONFIGURATION"
echo "--------------------------------------------------"
echo ""
echo "  Target Address     : $ip"
echo "  Starting Port      : $start_port"
echo "  Ending Port        : $end_port"
echo "  Scan Method        : TCP Connection Check"
echo "  Connection Timeout : 3 seconds"
echo ""
echo "--------------------------------------------------"
echo "                 SCAN INITIALIZED"
echo "--------------------------------------------------"
echo ""

# INITIALIZING SCAN COUNTERS
open_count=0
closed_count=0
timeout_count=0

# PORT SCANNING
for port in $(seq "$((10#$start_port))" "$((10#$end_port))")
do
    timeout 3 bash -c "echo > /dev/tcp/$ip/$port" 2>/dev/null
    status=$?

    if [[ "$status" -eq 0 ]]
    then
        echo "[OPEN]     Port $port - Connection successful."
        ((open_count++))

    elif [[ "$status" -eq 124 ]]
    then
        echo "[TIMEOUT]  Port $port - Connection attempt timed out."
        ((timeout_count++))

    else
        echo "[CLOSED]   Port $port - Connection refused or unavailable."
        ((closed_count++))
    fi
done

# SCAN SUMMARY
total_scanned=$((open_count + closed_count + timeout_count))

echo ""
echo "--------------------------------------------------"
echo "                   SCAN REPORT"
echo "--------------------------------------------------"
echo ""
echo "  Target Address     : $ip"
echo "  Open Ports         : $open_count"
echo "  Closed / Failed    : $closed_count"
echo "  Timed Out          : $timeout_count"
echo "  Total Scanned      : $total_scanned"
echo ""
echo "--------------------------------------------------"
echo "              SCAN EXECUTION COMPLETE"
echo "--------------------------------------------------"
echo ""

