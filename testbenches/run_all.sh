#!/bin/bash
# Run all 107 Verilog testbenches for the pipelined RISC-V processor
# Usage: bash testbenches/run_all.sh

cd "$(dirname "$0")/.."

PASS=0
FAIL=0
TOTAL=0

for i in $(seq 1 107); do
    TOTAL=$((TOTAL + 1))
    iverilog -o testbenches/sim_${i} testbenches/${i}.v 2>/dev/null
    if [ $? -ne 0 ]; then
        echo "COMPILE ERROR: Test ${i}"
        FAIL=$((FAIL + 1))
        continue
    fi
    OUTPUT=$(timeout 30 vvp testbenches/sim_${i} 2>&1)
    if echo "$OUTPUT" | grep -q "^PASS"; then
        echo "$OUTPUT" | grep "^PASS"
        PASS=$((PASS + 1))
    else
        echo "$OUTPUT" | grep -E "^(FAIL|  MISMATCH|WARNING)"
        FAIL=$((FAIL + 1))
    fi
    rm -f testbenches/sim_${i}
done

echo ""
echo "========================================"
echo "  RESULTS: ${PASS} PASSED, ${FAIL} FAILED out of ${TOTAL}"
echo "========================================"

exit $((FAIL > 0 ? 1 : 0))
