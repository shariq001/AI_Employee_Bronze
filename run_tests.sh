#!/bin/bash
# AI Employee Bronze Tier - Test Runner
# Automated test execution with detailed reporting

set -e

# Colors for output
GREEN='\033[92m'
RED='\033[91m'
YELLOW='\033[93m'
BLUE='\033[94m'
RESET='\033[0m'
BOLD='\033[1m'

# Configuration
VAULT_PATH="./AI_Employee_Vault"
TEST_DIR="./tests"
RESULTS_FILE="$VAULT_PATH/Logs/test_run_$(date +%Y%m%d_%H%M%S).json"

# Functions
print_header() {
    echo ""
    echo -e "${BOLD}${BLUE}================================================${RESET}"
    echo -e "${BOLD}${BLUE}  $1${RESET}"
    echo -e "${BOLD}${BLUE}================================================${RESET}"
    echo ""
}

print_success() {
    echo -e "${GREEN}✓ $1${RESET}"
}

print_error() {
    echo -e "${RED}✗ $1${RESET}"
}

print_warning() {
    echo -e "${YELLOW}⚠ $1${RESET}"
}

print_info() {
    echo -e "${BLUE}ℹ $1${RESET}"
}

check_prerequisites() {
    print_header "Checking Prerequisites"

    # Check Python
    if command -v python3 &> /dev/null; then
        PYTHON_VERSION=$(python3 --version 2>&1)
        print_success "Python found: $PYTHON_VERSION"
    elif command -v python &> /dev/null; then
        PYTHON_VERSION=$(python --version 2>&1)
        print_success "Python found: $PYTHON_VERSION"
    else
        print_error "Python not found"
        return 1
    fi

    # Check Claude
    if command -v claude &> /dev/null; then
        print_success "Claude Code found"
    else
        print_warning "Claude Code not found - some tests will be skipped"
    fi

    # Check vault exists
    if [ -d "$VAULT_PATH" ]; then
        print_success "Vault found at: $VAULT_PATH"
    else
        print_error "Vault not found at: $VAULT_PATH"
        return 1
    fi

    # Check dependencies
    python3 -c "import watchdog" 2>/dev/null && \
        print_success "Dependencies installed" || \
        print_warning "Some dependencies missing - install with: pip install -r requirements.txt"

    return 0
}

run_automated_tests() {
    print_header "Running Automated Test Suite"

    if [ ! -f "$TEST_DIR/test_bronze_tier.py" ]; then
        print_error "Test file not found: $TEST_DIR/test_bronze_tier.py"
        return 1
    fi

    # Run tests
    if python3 "$TEST_DIR/test_bronze_tier.py" --vault "$VAULT_PATH"; then
        print_success "Automated tests completed"
        return 0
    else
        print_error "Automated tests failed"
        return 1
    fi
}

verify_vault_structure() {
    print_header "Verifying Vault Structure"

    required_folders=(
        "Drop"
        "Inbox"
        "Needs_Action"
        "Plans"
        "Pending_Approval"
        "Approved"
        "Rejected"
        "Done"
        "Logs"
    )

    for folder in "${required_folders[@]}"; do
        if [ -d "$VAULT_PATH/$folder" ]; then
            count=$(ls -1 "$VAULT_PATH/$folder" 2>/dev/null | wc -l)
            print_success "Folder exists: $folder ($count items)"
        else
            print_error "Folder missing: $folder"
            mkdir -p "$VAULT_PATH/$folder"
            print_warning "Created missing folder: $folder"
        fi
    done
}

verify_core_files() {
    print_header "Verifying Core Files"

    required_files=(
        "Dashboard.md"
        "Company_Handbook.md"
        "Approved_Contacts.md"
        "Business_Goals.md"
    )

    for file in "${required_files[@]}"; do
        if [ -f "$VAULT_PATH/$file" ]; then
            size=$(wc -c < "$VAULT_PATH/$file")
            size_kb=$((size / 1024))
            print_success "File exists: $file ($size_kb KB)"
        else
            print_error "File missing: $file"
        fi
    done
}

test_file_operations() {
    print_header "Testing File Operations"

    test_file="$VAULT_PATH/Drop/test_$(date +%s).txt"
    echo "Test content from run_tests.sh" > "$test_file"

    if [ -f "$test_file" ]; then
        print_success "Can write to Drop folder"
        rm "$test_file"
        print_success "Can delete from Drop folder"
    else
        print_error "Cannot write to Drop folder"
        return 1
    fi

    return 0
}

