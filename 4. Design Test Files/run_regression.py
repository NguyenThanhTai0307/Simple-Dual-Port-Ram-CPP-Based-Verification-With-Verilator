import subprocess
import random
import re
import sys

# ==============================================================================
# Configuration
# ==============================================================================
NUM_RUNS = 10
# List of the RAM tests we generated in the UVM testbench
TEST_LIST = [
    "Basic_rw_test", 
    "Fill_dump_test", 
    "B2b_write_test", 
    "Raw_test", 
    "Unselected_test", 
    "Random_stress_test"
]

CMD_BASE = ["./obj_dir/Vtop", "+uvm_set_verbosity=UVM_LOW"]

# ==============================================================================
# Coverage Target Dictionary
# ==============================================================================
# Keys strictly match the text printed by functional_coverage.cpp before the colon.
# Values represent the TARGET (100%) for that specific metric based on DUT parameters:
# Assuming DEPTH = 16, DATA_WIDTH = 4. 
# Cross bins = 2 (we) * 16 (addr) * 16 (data) = 512 total combinations.
coverage_targets = {
    "CS=1 Hits": 1,                       # Basic toggle coverage
    "CS=0 Hits": 1,                       
    "Write Hits": 1,                      
    "Read Hits": 1,                       
    "Unique Addresses Tested": 16,        # Expecting all 16 addresses
    "Unique Data Values Tested": 16,      # Expecting all 16 data values (4-bit)
    "Valid Cross Combinations (CS=1)": 512 # Expecting all crossing scenarios
}

# Track the MAXIMUM hits seen in any single test run to approximate regression merging
coverage_achieved = {key: 0 for key in coverage_targets.keys()}

print("======================================================")
print(f"  STARTING RAM UVM REGRESSION SUITE ({NUM_RUNS} LOOPS)")
print("======================================================")

total_tests_run = 0
passed_tests = 0

# 1. Outer Loop: Run the entire suite NUM_RUNS times
for i in range(1, NUM_RUNS + 1):
    current_seed = random.randint(1, 999999999)
    print(f"\n[LOOP {i}/{NUM_RUNS}] Using Master Seed: {current_seed}")
    
    # 2. Inner Loop: Run every test in the verification plan
    for test in TEST_LIST:
        total_tests_run += 1
        
        run_cmd = CMD_BASE + [f"+UVM_TESTNAME={test}", f"+verilator+seed+{current_seed}"]
        
        # Execute silently and capture output
        result = subprocess.run(run_cmd, stdout=subprocess.PIPE, stderr=subprocess.STDOUT, text=True)
        output = result.stdout

        # Check for UVM Fatal/Error (Basic Pass/Fail tracking)
        if re.search(r"UVM_ERROR\s*:\s*[1-9]\d*", output) or re.search(r"UVM_FATAL\s*:\s*[1-9]\d*", output):
            print(f"  -> {test:<25} \033[91m[FAIL]\033[0m")
        else:
            print(f"  -> {test:<25} \033[92m[PASS]\033[0m")
            passed_tests += 1

        # 3. Parse Coverage Data via Regex
        for key in coverage_targets.keys():
            # Escape parentheses in keys like "Valid Cross Combinations (CS=1)"
            safe_key = re.escape(key)
            match = re.search(fr"{safe_key}\s*:\s*(\d+)", output)
            
            if match:
                current_val = int(match.group(1))
                # For unique items (like Map sizes), we take the max achieved in any test run
                # rather than adding them, to prevent inflating the percentage artificially.
                if current_val > coverage_achieved[key]:
                    coverage_achieved[key] = current_val

# ==============================================================================
# Calculate Final Percentage
# ==============================================================================
total_percentage = 0.0
num_metrics = len(coverage_targets)

print("\n======================================================")
print("             CUMULATIVE COVERAGE SUMMARY              ")
print("======================================================")
print(f" Total Tests Executed : {total_tests_run}")
print(f" Passing Tests        : {passed_tests}/{total_tests_run}")
print("------------------------------------------------------")

# Print the aggregated metrics against their targets
for key, target in coverage_targets.items():
    achieved = coverage_achieved[key]
    
    # Cap the metric at 100% so over-hitting (e.g., getting 500 CS=1 hits) 
    # doesn't warp the final average calculation.
    metric_pct = min((achieved / target) * 100, 100.0)
    total_percentage += metric_pct
    
    if achieved >= target:
        print(f" \033[92m[100%]\033[0m {key:<35} : {achieved}/{target}")
    elif achieved > 0:
        print(f" \033[93m[{metric_pct:>3.0f}%]\033[0m {key:<35} : {achieved}/{target}")
    else:
        print(f" \033[91m[  0%]\033[0m {key:<35} : 0/{target}")

final_coverage = total_percentage / num_metrics

print("======================================================")
# Color code the final percentage
if final_coverage == 100.0:
    print(f" FINAL FUNCTIONAL COVERAGE: \033[92m{final_coverage:.1f}%\033[0m")
else:
    print(f" FINAL FUNCTIONAL COVERAGE: \033[93m{final_coverage:.1f}%\033[0m")
print("======================================================\n")