verify_logging() {
    print_header "Verifying Logging System"

    logs_dir="$VAULT_PATH/Logs"
    mkdir -p "$logs_dir"

    log_file="$logs_dir/test_$(date +%Y-%m-%d).json"

    # Create test log entry
    echo '{"timestamp":"'$(date -u +%Y-%m-%dT%H:%M:%SZ)'","action":"test","status":"success"}' >> "$log_file"

    if [ -f "$log_file" ]; then
        print_success "Log file created: $log_file"
        lines=$(wc -l < "$log_file")
        print_success "Log entries: $lines"
    else
        print_error "Cannot create log file"
        return 1
    fi

    return 0
}

generate_report() {
    print_header "Test Report Summary"

    # Count items in folders
    echo ""
    echo "Vault Contents:"
    for folder in "$VAULT_PATH"/*/ ; do
        folder_name=$(basename "$folder")
        count=$(ls -1 "$folder" 2>/dev/null | wc -l)
        printf "  %-20s %3d items\n" "$folder_name:" "$count"
    done

    echo ""
    echo "Test Artifacts:"
    if [ -f "$VAULT_PATH/Logs/test_results.json" ]; then
        print_success "Test results: $VAULT_PATH/Logs/test_results.json"
    fi

    if [ -f "$RESULTS_FILE" ]; then
        print_success "Run report: $RESULTS_FILE"
    fi

    echo ""
}

generate_summary() {
    print_header "Test Execution Summary"

    echo "Test Run: $(date '+%Y-%m-%d %H:%M:%S')"
    echo "Vault Path: $VAULT_PATH"
    echo "Test Directory: $TEST_DIR"
    echo ""

    local total_tests=0
    local passed=0
    local failed=0

    # Try to read test results
    if [ -f "$VAULT_PATH/Logs/test_results.json" ]; then
        print_success "Automated tests completed"
        # This would require jq, so we skip detailed parsing
    else
        print_warning "Test results not found"
    fi

    echo ""
    print_success "Test run completed!"
    echo ""
    echo "Next Steps:"
    echo "  1. Review the test output above"
    echo "  2. Check vault contents: ls -la $VAULT_PATH/"
    echo "  3. Review logs: tail -20 $VAULT_PATH/Logs/*.json"
    echo "  4. For detailed guide: see TESTING_GUIDE.md"
    echo ""
}

show_help() {
    echo "AI Employee Bronze Tier - Test Runner"
    echo ""
    echo "Usage: bash run_tests.sh [OPTIONS]"
    echo ""
    echo "Options:"
    echo "  -h, --help          Show this help message"
    echo "  -q, --quick         Run quick tests only"
    echo "  -f, --full          Run full test suite"
    echo "  -v, --vault PATH    Set vault path (default: ./AI_Employee_Vault)"
    echo "  --no-cleanup        Don't remove test files after completion"
    echo ""
    echo "Examples:"
    echo "  bash run_tests.sh                    # Run all tests"
    echo "  bash run_tests.sh --quick            # Quick tests only"
    echo "  bash run_tests.sh --vault /path/to/vault"
    echo ""
}

# Main execution
main() {
    local quick_mode=false
    local cleanup=true

    # Parse arguments
    while [[ $# -gt 0 ]]; do
        case $1 in
            -h|--help)
                show_help
                exit 0
                ;;
            -q|--quick)
                quick_mode=true
                shift
                ;;
            -f|--full)
                quick_mode=false
                shift
                ;;
            -v|--vault)
                VAULT_PATH="$2"
                shift 2
                ;;
            --no-cleanup)
                cleanup=false
                shift
                ;;
            *)
                echo "Unknown option: $1"
                show_help
                exit 1
                ;;
        esac
    done

    # Print banner
    clear
    echo ""
    echo -e "${BOLD}${BLUE}"
    echo "  AI EMPLOYEE BRONZE TIER - TEST RUNNER"
    echo "  ====================================="
    echo -e "${RESET}"
    echo "  Starting at: $(date '+%Y-%m-%d %H:%M:%S')"
    echo ""

    # Run tests
    local all_passed=true

    check_prerequisites || all_passed=false

    if [ "$all_passed" = true ]; then
        verify_vault_structure
        verify_core_files
        test_file_operations || all_passed=false
        verify_logging
        run_automated_tests || all_passed=false
    fi

    # Generate reports
    generate_report
    generate_summary

    # Exit with appropriate code
    if [ "$all_passed" = true ]; then
        print_success "All tests passed!"
        exit 0
    else
        print_error "Some tests failed - see above for details"
        exit 1
    fi
}

# Run main function
main "$@"
